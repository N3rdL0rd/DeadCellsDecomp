// This file has been completely decompiled.
package en;

import achievements.EAchievement;
import cine.HeroDeathContinue;
import cine.TierItemFound;
import cine.TierItemFoundScoring;
import cine.TwitchUpItemFound;
import level.GameplayMod;
import level.ItemGen;
import level.LevelMap;
import level.LevelTypes.MerchantData;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import cine.HeroDeath;
import cine.HeroDeathDLCP;
import ui.hud.LifeBar;
import ui.LightTip;
import cine.MajorItemFound;
import ui.ModalPopUp;
import ui.ReplaceItem;
import ui.ReplaceItemWithDual;
import ui.ReplaceSingleItem;
import tool.ScoringMode;
import level.disp.SwampHeart;
import ui.TierSelect;
import libs.RandDeck;
import libs.data.GetAudio;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.data.SoundType;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import light.DarknessRemover;
import light.Light;
import light.LightedLayers.DeferredSprite;
import light.PointLight;
import shader.ColorMap;
import ui.LogManager;
import ui.RewardPopup;
import ui.StatusIcon;
import ui.Text;
import ui.icon.Icon;

class Hero extends Entity {
    public static var MAX_NEARBY_DIST: Int = 20;

    public static function create(game: pr.Game, kind: String): en.Hero {
        var createFunc: ((pr.Game) -> en.Hero);
        switch (kind) {
            case "Beheaded":
                createFunc = en.hero.Beheaded.create;
            case "Richter":
                createFunc = en.hero.Richter.create;
            default:
                tool.log.LogUtils.logError("Unhandled hero kind " + kind, cast { fileName: "src/en/Hero.hx", lineNumber: 237, className: "en.Hero", methodName: "create" });
                createFunc = en.hero.Beheaded.create;
        }
        return createFunc(game);
    }

    public var tutoTip: LightTip;
    public var runAnims: Array<String>;
    @:s public var runSpd: Float;
    @:s public var accelFactor: Float = 0.0;
    @:s public var focused: Entity;
    @:s public var bodyHei: Float = 2.25;
    @:s public var crouchHei: Float = 1.5;
    @:s public var walkCycle: Float = 0.0;
    @:s public var frameWalkSpd: Float = 0.0;
    @:s public var climbPhase: Bool = false;
    @:s public var climbPushDir: Int = 0;
    @:s public var runFrames: Float = 0.0;
    @:s public var invisibilityTimer: Float = 0.0;
    @:s public var inWaterTimer: Int = 0;
    @:s public var curseCounter: Int = 0;
    @:s public var curCurseMaxReached: Int = 0;
    @:s public var spdComboKills: Int = 0;
    @:s public var spdComboFrames: Float = 0.0;
    @:s public var curRally: Float;
    public var lastHitTimer: Float;
    public var lastParryShield: tool.weap.BaseShield;
    public var trail: Array<HSprite>;
    public var curTrail: Int;
    public var scarf: tool.ScarfSegment.ScarfManager;
    public var oldTime: Float;
    @:s public var pauseInfection: Bool = false;
    public var controller: tool.Controller.ControllerAccess;
    @:s public var weaponsManager: tool.hero.HeroWeaponsManager;
    @:s public var mainSkillsManager: tool.hero.HeroMainSkillsManager;
    @:s public var activeSkillsManager: tool.hero.HeroActiveSkillsManager;
    @:s public var type: String;
    public var _infos: { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; };
    @:s public var sideKicks: Array<Entity>;
    public var lastHeadPos: tool.FPoint;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
    @:s public var inventory: tool.Inventory;
    @:s public var blueprints: Array<String>;
    @:s public var awake: Bool;
    @:s public var cells: Int = 0;
    @:s public var goldCombo: Int = 0;
    @:s public var darknessCounter: Float;
    public var darknessDeferred: DarknessRemover;
    public var darknessHoles: Array<{ var dr: Float; var s: HSprite; var scale: Float; }>;
    public var edgeClimbSounds: Array<hxd.res.Sound>;
    public var vineClimbSounds: Array<hxd.res.Sound>;
    public var chainClimbSounds: Array<hxd.res.Sound>;
    public var pipeClimbSounds: Array<hxd.res.Sound>;
    public var woodClimbSounds: Array<hxd.res.Sound>;
    public var ropeLadderClimbSounds: Array<hxd.res.Sound>;
    public var ropeLadderPurpleClimbSounds: Array<hxd.res.Sound>;
    public var footStepStoneSounds: Array<hxd.res.Sound>;
    public var footStepWetStoneSounds: Array<hxd.res.Sound>;
    public var footStepWaterSounds: Array<hxd.res.Sound>;
    public var footStepWoodSounds: Array<hxd.res.Sound>;
    public var footStepWetWoodSounds: Array<hxd.res.Sound>;
    public var footStepPipeSounds: Array<hxd.res.Sound>;
    public var footStepWetPipeSounds: Array<hxd.res.Sound>;
    public var footStepAdd: Array<hxd.res.Sound>;
    public var customHitSound: Array<hxd.res.Sound>;
    public var customAtkSound: Array<hxd.res.Sound>;
    public var footStepFramesWalk: Array<Int> = [7, 22];
    public var footStepFramesRun: Array<Int> = [6, 16];
    public var footStepFramesRunDance: Array<Int> = [6, 16];
    public var footStepFramesRunFast: Array<Int> = [3, 12];
    public var footStepFramesRunInjured: Array<Int> = [6, 16];
    public var footStepFramesRunFastInjured: Array<Int> = [3, 12];
    public var nearbyMobCounts: Array<Int>;
    public var curseLabel: LightTip;
    @:s public var entitiesLinked: Array<Entity>;
    public var selfLight: tool.EntityLight;
    @:s public var noDamageDuringBossBattle: Null<Bool>;
    @:s public var heroHead: tool.HeroHead;
    public var eyeShine: Bool = true;
    public var heroSignals: tool.signals.HeroSignals;
    @:s public var lockMap: Bool = false;
    public var assistMapRevealed: Bool = false;
    public var speedComboRun: Float;
    public var runSpeedOnTrap: Float;
    public var heroLightIntensityMin: Float;
    public var heroLightIntensityMax: Float;
    public var cameraTiltDelay: Float;
    public var poisonedWaterDelay: Float;
    public var modBloodthirstMinLife: Float;
    public var modBloodthirstDamageValue: Float;
    public var modBloodthirstDamageDelay: Float;
    public var darknessHitPowerMin: Float;
    public var darknessHitPowerMax: Float;
    public var darknessHitPowerMaxRatio: Float;
    public var infectionMobLeftPercentage: Float;
    public var infectionReductionOnMobKill: Float;
    public var infectionMax: Int;
    public var infectionTierCount: Int;
    public var infectionSpeedReductions: Array<Float>;
    public var infectionSpeedMobLeftPercentages: Array<Float>;
    public var homonculusMainColor: Int;
    public var perfectKillsCount: Int;

    public dynamic function onSetPosCase(cx: Int, cy: Int): Void {
    }

    public var needReleaseActivate: Bool = false;

    public dynamic function onHeroDie(): Void {
    }

    public var smallHitbox: Bool = false;
    public var tailUpdate: (Void -> Void);
    public var lastFootStepFrame: Int = -1;
    public var lastSprPage: Int = -1;

    public function new(game: pr.Game, heroType: String) {
        this.type = heroType;
        super(null, -1, -1);
        this.isAlwaysUpdated = true;
        var dataBlueprints: Array<String> = cast game.data.blueprints;
        this.blueprints = dataBlueprints.copy();
        this.cells = game.data.cells;
        this.life = game.data.life;
        this.maxLife = game.data.maxLife;
        this.curseCounter = game.data.curseCounter;
        var dataInventory: tool.Inventory = game.data.inventory;
        this.inventory = dataInventory.clone();
        this.entitiesLinked = ([] : Array<Entity>);
        super.set_targetable(true);
        this.lastHitTimer = 0.0;
        this.invisibilityTimer = 0.0;
        this.darknessCounter = 0.0;
        this.awake = false;
        this.sideKicks = ([] : Array<Entity>);
        this.runSpd = this.get_infos().props.runSpd;
        this.baseWeight = 1.0;
        this.gravity = 0.065 * this.get_infos().props.gravityFactor;
        this.noDamageDuringBossBattle = null;
        this.setBrutalityTier(game.data.brutalityTier);
        this.setSurvivalTier(game.data.survivalTier);
        this.setTacticTier(game.data.tacticTier);
        this.heroHead = this.createHead();
        this.lockMap = false;
        this.colLayer = 1;
    }

    @:generated public static var __eclids: Array<Int> = [60929, 38538];

    public function get_isRollParry(): Bool {
        if (this.inventory.hasItem("P_Backpack_Shield") && this.weaponsManager.hasInBackpack(tool.weap.BaseShield)) {
            return this.cd.fastCheck.exists(0);
        }
        return false;
    }

    public function get_infos(): { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; } {
        if (this._infos == null) {
            this._infos = Data.hero.byId.get(this.type);
        }
        return this._infos;
    }

    public override function createAttackSource(): Void {
        this.attackSource = new tool.atk.atkSources.HeroAttackSource(this);
    }

    public override function createAttackTarget(): Void {
        this.attackTarget = new tool.atk.atkTargets.HeroAttackTarget(this);
    }

    public function createHead(): tool.HeroHead {
        return new tool.HeroHead();
    }

    public function get_darknessCounterMax(): Float {
        return (cast 12) * 30.0;
    }

    public function reduceDarkness(factor: Float): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(450887680, 0.25 * this.cd.baseFps, false);
        this.darknessCounter *= 1.0 - factor;
    }

    public function shouldTurn(): Bool {
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = controller2.getMovementSticks(null);
        var leftIndex: Int = 11;
        var rightIndex: Int = 13;
        var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
        var value: Float;
        if (controller2.manualLock || controller2.parent.isLocked || (controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id) || Sys.time() < controller2.parent.suspendTimer) {
            value = 0.0;
        } else {
            var parent3: tool.Controller = controller2.parent;
            var primary: Int = parent3.get_bindings().primary[leftIndex];
            var isDown: Bool;
            if ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || primary < 0) {
                isDown = false;
            } else {
                isDown = hxd.Key.isDown(primary);
            }
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int = parent3.get_bindings().secondary[leftIndex];
                if ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || secondary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(secondary);
                }
            } else {
                isDown2 = true;
            }
            var isDown3: Bool;
            if (!isDown2) {
                var third: Int = parent3.get_bindings().third[leftIndex];
                if ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || third < 0) {
                    isDown3 = false;
                } else {
                    isDown3 = hxd.Key.isDown(third);
                }
            } else {
                isDown3 = true;
            }
            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[leftIndex]) && !parent3.padIsDown(parent3.get_bindings().padB[leftIndex])) || parent3.padIsDown(parent3.get_bindings().padC[leftIndex])) {
                value = -1.0 * n;
            } else {
                var parent2: tool.Controller = controller2.parent;
                var primary2: Int = parent2.get_bindings().primary[rightIndex];
                var isDown4: Bool;
                if ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || primary2 < 0) {
                    isDown4 = false;
                } else {
                    isDown4 = hxd.Key.isDown(primary2);
                }
                var isDown5: Bool;
                if (!isDown4) {
                    var secondary2: Int = parent2.get_bindings().secondary[rightIndex];
                    if ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || secondary2 < 0) {
                        isDown5 = false;
                    } else {
                        isDown5 = hxd.Key.isDown(secondary2);
                    }
                } else {
                    isDown5 = true;
                }
                var isDown6: Bool;
                if (!isDown5) {
                    var third2: Int = parent2.get_bindings().third[rightIndex];
                    if ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || third2 < 0) {
                        isDown6 = false;
                    } else {
                        isDown6 = hxd.Key.isDown(third2);
                    }
                } else {
                    isDown6 = true;
                }
                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rightIndex]) && !parent2.padIsDown(parent2.get_bindings().padB[rightIndex])) || parent2.padIsDown(parent2.get_bindings().padC[rightIndex])) {
                    value = 1.0 * n;
                } else {
                    if (controller2.parent.gc == null) {
                        value = 0.0;
                    } else {
                        var value2: Float = 0.0;
                        for (movementStick in movementSticks) {
                            var parentGc: GamePad = controller2.parent.gc;
                            var value3: Float;
                            if (leftDeadZone2 == null) {
                                value3 = -1.0;
                            } else {
                                var leftDeadZone: Float = cast(leftDeadZone2, Float);
                                value3 = (leftDeadZone < 0.0 ? 0.0 : (leftDeadZone > 1.0 ? 1.0 : leftDeadZone));
                            }
                            var value4: Float;
                            if (parentGc.device != null) {
                                var mapping: Int = GamePad.MAPPING[movementStick];
                                var value5: Float = (mapping > -1 && mapping < parentGc.device.values.length) ? parentGc.device.values[mapping] : 0.0;
                                var deadZone: Float = (value3 < 0.0 ? parentGc.deadZone : value3);
                                value4 = (-deadZone < value5 && value5 < deadZone ? 0.0 : value5);
                            } else {
                                value4 = 0.0;
                            }
                            value2 += value4;
                        }
                        value = value2 * n;
                    }
                }
            }
        }
        if (value < 0.0 && this.dir == 1) {
            return true;
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
        var leftIndex2: Int = 11;
        var rightIndex2: Int = 13;
        var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
        var value6: Float;
        if (controller3.manualLock || controller3.parent.isLocked || (controller3.parent.exclusiveId != null && controller3.parent.exclusiveId != controller3.id) || Sys.time() < controller3.parent.suspendTimer) {
            value6 = 0.0;
        } else {
            var parent4: tool.Controller = controller3.parent;
            var primary3: Int = parent4.get_bindings().primary[leftIndex2];
            var isDown7: Bool;
            if ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || primary3 < 0) {
                isDown7 = false;
            } else {
                isDown7 = hxd.Key.isDown(primary3);
            }
            var isDown8: Bool;
            if (!isDown7) {
                var secondary3: Int = parent4.get_bindings().secondary[leftIndex2];
                if ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || secondary3 < 0) {
                    isDown8 = false;
                } else {
                    isDown8 = hxd.Key.isDown(secondary3);
                }
            } else {
                isDown8 = true;
            }
            var isDown9: Bool;
            if (!isDown8) {
                var third3: Int = parent4.get_bindings().third[leftIndex2];
                if ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || third3 < 0) {
                    isDown9 = false;
                } else {
                    isDown9 = hxd.Key.isDown(third3);
                }
            } else {
                isDown9 = true;
            }
            if (!(!isDown9 && !parent4.padIsDown(parent4.get_bindings().padA[leftIndex2]) && !parent4.padIsDown(parent4.get_bindings().padB[leftIndex2])) || parent4.padIsDown(parent4.get_bindings().padC[leftIndex2])) {
                value6 = -1.0 * n2;
            } else {
                var parent5: tool.Controller = controller3.parent;
                var primary4: Int = parent5.get_bindings().primary[rightIndex2];
                var isDown10: Bool;
                if ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || primary4 < 0) {
                    isDown10 = false;
                } else {
                    isDown10 = hxd.Key.isDown(primary4);
                }
                var isDown11: Bool;
                if (!isDown10) {
                    var secondary4: Int = parent5.get_bindings().secondary[rightIndex2];
                    if ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || secondary4 < 0) {
                        isDown11 = false;
                    } else {
                        isDown11 = hxd.Key.isDown(secondary4);
                    }
                } else {
                    isDown11 = true;
                }
                var isDown12: Bool;
                if (!isDown11) {
                    var third4: Int = parent5.get_bindings().third[rightIndex2];
                    if ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || third4 < 0) {
                        isDown12 = false;
                    } else {
                        isDown12 = hxd.Key.isDown(third4);
                    }
                } else {
                    isDown12 = true;
                }
                if (!(!isDown12 && !parent5.padIsDown(parent5.get_bindings().padA[rightIndex2]) && !parent5.padIsDown(parent5.get_bindings().padB[rightIndex2])) || parent5.padIsDown(parent5.get_bindings().padC[rightIndex2])) {
                    value6 = 1.0 * n2;
                } else {
                    if (controller3.parent.gc == null) {
                        value6 = 0.0;
                    } else {
                        var value7: Float = 0.0;
                        for (movementStick2 in movementSticks2) {
                            var parentGc2: GamePad = controller3.parent.gc;
                            var value8: Float;
                            if (leftDeadZone3 == null) {
                                value8 = -1.0;
                            } else {
                                var leftDeadZone4: Float = cast(leftDeadZone3, Float);
                                value8 = (leftDeadZone4 < 0.0 ? 0.0 : (leftDeadZone4 > 1.0 ? 1.0 : leftDeadZone4));
                            }
                            var value9: Float;
                            if (parentGc2.device != null) {
                                var mapping2: Int = GamePad.MAPPING[movementStick2];
                                var value10: Float = (mapping2 > -1 && mapping2 < parentGc2.device.values.length) ? parentGc2.device.values[mapping2] : 0.0;
                                var deadZone2: Float = (value8 < 0.0 ? parentGc2.deadZone : value8);
                                value9 = (-deadZone2 < value10 && value10 < deadZone2 ? 0.0 : value10);
                            } else {
                                value9 = 0.0;
                            }
                            value7 += value9;
                        }
                        value6 = value7 * n2;
                    }
                }
            }
        }
        return value6 > 0.0 && this.dir == -1;
    }

    public function shouldGetFlawlessAchievement(): Bool {
        var flag: Null<Bool> = (this.noDamageDuringBossBattle == null ? false : this.noDamageDuringBossBattle);
        if (cast(flag, Bool)) {
            return !this.inventory.hasAspect();
        }
        return false;
    }

    public override function init(): Void {
        this.initCDBData();
        this.heroSignals = new tool.signals.HeroSignals();
        this.mainSkillsManager.init();
        this.weaponsManager.init();
        this.activeSkillsManager.init();
        if (!this.awake) {
            return;
        }
        this.speedComboRun = 0.4;
        this.cd._setF(773849088, this.cd.baseFps, false);
        this.controller = Boot.ME.controller.createAccess("hero", null);
        this.controller.rightDeadZone = cast 0;
        this.onEquipedItemsChange(false, true);
        this.initSFXArrays();
        this.initSpeechDeck();
        super.init();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Null<Int> = 3;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    flag = infosFlagsProps2.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var keepSfx: (Void -> Bool) = function(): Bool {
        var levelMap2: LevelMap;
        var flag2: Bool;
        if (this.life > 0 && !this.destroyed && this._level != null) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var n2: Null<Int> = 3;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap2.infos.flagsProps;
            if (null != null) {
                flag2 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag2 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n2 != null) {
                        flag2 = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                    } else {
                        if (null != null) {
                            flag2 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag2 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (!flag2) {
                return pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap2.infos.group != 3 && levelMap2.infos.group != 1;
            }
            return true;
        }
        return false;
    };
            (this._level.lAudio.playEventOn(tool.MusicManager.get("crypt_loop", null), this, null, null, null)).holdWhile(keepSfx, true, 0.25, function(chan: hxd.snd.Channel) {
        var value: Float = this.darknessCounter / this.get_darknessCounterMax();
        chan.set_volume(1.2 * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)));
    });
        }
        if (this.curseCounter > 0) {
            this.setAffectS(32, 99999.0);
        }
        this.oldTime = -1.0;
        if (((this._level == null ? null : this._level.game.user)).userStats.bossRushData != null) {
            (((this._level == null ? null : this._level.game.user)).userStats.bossRushData).giveMissingBlueprints(this, ((this._level == null ? null : this._level.game.user)).itemMeta);
        }
        this.onSprAlphaChanged = this.onHeroAlphaChanged;
        if (this._level.game.hud != null) {
            this._level.game.hud.initHero();
        }
        this._level.game.gameSignals.heroInitDone.dispatch(this);
        this.runSpeedOnTrap = cast((cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2, Float);
    }

    public function initCDBData(): Void {
        this.heroLightIntensityMin = cast 1;
        this.heroLightIntensityMax = 2.2;
        this.cameraTiltDelay = 0.6;
        this.poisonedWaterDelay = 0.21;
        this.modBloodthirstMinLife = 0.1;
        this.modBloodthirstDamageValue = 0.03;
        this.modBloodthirstDamageDelay = 0.33;
        this.darknessHitPowerMin = 0.1;
        this.darknessHitPowerMax = cast 6;
        this.darknessHitPowerMaxRatio = cast 2;
        this.infectionMobLeftPercentage = 0.1;
        this.infectionReductionOnMobKill = 1.8;
        this.infectionMax = Std.int(cast 500);
        this.infectionTierCount = Std.int(cast 10);
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("InfectionSpeed"));
        var infectionSpeedReductions: Array<Float> = (info == null ? null : info.value0);
        this.infectionSpeedReductions = infectionSpeedReductions;
        var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("InfectionSpeed"));
        var values: Array<Float> = (info2 == null ? null : info2.value1);
        this.infectionSpeedMobLeftPercentages = values;
        this.homonculusMainColor = 7519055;
        this.perfectKillsCount = Std.int(cast 60);
    }

    public override function initSpeechDeck(): Void {
        this.customHitSound = ([] : Array<hxd.res.Sound>);
        this.customAtkSound = ([] : Array<hxd.res.Sound>);
        if (this.hasSkin(null, "Simon")) {
            this.speechSfxDeck = new RandDeck(null);
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Simon_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.shuffle();
            this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/simon_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        } else {
            if (this.hasSkin(null, "RichterROB")) {
                this.speechSfxDeck = new RandDeck(null);
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_017.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_018.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_019.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.speechSfxDeck.shuffle();
                this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/richter_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
            } else {
                if (this.hasSkin(null, "Maria")) {
                    this.speechSfxDeck = new RandDeck(null);
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Maria_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.speechSfxDeck.shuffle();
                    this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/maria_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
                } else {
                    if (this.hasSkin(null, "Hector")) {
                        this.speechSfxDeck = new RandDeck(null);
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Hector_text_017.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.speechSfxDeck.shuffle();
                        this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/hector_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
                    } else {
                        if (this.hasSkin(null, "Alucard")) {
                            this.speechSfxDeck = new RandDeck(null);
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.speechSfxDeck.shuffle();
                            this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
                        } else {
                            if (this.hasSkin(null, "Sypha")) {
                                this.speechSfxDeck = new RandDeck(null);
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Sypha_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.speechSfxDeck.shuffle();
                                this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/sypha_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
                            } else {
                                if (this.hasSkin(null, "Trevor")) {
                                    this.speechSfxDeck = new RandDeck(null);
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Trevor_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.speechSfxDeck.shuffle();
                                    this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_atk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                    this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/trevor_atk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                } else {
                                    if (this.hasSkin(null, "HauntedArmor")) {
                                        this.speechSfxDeck = new RandDeck(null);
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.speechSfxDeck.shuffle();
                                        this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.customHitSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_atk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_atk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.customAtkSound.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Armor_atk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
                                        this.footStepAdd = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/armor_step1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/armor_step2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/armor_step3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/armor_step4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/armor_step5.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/armor_step6.wav", hxd.res.Sound); }) : hxd.res.Sound)];
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function hasAnySpeedBuff(): Bool {
        var spdComboKills: Float = this.spdComboKills;
        var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = this.get_infos().props;
        var value: Float = (spdComboKills >= props.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= this.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        if (!(0.0 < value)) {
            if (this.affects[72].length <= 0) {
                if (this.affects[69].length <= 0) {
                    if (this.affects[71].length <= 0) {
                        if (this.affects[70].length <= 0) {
                            return this.activeSkillsManager.hasAnySpeedBuff();
                        }
                    }
                }
            }
        }
        return true;
    }

    public function speedBuffTimeLeftS(): Float {
        var value: Float = this.spdComboFrames / 30.0;
        var highestAffectDurationS4: Float = super.getHighestAffectDurationS(72);
        var highestAffectDurationS: Float = super.getHighestAffectDurationS(69);
        var highestAffectDurationS2: Float = super.getHighestAffectDurationS(71);
        var highestAffectDurationS3: Float = super.getHighestAffectDurationS(70);
        var activeSkillsManagerSpeedBuffTimeLeftS: Float = this.activeSkillsManager.speedBuffTimeLeftS();
        var highestAffectDurationS3_2: Float = (activeSkillsManagerSpeedBuffTimeLeftS < highestAffectDurationS3 ? highestAffectDurationS3 : activeSkillsManagerSpeedBuffTimeLeftS);
        var highestAffectDurationS2_2: Float = (highestAffectDurationS3_2 < highestAffectDurationS2 ? highestAffectDurationS2 : highestAffectDurationS3_2);
        var highestAffectDurationS5: Float = (highestAffectDurationS2_2 < highestAffectDurationS ? highestAffectDurationS : highestAffectDurationS2_2);
        var highestAffectDurationS4_2: Float = (highestAffectDurationS5 < highestAffectDurationS4 ? highestAffectDurationS4 : highestAffectDurationS5);
        return (highestAffectDurationS4_2 < value ? value : highestAffectDurationS4_2);
    }

    public function getInfectionMax(): Float {
        return this.infectionMax;
    }

    public function getTierInfectionCount(): Int {
        return this.infectionTierCount;
    }

    public function setInfection(n: Float, notify: Null<Bool> = true): Void {
        if (n == this._level.game.data.heroInfection) {
            return;
        }
        var infectionMax: Float = this.getInfectionMax();
        this._level.game.data.heroInfection = (n < 0.0 ? 0.0 : (infectionMax < n ? infectionMax : n));
        var oldTier: Int = this._level.game.data.infectionTier;
        var tierInfectionValue: Float = this.getInfectionMax() / this.getTierInfectionCount();
        this._level.game.data.infectionTier = Std.int(this._level.game.data.heroInfection / tierInfectionValue);
        this.refreshInfectionHud();
        if (oldTier < this._level.game.data.infectionTier && !this.cd._hasSetF(247463936, 5.0 * this.cd.baseFps, false)) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/gpfeedback/malaise_tier.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this.notifyAboutInfectionTier(cast(notify, Bool));
        }
    }

    public function refreshInfectionHud(): Void {
        this._level.game.hud.updateInfection(this._level.game.data.heroInfection, this.getInfectionMax(), this.getTierInfectionCount());
    }

    public function notifyAboutInfectionTier(notify: Bool): Void {
        var flag: Bool;
        if (notify && this.life > 0 && !this.destroyed) {
            var cd2: tool.Cooldown = this.cd;
            var value: Float = cast((cast Data.truelle.byId.get("InfectionTierAnnounceCD") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float) * cd2.baseFps;
            if (cd2.fastCheck.exists(249561088)) {
                flag = true;
            } else {
                cd2._setF(249561088, value, false);
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        var iconList: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in pr.Infection.getRulesActivatingAtTier(this._level.game.data.infectionTier)) {
            iconList.push(Assets.getInfectionRule(item.ruleId));
        }
        this._level.game.log.titleWithIconList(Lang.t.get("Your malaise tier has increased!",null), iconList, 16754176, Assets.gameElements.getTile("affectInfection"));
    }

    public function getInfectionTickLimitS(): Null<Float> {
        if (this.inventory.hasItem("P_ScaledHealth")) {
            return (cast Data.item.byId.get("P_ScaledHealth") : Rows.ItemRow2).props.limit;
        }
        return 0.35;
    }

    public function addInfection(n: Float, notify: Null<Bool> = true, forced: Null<Bool> = false): Void {
        if (cast(forced, Bool) || !(0.0 >= n) && !this._level.game.infection.isLessThanTenPrctMobsLeft) {
            var user: User = (this._level == null ? null : this._level.game.user);
            if (user.br_hasInfection()) {
                var value: Float;
                value = this._level.game.data.heroInfection + n;
                var infectionMax: Float;
                infectionMax = this.getInfectionMax();
                var infectionMax2: Float;
                if (value < 0.0) {
                    infectionMax2 = 0.0;
                } else {
                    if (infectionMax < value) {
                        infectionMax2 = infectionMax;
                    } else {
                        infectionMax2 = value;
                    }
                }
                this.setInfection(infectionMax2, notify);
                return;
            }
        }
    }

    public function removeInfection(n: Float, notify: Null<Bool> = true, fromMobKill: Null<Bool> = false): Void {
        if (n <= 0.0 || this._level.game.infection.isLessThanTenPrctMobsLeft && cast(fromMobKill, Bool)) {
            return;
        }
        var old: Float = this._level.game.data.heroInfection;
        var value: Float = this._level.game.data.heroInfection - n;
        this.setInfection((value > 0.0 ? value : 0.0), notify);
        if (cast(notify, Bool) && this._level.game.data.heroInfection < old) {
            super.popText(Lang.t.get("Infection au Mal-être réduite",null), 2861665);
        }
    }

    public override function statusNeedsToBlink(pa: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }, s: String): Bool {
        var result: Bool;
        if (s == "affectSpeedUp") {
            result = this.speedBuffTimeLeftS() <= 3.0;
        } else {
            return super.statusNeedsToBlink(pa, s);
        }
        return result;
    }

    public function initSpeedComboTimer(): Void {
        var value: Float = 30.0 * this.get_infos().props.speedComboDecayTime;
        var count: Null<Int>;
        if (this.inventory.hasItem("P_SpeedBuff")) {
            count = (cast Data.item.byId.get("P_SpeedBuff") : Rows.ItemRow2).props.count;
        } else {
            count = 1;
        }
        var value2: Float = value * cast(count, Int);
        var count2: Null<Int>;
        if (this.inventory.hasItem("ASP_GottaGoFast")) {
            count2 = (cast Data.item.byId.get("ASP_GottaGoFast") : Rows.ItemRow2).props.count;
        } else {
            count2 = 1;
        }
        this.spdComboFrames = value2 * cast(count2, Int);
    }

    public function addKillCount(mob: en.Mob): Void {
        if ((mob == null || mob != null && mob._team == this._level.teamMob && !mob.isTrashMob()) && this.life > 0 && !this.destroyed) {
            this._level.game.data.killCount++;
            var dataKillCount: Int = this._level.game.data.killCount;
            var dataMaxKillCount: Int = this._level.game.data.maxKillCount;
            this._level.game.data.maxKillCount = (dataMaxKillCount < dataKillCount ? dataKillCount : dataMaxKillCount);
            {
                var gameHud: HUD = this._level.game.hud;
                var killCount: Int = this._level.game.data.killCount;
                if (gameHud.game.data.maxKillCount >= Std.int(Std.int(cast 60))) {
                    gameHud.killCount.setIcon(Assets.fx.getTile("iconPerfect60"));
                    gameHud.killCount.onResize();
                } else {
                    if (gameHud.game.data.maxKillCount >= Std.int(Std.int(cast 60) * 0.5)) {
                        gameHud.killCount.setIcon(Assets.fx.getTile("iconPerfect30"));
                        gameHud.killCount.onResize();
                    }
                }
                if (killCount < 0) {
                    killCount = 0;
                }
                gameHud.killCount.setValue(killCount, true);
            }
            if (this._level.game.data.killCount == this._level.game.data.maxKillCount) {
                if (this._level.game.data.maxKillCount == Std.int(this.perfectKillsCount * 0.5)) {
                    super.popText(Std.string("x" + Std.int(this.perfectKillsCount * 0.5)), 14626093);
                    this._level.fx.perfectKillsDeathFeedback(this, false);
                    var audioRecv1 = Audio.ME;
                    var loader1: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv1.playUIEvent((cast loader1.loadCache("sfx/gpfeedback/perfectKillsStep.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
                if (this._level.game.data.maxKillCount == this.perfectKillsCount) {
                    super.popText(Std.string("x" + this.perfectKillsCount), 15375872);
                    this._level.fx.perfectKillsDeathFeedback(this, true);
                    var audioRecv = Audio.ME;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playUIEvent((cast loader.loadCache("sfx/gpfeedback/perfectKillsStep.wav", hxd.res.Sound) : hxd.res.Sound), null);
                }
            }
        }
    }

    public function onMobDeath(mob: en.Mob): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        this.initSpeedComboTimer();
        var spdComboKills2: Float = this.spdComboKills;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = this.get_infos().props;
        var old: Float = (spdComboKills2 >= props2.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= this.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        var n: Int = this.spdComboKills + 1;
        var propsSpeedComboMaxMobs: Int = Std.int(this.get_infos().props.speedComboMaxMobs);
        var propsSpeedComboMaxMobs2: Int;
        if (n < 0) {
            propsSpeedComboMaxMobs2 = 0;
        } else {
            if (propsSpeedComboMaxMobs < n) {
                propsSpeedComboMaxMobs2 = propsSpeedComboMaxMobs;
            } else {
                propsSpeedComboMaxMobs2 = n;
            }
        }
        this.spdComboKills = propsSpeedComboMaxMobs2;
        var spdComboKills3: Float = this.spdComboKills;
        var props3: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = this.get_infos().props;
        var value: Float = (spdComboKills3 >= props3.speedComboMaxMobs ? 1.0 : (this.spdComboKills >= this.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        if (old != value) {
            this._level.fx.speedComboChange(this, true);
            this.customStatuses.remove("affectSpeedUp");
            this.refreshIcons();
            this.customStatuses.push("affectSpeedUp");
            this.refreshIcons();
        }
        this.addKillCount(mob);
        this.mainSkillsManager.onMobDeath(mob);
        this.weaponsManager.onMobDeath(mob);
        if (this.cd.fastCheck.exists(671088640) && !mob.cd.fastCheck.exists(668991488)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(671088640);
            Audio.ME.fadeModalEffect(0.0);
            this._level.lAudio.playEvent(GetAudio.inlineL62(Audio.a, "damned_vigor_success", SoundType.GpFeedback), null, null, null);
        }
    }

    public function onOpponentAdded(opponent: Entity): Void {
        if (Std.is(opponent, en.Mob)) {
            var mob: en.Mob = (cast opponent : en.Mob);
            var flag: Bool;
            if (this.inventory.countItemKind("Pokebomb") > 0) {
                var user: User;
                user = this._level == null ? null : this._level.game.user;
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = user.getPokebombBlueprintFor(mob._infos.id, cast this.blueprints) != null;
            } else {
                flag = false;
            }
            if (flag) {
                mob.customStatuses.remove("pokeBombOk");
                mob.refreshIcons();
                mob.customStatuses.push("pokeBombOk");
                mob.refreshIcons();
            }
        }
    }

    public override function onReload(): Void {
        super.onReload();
        super.set_sprAlpha(1.0);
        this.inventory.onReload();
        var caltrops: Array<en.Caltrop> = pr.Level.inlineL41(this._level.entitiesByClass, 62480);
        if (caltrops.length > 0) {
            var fn: ((Dynamic, Dynamic) -> Int) = ((c1: en.Caltrop, c2: en.Caltrop) -> c2.birth - c1.birth);
            caltrops.sort(fn);
            for (i in 0...caltrops.length) {
                caltrops[i].birth = 0 - i;
            }
        }
    }

    public function updateMaxLife(): Void {
        var r: Float = this.life / this.maxLife;
        var ratioRally: Float = this.curRally / this.maxLife;
        var ratioBonus: Float = this.bonusLife / this.maxLife;
        this.maxLife = Const.scaleHeroLifeToTier(this.get_infos().props.heroLife, this.inventory, this.brutalityTier, this.tacticTier, this.survivalTier);
        var value: Float = this.maxLife * r;
        var value2: Int;
        if (value >= 0.0) {
            value2 = Std.int(value);
        } else {
            var value3: Int = Std.int(value);
            value2 = (value == value3 ? value3 : value3 - 1);
        }
        this.initLife(value2, this.maxLife);
        var value4: Float = this.maxLife * ratioBonus;
        var value5: Int;
        if (value4 >= 0.0) {
            value5 = Std.int(value4);
        } else {
            var value6: Int = Std.int(value4);
            value5 = (value4 == value6 ? value6 : value6 - 1);
        }
        this.bonusLife = value5;
        var value7: Float = this.maxLife * ratioRally;
        var value8: Int;
        if (value7 >= 0.0) {
            value8 = Std.int(value7);
        } else {
            var value9: Int = Std.int(value7);
            value8 = (value7 == value9 ? value9 : value9 - 1);
        }
        this.curRally = value8;
    }

    public function overrideMaxLife(newMaxLife: Int): Void {
        var r: Float = this.life / this.maxLife;
        var ratioRally: Float = this.curRally / this.maxLife;
        var ratioBonus: Float = this.bonusLife / this.maxLife;
        this.maxLife = newMaxLife;
        var value: Float = this.maxLife * r;
        var value2: Int;
        if (value >= 0.0) {
            value2 = Std.int(value);
        } else {
            var value3: Int = Std.int(value);
            value2 = (value == value3 ? value3 : value3 - 1);
        }
        this.initLife(value2, this.maxLife);
        var value4: Float = this.maxLife * ratioBonus;
        var value5: Int;
        if (value4 >= 0.0) {
            value5 = Std.int(value4);
        } else {
            var value6: Int = Std.int(value4);
            value5 = (value4 == value6 ? value6 : value6 - 1);
        }
        this.bonusLife = value5;
        var value7: Float = this.maxLife * ratioRally;
        var value8: Int;
        if (value7 >= 0.0) {
            value8 = Std.int(value7);
        } else {
            var value9: Int = Std.int(value7);
            value8 = (value7 == value9 ? value9 : value9 - 1);
        }
        this.curRally = value8;
        HUD.ME.updateLifeSize(newMaxLife / 100.0);
    }

    public override function setSurvivalTier(v: Int): Void {
        super.setSurvivalTier(v);
        this.updateMaxLife();
    }

    public override function setBrutalityTier(v: Int): Void {
        super.setBrutalityTier(v);
        this.updateMaxLife();
    }

    public override function setTacticTier(v: Int): Void {
        super.setTacticTier(v);
        this.updateMaxLife();
    }

    public function computeTiers(): Void {
        this.setTacticTier(1 + this.inventory.countTacticUp());
        this.setSurvivalTier(1 + this.inventory.countSurvivalUp());
        this.setBrutalityTier(1 + this.inventory.countBrutalityUp());
        this.updateMaxLife();
    }

    public override function prepareSave(): Bool {
        if (!this.activeSkillsManager.prepareSave()) {
            return false;
        }
        this.cleanupSidekicks();
        return super.prepareSave();
    }

    public function initAnims(): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initAnims();
        super.set_easeSpritePos(true);
        this.initScarf();
        this.initColorMap();
        this.selfLight = super.createConfLight("Hero");
        super.enableBar(65344, false);
        this.curTrail = 0;
        var n: Int = Std.int(cast 30);
        var trail: Array<HSprite> = ([] : Array<HSprite>);
        if (n > 0) {
            trail[n - 1] = cast null;
        }
        this.trail = trail;
        var trailLength: Int = this.trail.length;
        var e: HSprite;
        for (i in 0...trailLength) {
            e = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame);
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.5;
            ePivot.centerFactorY = 0.5;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            var eColor: h3d.Vector;
            eColor = e.color;
            var value: Null<Float>;
            value = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int;
            n2 = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            eColor.x = (n2 >> 16 & 255) / 255.0;
            eColor.y = (n2 >> 8 & 255) / 255.0;
            eColor.z = (n2 & 255) / 255.0;
            eColor.w = (n2 >>> 24) / 255.0;
            e.set_visible(false);
            this.trail[i] = e;
        }
        super.disableBar();
        this.heroHead.init(this._level, null);
        this.lastHeadPos = new tool.FPoint(0.0, 0.0);
        if (this.curseCounter > 0) {
            if (this.curseLabel == null) {
                this.curseLabel = new LightTip(this, Direction.Up);
            }
            this.curseLabel.clear();
            this.curseLabel.addText(Lang.t.untranslated(Std.string(this.curseCounter) + "{iconCursed@img}"), null);
        } else {
            if (this.curseLabel != null) {
                this.curseLabel.destroyed = true;
            }
            this.curseLabel = null;
        }
        this.outlineColor = -16777216 | Main.ME.options.outlineHeroColor;
        if (Main.ME.options.outlineHero) {
            super.enableOutline();
        }
        if (this.affects[124].length > 0) {
            super.initIceClones();
            for (c in this.iceClones) {
                c.e.set_visible(true);
            }
        }
    }

    public function getSkinInfo(): Rows.SkinRow {
        var user: User = this._level == null ? null : this._level.game.user;
        if (user != null) {
            var user2: User = this._level == null ? null : this._level.game.user;
            return (cast user2.getHeroSkinInfos());
        }
        if (pr.Game.ME != null && pr.Game.ME.user != null) {
            return (cast pr.Game.ME.user.getHeroSkinInfos());
        }
        return null;
    }

    public function applySkin(skinId: String): Void {
        var user: User = this._level == null ? null : this._level.game.user;
        var oldLib: SpriteLib;
        var skinId2: String = skinId;
        if (skinId == null) {
            skinId2 = "PrisonerDefault";
        }
        try {
            var get2: Rows.ItemRow2 = Data.item.byId.get(skinId2);
            if (get2 == null) {
                skinId2 = "PrisonerDefault";
            }
        } catch (get2:Dynamic) {
            skinId2 = "PrisonerDefault";
        }
        var group: Int = (cast Data.item.byId.get(skinId2) : Rows.ItemRow2).group;
        if (group != 13) {
            throw skinId2 + " is not a Skin ID !";
        }
        @:bypassAccessor user.heroSkin = skinId2;
        oldLib = this.spr == null ? null : this.spr.lib;
        this.disposeGfx();
        this.initGfx();
        if (oldLib != null && oldLib.children.length == 0) {
            oldLib.destroy();
        }
        this.initSpeechDeck();
    }

    public function initScarf(): Void {
        if (this.scarf != null) {
            this.scarf.dispose();
        }
        var inf: Rows.SkinRow = this.getSkinInfo();
        this.scarf = tool.ScarfSegment.ScarfManager.create(this, inf.item);
    }

    public function getGlowColorsData(): Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> {
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        var skinInfo: Rows.SkinRow = (cast user.getHeroSkinInfos());
        return tool.CdbTypeConverter.getGlowData(cast skinInfo);
    }

    public function initColorMap(): Void {
        var s: ColorMap = (cast this.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            this.spr.removeShader(s);
        }
        var inf: Rows.SkinRow = this.getSkinInfo();
        var map: h3d.mat.Texture = Assets.getHeroColorMap(inf);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
        var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.getGlowColorsData();
        super.setGlowDatas(glowColorsData, null);
        this.heroHead.heroHasHead = inf.head;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 14888237, "minimapHero", null, true, null, null, null);
    }

    public function onLevelChanged(oldLevel: pr.Level): Void {
        if (this._level != null) {
            this.weaponsManager.onLevelChanged();
            this.activeSkillsManager.onLevelChanged();
        }
        this.removeLevelPerkCd(this._level != null && (this._level.isSubLevel || oldLevel != null && oldLevel.isSubLevel));
        this.assistMapRevealed = false;
    }

    public override function disposeGfx(): Void {
        super.removeAllLights(true);
        super.disposeGfx();
        if (this.tutoTip != null) {
            this.tutoTip.destroyed = true;
            this.tutoTip = null;
        }
        if (this.darknessHoles != null) {
            for (e in this.darknessHoles) {
                var eS: HSprite;
                eS = e.s;
                if (eS != null && eS.parent != null) {
                    eS.parent.removeChild(eS);
                }
            }
            this.darknessHoles = ([] : Array<{ var dr: Float; var s: HSprite; var scale: Float; }>);
        }
        if (this.darknessDeferred != null) {
            var darknessDeferred: DarknessRemover = this.darknessDeferred;
            if (darknessDeferred != null && darknessDeferred.parent != null) {
                darknessDeferred.parent.removeChild(darknessDeferred);
            }
            this.darknessDeferred = null;
        }
        if (this.trail != null) {
            for (e in this.trail) {
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
        if (this.curseLabel != null) {
            this.curseLabel.destroyed = true;
            this.curseLabel = null;
        }
        if (this.scarf != null) {
            this.scarf.dispose();
            this.scarf = null;
        }
        this.trail = null;
        this.heroHead.dispose();
    }

    public function hasSkin(model: String, itemId: String): Bool {
        var user: User = this._level == null ? null : this._level.game.user;
        if (user == null || this.getSkinInfo() == null) {
            return false;
        }
        if (model != null) {
            return this.getSkinInfo().model == model;
        }
        return itemId != null && this.getSkinInfo().item == itemId;
    }

    public function hasAPurpleSkin(): Bool {
        if (this.getSkinInfo() == null) {
            return false;
        }
        return (cast this.getSkinInfo() : Data.Skin).item.dlc == "Purple";
    }

    public function onPickupLoot(loot: en.Loot): Void {
    }

    public function addMoney(v: Int, noStats: Bool = false): Void {
        if (v < 0) {
            tool.log.LogUtils.logWarning("Try to add negative money amount " + v, cast { fileName: "src/en/Hero.hx", lineNumber: 1068, className: "en.Hero", methodName: "addMoney" });
            return;
        }
        this.heroSignals.moneyGainedSignal.dispatch(v);
        var gameData: tool.GameData = this._level.game.data;
        gameData.money += v;
        this.hudSetMoney(this._level.game.data.money);
        if (!noStats) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var userStats: UserStats = user.userStats;
            userStats.goldEarned += v;
        }
        var user2: User = (this._level == null ? null : this._level.game.user);
        user2.userStats.checkGreaterQuantityGold();
    }

    public function substractMoney(v: Int, noStats: Bool = false): Void {
        if (v < 0) {
            tool.log.LogUtils.logWarning("Try to subtract negative money amount " + v, cast { fileName: "src/en/Hero.hx", lineNumber: 1083, className: "en.Hero", methodName: "substractMoney" });
            return;
        }
        if (this._level.game.data.money < v) {
            tool.log.LogUtils.logWarning('Try to subtract greater money amount than holds. Subtract amount $v - stored amount ${this._level.game.data.money}', cast { fileName: "src/en/Hero.hx", lineNumber: 1088, className: "en.Hero", methodName: "substractMoney" });
            v = this._level.game.data.money;
        }
        var gameData: tool.GameData = this._level.game.data;
        gameData.money -= v;
        this.hudSetMoney(this._level.game.data.money);
        if (!noStats) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var userStats: UserStats = user.userStats;
            userStats.goldSpent += v;
        }
        var user2: User = (this._level == null ? null : this._level.game.user);
        user2.userStats.checkGreaterQuantityGold();
    }

    public function tryToSubstractMoney(v: Int, noStats: Bool = false): Int {
        {
            var flag: Bool = v > this._level.game.data.money;
            if (flag) {
                v = this._level.game.data.money;
            }
        }
        this.substractMoney(v, noStats);
        return v;
    }

    public function addDebt(v: Int, noStats: Bool = false): Void {
        if (v < 0) {
            tool.log.LogUtils.logWarning("Try to add negative debt amount " + v, cast { fileName: "src/en/Hero.hx", lineNumber: 1108, className: "en.Hero", methodName: "addDebt" });
            return;
        }
        var gameData: tool.GameData = this._level.game.data;
        gameData.debt += v;
        this._level.game.hud.debtCount.setValue(this._level.game.data.debt, true);
    }

    public function substractDebt(v: Int, noStats: Bool = false): Void {
        if (v < 0) {
            tool.log.LogUtils.logWarning("Try to subtract negative debt amount " + v, cast { fileName: "src/en/Hero.hx", lineNumber: 1118, className: "en.Hero", methodName: "substractDebt" });
            return;
        }
        if (v >= this._level.game.data.debt) {
            this._level.game.data.debt = 0;
            this._level.game.hud.debtCount.setValue(this._level.game.data.debt, true);
            return;
        }
        var gameData: tool.GameData = this._level.game.data;
        gameData.debt -= v;
        this._level.game.hud.debtCount.setValue(this._level.game.data.debt, true);
    }

    public function addGoldCombo(v: Int): Void {
        if (v < 0) {
            tool.log.LogUtils.logWarning("Try to add negative gold combo amount " + v, cast { fileName: "src/en/Hero.hx", lineNumber: 1133, className: "en.Hero", methodName: "addGoldCombo" });
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var cdBaseFps: Float = this.cd.baseFps;
        if (!cd2.fastCheck.exists(469762048)) {
            cd2._setF(469762048, cdBaseFps, false);
        }
        this.goldCombo += v;
        var gameHud: HUD = this._level.game.hud;
        var goldCombo: Int = this.goldCombo;
        if (goldCombo > 0) {
            gameHud.setGoldComboVisibility(true);
        } else {
            gameHud.setGoldComboVisibility(false);
        }
        gameHud.goldCombo.setValue(goldCombo, true);
    }

    public function addCells(v: Int, noStats: Bool = false): Void {
        v = (v > 0 ? v : 0);
        this.cells += v;
        this.hudSetCells(this.cells);
        if (!noStats) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var userStats: UserStats = user.userStats;
            userStats.cellsEarned += v;
            this._level.game.incrStatsEarnedCells(v);
        }
        var user2: User = (this._level == null ? null : this._level.game.user);
        user2.userStats.checkGreaterQuantityCell();
#if deadcells_windows
        pr.ChromaEffectPlayer.instance().play(chroma.effects.ChromaEffectList.cellCollectEffect);
#end
    }

    public function substractCells(v: Int, noStats: Bool = false): Void {
        var cells: Int = this.cells;
        var v2: Int = (v < cells ? v : cells);
        v = v2;
        this.cells -= v;
        this.hudSetCells(this.cells);
        if (!noStats) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var userStats: UserStats = user.userStats;
            userStats.cellsSpent += v;
        }
        var user2: User = (this._level == null ? null : this._level.game.user);
        user2.userStats.checkGreaterQuantityCell();
    }

    public function wakeup(lvl: pr.Level, cx: Int, cy: Int): Void {
        if (this.awake) {
            tool.log.LogUtils.logWarning("Hero already awake", cast { fileName: "src/en/Hero.hx", lineNumber: 1167, className: "en.Hero", methodName: "wakeup" });
            return;
        }
        this.awake = true;
        super.set_level(lvl);
        super.set_team(this._level.teamHero);
        this._team.teamSignals.opponentAdded.add(this.onOpponentAdded, null, null, null);
        this.init();
        this.setPosCase(cx, cy, null, null);
        super.cancelVelocities();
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
            var v: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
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

    public function getTrackerPositionY(trackerName: String): Float {
        var v: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        var b: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(trackerName);
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        return v;
    }

    public function getTrackerPositionX(trackerName: String): Float {
        var v: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        var b: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(trackerName);
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        return v;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.awake) {
            this.controller.dispose();
            this.weaponsManager.dispose();
            this.mainSkillsManager.dispose();
            this.activeSkillsManager.dispose();
            this._team.teamSignals.opponentAdded.remove(this.onOpponentAdded);
        }
    }

    public override function initLife(v: Float, max: Null<Int>): Void {
        super.initLife(v, max);
        this.curRally = v;
    }

    public function setLifeAndRally(life: Int, rally: Int): Void {
        var maxLife2: Int = this.maxLife;
        var maxLife: Int;
        if (life < 0) {
            maxLife = 0;
        } else {
            if (maxLife2 < life) {
                maxLife = maxLife2;
            } else {
                maxLife = life;
            }
        }
        this.life = maxLife;
        var maxLife3: Int = this.maxLife;
        var life2: Int;
        if (rally < life) {
            life2 = life;
        } else {
            if (maxLife3 < rally) {
                life2 = maxLife3;
            } else {
                life2 = rally;
            }
        }
        this.curRally = life2;
        this.updateLifeBar();
    }

    public function toggleFullInvincibility(on: Bool): Void {
        if (on) {
            this.hasRepelling = false;
            this._level.game.hero.setAffectS(5, 99999.0);
            for (mob in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                mob.setAffectS(9, 99999.0);
            }
        } else {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._unsetK(67108864);
            this.hasRepelling = true;
            this._level.game.hero.removeAllAffects(5);
            this._level.game.hero.setAffectS(5, 0.3);
            for (mob in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                mob.removeAllAffects(9);
                mob.setAffectS(9, 1.0);
            }
        }
    }

    public function refillAllAmmo(): Void {
        this.weaponsManager.refillAllAmmo();
    }

    public function clean(): Void {
        if (this._level != null) {
            this._level.lastHeroCX = this.cx;
            this._level.lastHeroCY = this.cy;
            this.activeSkillsManager.killEntities();
            this.weaponsManager.killEntities();
            this.clearSideKicks();
            this.clearPets();
            this.disposeGfx();
            var bullets: Array<en.Bullet> = ([] : Array<en.Bullet>);
            for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (item.parent == this) {
                    bullets.push(item);
                }
            }
            for (b in bullets) {
                b.destroy();
            }
            for (a in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                a.destroy();
            }
            var cc: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
            if (cc != null) {
                this.entitiesLinked.push(cc);
            }
            for (e in this.entitiesLinked) {
                if (e != null && !e.destroyed) {
                    e.disposeGfx();
                }
            }
            this.heroSignals.cleanSignal.dispatch();
        }
        super.set_level(null);
        this.lastRoomId = -1;
    }

    public function addSideKick(sKick: en.Mob): Void {
        this.sideKicks.push(sKick);
    }

    public function clearSideKicks(): Void {
        for (sk in this.sideKicks) {
            if (!sk.destroyed) {
                sk.destroy();
            }
        }
        this.sideKicks = ([] : Array<Entity>);
    }

    public function clearPets(): Void {
        for (pet in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
            pet.depop();
        }
        for (pet in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
            pet.depop();
        }
    }

    public function onEquipedItemsChange(updateHUD: Bool = false, duringHeroInit: Bool = false, duringItemTransform: Bool = false): Void {
        this.computeTiers();
        if (updateHUD) {
            this.hudSetSurvival(this.survivalTier, true);
            this.hudSetBrutality(this.brutalityTier, true);
            this.hudSetTactic(this.tacticTier, true);
            this.hudInitItems();
            this.updateLifeBar();
        }
        this.activeSkillsManager.onEquippedItemsUpdated(duringHeroInit, duringItemTransform);
        this.weaponsManager.onEquippedItemsUpdated(duringHeroInit);
        this.mainSkillsManager.onEquippedItemsUpdated(duringHeroInit);
        this.customStatuses.remove("affectDouble");
        this.refreshIcons();
        if (this.inventory.hasEquipedAffix("DoubleDamage") || this.inventory.hasEquipedAffix("Leech")) {
            this.customStatuses.remove("affectDouble");
            this.refreshIcons();
            this.customStatuses.push("affectDouble");
            this.refreshIcons();
        }
        this.customStatuses.remove("affectQuad");
        this.refreshIcons();
        if (this.inventory.hasEquipedAffix("QuadDamage")) {
            this.customStatuses.remove("affectQuad");
            this.refreshIcons();
            this.customStatuses.push("affectQuad");
            this.refreshIcons();
        }
        var dataHeroInfection: Float = this._level.game.data.heroInfection;
        if (this.getInfectionMax() < dataHeroInfection) {
            this.setInfection(this.getInfectionMax(), null);
        }
        this.updatePokemonableIcons();
    }

    public function updatePokemonableIcons(): Void {
        var reset: tool.Team.TeamMobIterator;
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        if (reset == null) {
            return;
        }
        var mob: en.Mob;
        if (this.inventory.countItemKind("Pokebomb") > 0) {
            var reset2: tool.Team.TeamMobIterator;
            if (this._team == null) {
                reset2 = null;
            } else {
                var team2: tool.Team;
                team2 = this._team;
                reset2 = team2.opponentMobsIterator.reset(team2);
            }
            while (reset2.team.opposingTeams != null) {
                if (reset2.teamIdx >= reset2.team.opposingTeams.length) {
                    break;
                }
                if (reset2.team.opposingTeams[reset2.teamIdx] != null) {
                    if (reset2.memberIdx >= reset2.team.opposingTeams[reset2.teamIdx].asMobs.length) {
                        break;
                    }
                    mob = reset2.next();
                    var user: User = (this._level == null ? null : this._level.game.user);
                    if (mob._infos == null) {
                        mob._infos = Data.mob.byId.get(mob.type);
                    }
                    if (user.getPokebombBlueprintFor(mob._infos.id, cast this.blueprints) != null) {
                        mob.customStatuses.remove("pokeBombOk");
                        mob.refreshIcons();
                        mob.customStatuses.push("pokeBombOk");
                        mob.refreshIcons();
                    } else {
                        mob.customStatuses.remove("pokeBombOk");
                        mob.refreshIcons();
                    }
                } else {
                    break;
                }
            }
        } else {
            var reset3: tool.Team.TeamMobIterator;
            if (this._team == null) {
                reset3 = null;
            } else {
                var team3: tool.Team;
                team3 = this._team;
                reset3 = team3.opponentMobsIterator.reset(team3);
            }
            while (reset3.team.opposingTeams != null) {
                if (reset3.teamIdx >= reset3.team.opposingTeams.length) {
                    break;
                }
                if (reset3.team.opposingTeams[reset3.teamIdx] != null) {
                    if (reset3.memberIdx >= reset3.team.opposingTeams[reset3.teamIdx].asMobs.length) {
                        break;
                    }
                    mob = reset3.next();
                    mob.customStatuses.remove("pokeBombOk");
                    mob.refreshIcons();
                } else {
                    break;
                }
            }
        }
    }

    public function dropAndUpdateItem(i: tool.InventItem): tool.InventItem {
        var ret: tool.InventItem;
        var exPosId: Int = i.posID;
        this.inventory.remove(i);
        this.computeTiers();
        var hasAffix: Bool;
        if (i.hasAffix("BrutalityUp")) {
            hasAffix = true;
        } else {
            if (i.hasAffix("SurvivalUp")) {
                hasAffix = true;
            } else {
                if (i.hasAffix("TacticUp")) {
                    hasAffix = true;
                } else {
                    hasAffix = i.hasAffix("ColorlessUp");
                }
            }
        }
        if (hasAffix) {
            this.hudSetSurvival(this.survivalTier);
            this.hudSetBrutality(this.brutalityTier);
            this.hudSetTactic(this.tacticTier);
        }
        this.hudInitItems();
        this.onEquipedItemsChange();
        this.weaponsManager.onDropAndUpdateItem(i);
        var itemData: Rows.ItemRow2 = (cast i.getItemData());
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6 || !i.hasTag("DualWeaponBase") && !i.hasTag("DualWeaponOffhand")) {
            if (!i.hasTag("PetBuff") && !i.hasTag("AutoTransformInto")) {
                return i;
            }
            return i.clone(true, i.getItemData().commonProps.item);
        }
        var other: tool.InventItem = i.get_pairedItem();
        if (!i.hasTag("DualWeaponBase") && other != null) {
            ret = other;
        } else {
            ret = i;
        }
        if (other != null && other.posID >= 0) {
            this.dropAndUpdateItem(other);
        }
        return ret;
    }

    public function hasBlueprint(k: String): Bool {
        for (ek in this.blueprints) {
            if (ek == k) {
                return true;
            }
        }
        return false;
    }

    public function pickBlueprint(k: String): Bool {
        var user: User = (this._level == null ? null : this._level.game.user);
        if (user.itemMeta.hasRevealedItemOrInCollector(k) || this.hasBlueprint(k)) {
            return false;
        }
        var i: tool.InventItem = tool.InventItem.fromItem(k, null);
        if (i.hasTag("InstantBlueprint")) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            user2.itemMeta.revealItem(k, true);
        } else {
            if (i.hasTag("UnlockOnPick")) {
                var user3: User = (this._level == null ? null : this._level.game.user);
                user3.itemMeta.unlockItem(k);
            } else {
                this.blueprints.push(k);
            }
        }
        return true;
    }

    public function revealBlueprints(): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var user: User;
        var userStats4: UserStats;
        var user3: User;
        var userStats3: UserStats;
        var user4: User;
        var userStats2: UserStats;
        for (k in this.blueprints) {
            var user2: User;
            if (this._level == null) {
                user2 = null;
            } else {
                user2 = this._level.game.user;
            }
            var revealItem: Bool;
            revealItem = user2.itemMeta.revealItem(k, true);
            if (revealItem) {
                var ii: tool.InventItem;
                ii = tool.InventItem.fromItem(k, null);
                itemData = (cast ii.getItemData());
                if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                    itemData2 = (cast ii.getItemData());
                    if (itemData2.group != 0 && itemData2.group != 1 && itemData2.group != 2 && itemData2.group != 3) {
                        if (ii.getItemData().group == 12) {
                            if (this._level == null) {
                                user = null;
                            } else {
                                user = this._level.game.user;
                            }
                            userStats4 = user.userStats;
                            userStats4.perksBlueprintBring++;
                        }
                    } else {
                        if (this._level == null) {
                            user3 = null;
                        } else {
                            user3 = this._level.game.user;
                        }
                        userStats3 = user3.userStats;
                        userStats3.activeBlueprintBring++;
                    }
                } else {
                    if (this._level == null) {
                        user4 = null;
                    } else {
                        user4 = this._level.game.user;
                    }
                    userStats2 = user4.userStats;
                    userStats2.weaponBlueprintBring++;
                }
            }
        }
    }

    public function removeRevealedBlueprints(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        if (user != null) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            if (user2.itemMeta != null) {
                var bps: Array<String>;
                bps = cast this.blueprints.copy();
                for (k in bps) {
                    var user3: User = (this._level == null ? null : this._level.game.user);
                    if (user3.itemMeta.hasRevealedItem(k)) {
                        this.blueprints.remove(k);
                    }
                }
                return;
            }
        }
        var blueprints: Array<String> = cast this.blueprints;
        blueprints.splice(0, blueprints.length);
    }

    public function getItemIconPos(e: Entity): tool.FPoint {
        if (Std.is(e, en.inter.ItemDrop)) {
            var e: en.inter.ItemDrop = (cast e : en.inter.ItemDrop);
            return new tool.FPoint(e.icon.x, e.icon.y);
        }
        if (Std.is(e, en.inter.ShopBooth)) {
            var e: en.inter.ShopBooth = (cast e : en.inter.ShopBooth);
            return new tool.FPoint(e.icon.x, e.icon.y);
        }
        if (Std.is(e, en.inter.UpgradeShrine)) {
            var e: en.inter.UpgradeShrine = (cast e : en.inter.UpgradeShrine);
            return new tool.FPoint(e.icon.x, e.icon.y);
        }
        if (Std.is(e, en.inter.ItemAltar)) {
            var e: en.inter.ItemAltar = (cast e : en.inter.ItemAltar);
            return new tool.FPoint(e.icon.x, e.icon.y + e.icon.tile.height * 0.5);
        }
        if (Std.is(e, en.inter.LegendaryAltar)) {
            var e2: en.inter.LegendaryAltar;
            e2 = (cast e : en.inter.LegendaryAltar);
            return new tool.FPoint(e2.icon.x, e2.icon.y + e2.icon.tile.height * 0.5);
        }
        return new tool.FPoint((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5);
    }

    public function removeTemporaryItems(): Void {
    }

    public function reapplyTemporaryItems(): Void {
    }

    public function pickItem(from: Entity, i: tool.InventItem, onComplete: ((Bool) -> Void)): Void {
        var enumParam: String;
        var enumParam2: String;
        var onComplete2: ((Bool) -> Void);
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var old: tool.InventItem;
        var itemData5: Rows.ItemRow2;
        var itemData7: Rows.ItemRow2;
        var itemData8: Rows.ItemRow2;
        this.activeSkillsManager.saveItemCooldowns();
        this.removeTemporaryItems();
        var iKind: tool.InventItemKind = i.kind;
        var pt: tool.FPoint;
        switch (iKind) {
            case BagItem(var10):
                switch (var10) {
                    case "QuarterUp":
                        if ((this.inventory.countItemKind("QuarterUp") : Int) % 4 == 3) {
                            pt = this.getItemIconPos(from);
                            new TierItemFound(this, from, i, pt.x, pt.y, onComplete);
                            return;
                        }
                    case "STSAltarKey", "STSEliteKey", "STSMerchantKey":
                        if (this.inventory.countItemKind("STSMerchantKey") > 0 && this.inventory.countItemKind("STSEliteKey") > 0 && this.inventory.countItemKind("STSAltarKey") > 0) {
                            var user: User = (this._level == null ? null : this._level.game.user);
                            if (!user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.hasBlueprint("SlayTheSpire")) {
                                var user2: User = (this._level == null ? null : this._level.game.user);
                                user2.itemMeta.unlockItem("SlayTheSpire");
                                var gameLog: LogManager = this._level.game.log;
                                gameLog.blueprint("SlayTheSpire", "Enigma", true, false);
                                this._level.viewport.shakeS(0.4, 0.4, 0.4);
                                this._level.fx.dust((this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 16777215);
                                var value: Null<Float> = 0.3;
                                var value2: Null<Float> = cast 1;
                                if (value2 == null) {
                                    value2 = 0.1;
                                }
                                if (value == null) {
                                    value = 0.35;
                                }
                                this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                                this.inventory.removeAll("STSMerchantKey");
                                this.inventory.removeAll("STSEliteKey");
                                this.inventory.removeAll("STSAltarKey");
                            }
                        }
                    case "BrutalityUp", "SurvivalUp", "TacticUp":
                        pt = this.getItemIconPos(from);
                        if (this._level.game.isScoring()) {
                            new TierItemFoundScoring(this, from, i, pt.x, pt.y, onComplete);
                        } else {
                            new TierItemFound(this, from, i, pt.x, pt.y, onComplete);
                        }
                        return;
                }
            case Consumable(var215):
                switch (var215) {
                    case "AllUp", "AnyUp", "BSUp", "BTUp", "BossRushUp", "TSUp":
                        pt = this.getItemIconPos(from);
                        if (this._level.game.isScoring()) {
                            new TierItemFoundScoring(this, from, i, pt.x, pt.y, onComplete);
                        } else {
                            new TierItemFound(this, from, i, pt.x, pt.y, onComplete);
                        }
                        return;
                    case "TwitchAnyUp", "TwitchBSUp", "TwitchBTUp", "TwitchTSUp":
                        pt = this.getItemIconPos(from);
                        new TwitchUpItemFound(this, from, i, pt.x, pt.y, onComplete);
                        return;
                }
            case Meta(var287):
                switch (var287) {
                    case "BossRune1", "BossRune2", "BossRune3", "BossRune4", "BossRune5":
                        if (Type.enumEq(i.kind, tool.InventItemKind.Meta("BossRune5")) && tool.HeadCheckHelper.unlockHead("BossCellHead")) {
                            this._level.game.log.head("BossCellHead");
                        }
                        new cine.BossCellFound(this, (cast from : en.loot.BossCell), onComplete);
                        return;
                    default:
                        pt = this.getItemIconPos(from);
                        var flag:Bool;
                        if (this._level.game.data._twitchMode) {
                            var iKind2: tool.InventItemKind = i.kind;
                            switch (iKind2) {
                                case Weapon(enumParam816):
                                    enumParam = enumParam816;
                                case Active(enumParam817):
                                    enumParam = enumParam817;
                                case Talisman(enumParam818):
                                    enumParam = enumParam818;
                                case BagItem(enumParam819):
                                    enumParam = enumParam819;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam820):
                                    enumParam = enumParam820;
                                case PreciousLoot(enumParam821):
                                    enumParam = enumParam821;
                                case Meta(enumParam822):
                                    enumParam = enumParam822;
                                case Perk(enumParam823):
                                    enumParam = enumParam823;
                                case Skin(enumParam824):
                                    enumParam = enumParam824;
                                case Head(enumParam825):
                                    enumParam = enumParam825;
                                case Aspect(enumParam826):
                                    enumParam = enumParam826;
                                case BossRushStatueUnlock(enumParam827):
                                    enumParam = enumParam827;
                            }
                            var enumParam2 = "ScoringKey";
                            flag = enumParam != enumParam2;
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            var rpShort = false;
                            var iKind3: tool.InventItemKind = i.kind;
                            switch (iKind3) {
                                case Weapon(_):
                                    var onlyName: String = i.getOnlyName(rpShort);
                                    var enumParam3: String;
                                    if (i.hasLevels()) {
                                        enumParam2 = " ";
                                        enumParam3 = (enumParam2 : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        enumParam2 = "";
                                        enumParam3 = enumParam2;
                                    }
                                    enumParam2 = (onlyName : LocaleString).add(enumParam3);
                                case Active(_):
                                    var onlyName2: String = i.getOnlyName(rpShort);
                                    var rpSpace2: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace2 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace2 = rpSpace;
                                    }
                                    enumParam2 = (onlyName2 : LocaleString).add(rpSpace2);
                                case Talisman(_):
                                    var onlyName3: String = i.getOnlyName(rpShort);
                                    var rpSpace3: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace3 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace3 = rpSpace;
                                    }
                                    enumParam2 = (onlyName3 : LocaleString).add(rpSpace3);
                                case BagItem(_):
                                    var onlyName4: String = i.getOnlyName(rpShort);
                                    var rpSpace4: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace4 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace4 = rpSpace;
                                    }
                                    enumParam2 = (onlyName4 : LocaleString).add(rpSpace4);
                                case __D_Passive:
                                    enumParam2 = "";
                                case Consumable(_):
                                    var onlyName5: String = i.getOnlyName(rpShort);
                                    var rpSpace5: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace5 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace5 = rpSpace;
                                    }
                                    enumParam2 = (onlyName5 : LocaleString).add(rpSpace5);
                                case PreciousLoot(_):
                                    var onlyName6: String = i.getOnlyName(rpShort);
                                    var rpSpace6: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace6 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace6 = rpSpace;
                                    }
                                    enumParam2 = (onlyName6 : LocaleString).add(rpSpace6);
                                case Meta(_):
                                    var onlyName7: String = i.getOnlyName(rpShort);
                                    var rpSpace7: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace7 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace7 = rpSpace;
                                    }
                                    enumParam2 = (onlyName7 : LocaleString).add(rpSpace7);
                                case Perk(_):
                                    var onlyName8: String = i.getOnlyName(rpShort);
                                    var rpSpace8: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace8 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace8 = rpSpace;
                                    }
                                    enumParam2 = (onlyName8 : LocaleString).add(rpSpace8);
                                case Skin(_):
                                    var onlyName9: String = i.getOnlyName(rpShort);
                                    var rpSpace9: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace9 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace9 = rpSpace;
                                    }
                                    enumParam2 = (onlyName9 : LocaleString).add(rpSpace9);
                                case Head(_):
                                    var onlyName10: String = i.getOnlyName(rpShort);
                                    var rpSpace10: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace10 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace10 = rpSpace;
                                    }
                                    enumParam2 = (onlyName10 : LocaleString).add(rpSpace10);
                                case Aspect(_):
                                    var onlyName11: String = i.getOnlyName(rpShort);
                                    var rpSpace11: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace11 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace11 = rpSpace;
                                    }
                                    enumParam2 = (onlyName11 : LocaleString).add(rpSpace11);
                                case BossRushStatueUnlock(_):
                                    var onlyName12: String = i.getOnlyName(rpShort);
                                    var rpSpace12: String;
                                    if (i.hasLevels()) {
                                        var rpSpace = " ";
                                        rpSpace12 = (rpSpace : LocaleString).add(i.getNameSuffix());
                                    } else {
                                        var rpSpace = "";
                                        rpSpace12 = rpSpace;
                                    }
                                    enumParam2 = (onlyName12 : LocaleString).add(rpSpace12);
                            }
                            new tool.vote.Praise(enumParam2);
                        }
                        var oldOnComplete2 = onComplete;
                        onComplete2 = (v) -> {
                            if (tool.HeadCheckHelper.checkMetaItemsUnlockedHeads(null)) {
                                this._level.game.log.head("BlackHoleBlue");
                            }
                            if (oldOnComplete2 != null) {
                                oldOnComplete2(v);
                            }
                            return;
                        };
                        new MajorItemFound(this, from, i, pt.x, pt.y, onComplete2);
                        return;
                }
            default:
        }
        var finalize: ((Bool) -> Void) = function(ok: Bool) {var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var enumParam4: String;
            var get2: Rows.ItemRow2;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var get3: Rows.ItemRow2;
            var itemData6: Rows.ItemRow2;
            var flag2: Bool;
            this.weaponsManager.onPickItem();
            if (ok) {
                this.applyItemPickEffect(from, i);
                if (i._itemData == null) {
                    dataItem = Data.item;
                    kind2 = i.kind;
                    switch (kind2) {
                        case Weapon(enumParam126):
                            enumParam4 = enumParam126;
                        case Active(enumParam127):
                            enumParam4 = enumParam127;
                        case Talisman(enumParam128):
                            enumParam4 = enumParam128;
                        case BagItem(enumParam129):
                            enumParam4 = enumParam129;
                        case __D_Passive:
                            enumParam4 = null;
                        case Consumable(enumParam130):
                            enumParam4 = enumParam130;
                        case PreciousLoot(enumParam131):
                            enumParam4 = enumParam131;
                        case Meta(enumParam132):
                            enumParam4 = enumParam132;
                        case Perk(enumParam133):
                            enumParam4 = enumParam133;
                        case Skin(enumParam134):
                            enumParam4 = enumParam134;
                        case Head(enumParam135):
                            enumParam4 = enumParam135;
                        case Aspect(enumParam136):
                            enumParam4 = enumParam136;
                        case BossRushStatueUnlock(enumParam137):
                            enumParam4 = enumParam137;
                    }
                    get2 = dataItem.byId.get(enumParam4);
                    i._itemData = (cast get2);
                }
                var itemData9: Rows.ItemRow2 = (cast i._itemData);
                if (itemData9.group != 0 && itemData9.group != 1 && itemData9.group != 2 && itemData9.group != 3) {
                    if (i._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = i.kind;
                        switch (kind3) {
                            case Weapon(enumParam138):
                                enumParam4 = enumParam138;
                            case Active(enumParam139):
                                enumParam4 = enumParam139;
                            case Talisman(enumParam140):
                                enumParam4 = enumParam140;
                            case BagItem(enumParam141):
                                enumParam4 = enumParam141;
                            case __D_Passive:
                                enumParam4 = null;
                            case Consumable(enumParam142):
                                enumParam4 = enumParam142;
                            case PreciousLoot(enumParam143):
                                enumParam4 = enumParam143;
                            case Meta(enumParam144):
                                enumParam4 = enumParam144;
                            case Perk(enumParam145):
                                enumParam4 = enumParam145;
                            case Skin(enumParam146):
                                enumParam4 = enumParam146;
                            case Head(enumParam147):
                                enumParam4 = enumParam147;
                            case Aspect(enumParam148):
                                enumParam4 = enumParam148;
                            case BossRushStatueUnlock(enumParam149):
                                enumParam4 = enumParam149;
                        }
                        get3 = dataItem2.byId.get(enumParam4);
                        i._itemData = (cast get3);
                    }
                    itemData6 = (cast i._itemData);
                    flag2 = itemData6.group == 4 || itemData6.group == 5 || itemData6.group == 6;
                } else {
                    flag2 = true;
                }
                if (flag2 && !i.hasAffix("Legendary") && !i.hasAffix("Equipped") && !i.hasTag("NoQualityUpgrade")) {
                    this.tryToApplyWishesPerk(i);
                }
                if (Std.is(from, en.inter.ItemAltar)) {
                    (cast (from) : en.inter.ItemAltar).disable(true);
                } else {
                    if (Std.is(from, en.inter.LegendaryAltar)) {
                        (cast (from) : en.inter.LegendaryAltar).onPick();
                    } else {
                        if (!Std.is(from, en.inter.UpgradeShrine) && !Std.is(from, en.inter.TimedItem)) {
                            from.destroy();
                        }
                    }
                }
                if (i.canReceiveAffix("Equipped")) {
                    i.addAffix("Equipped");
                }
            }
            if (onComplete != null) {
                onComplete(ok);
            }
            this.activeSkillsManager.restoreItemCooldowns();
            this.reapplyTemporaryItems();
            this.onAfterPickItem(i);
            this._level.game.hud.show(null);
            this.applyHudLockFade();
        };
        if (this.inventory.needPlayerDecision(i)) {
            var iKind4: tool.InventItemKind = i.kind;
            switch (iKind4) {
                case Weapon(var456):
                    enumParam2 = var456;
                    enumParam = var456;
                case Active(var457):
                    enumParam2 = var457;
                    enumParam = var457;
                case Talisman(var458):
                    enumParam2 = var458;
                    enumParam = var458;
                case BagItem(var459):
                    enumParam2 = var459;
                    enumParam = var459;
                case __D_Passive:
                    enumParam = null;
                case Consumable(var461):
                    enumParam2 = var461;
                    enumParam = var461;
                case PreciousLoot(var462):
                    enumParam2 = var462;
                    enumParam = var462;
                case Meta(var463):
                    enumParam2 = var463;
                    enumParam = var463;
                case Perk(var464):
                    enumParam2 = var464;
                    enumParam = var464;
                case Skin(var465):
                    enumParam2 = var465;
                    enumParam = var465;
                case Head(var466):
                    enumParam2 = var466;
                    enumParam = var466;
                case Aspect(var467):
                    enumParam2 = var467;
                    enumParam = var467;
                case BossRushStatueUnlock(var468):
                    enumParam2 = var468;
                    enumParam = var468;
            }
            var itemInInventory: tool.InventItem = this.inventory.findItemKindOrTransformed(enumParam, true);
            if (i._itemData == null) {
                dataItem = Data.item;
                var iKind5: tool.InventItemKind = i.kind;
                switch (iKind5) {
                    case Weapon(enumParam828):
                        enumParam2 = enumParam828;
                    case Active(enumParam829):
                        enumParam2 = enumParam829;
                    case Talisman(enumParam830):
                        enumParam2 = enumParam830;
                    case BagItem(enumParam831):
                        enumParam2 = enumParam831;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam832):
                        enumParam2 = enumParam832;
                    case PreciousLoot(enumParam833):
                        enumParam2 = enumParam833;
                    case Meta(enumParam834):
                        enumParam2 = enumParam834;
                    case Perk(enumParam835):
                        enumParam2 = enumParam835;
                    case Skin(enumParam836):
                        enumParam2 = enumParam836;
                    case Head(enumParam837):
                        enumParam2 = enumParam837;
                    case Aspect(enumParam838):
                        enumParam2 = enumParam838;
                    case BossRushStatueUnlock(enumParam839):
                        enumParam2 = enumParam839;
                }
                i._itemData = dataItem.byId.get(enumParam2);
            }
            var group2: Int = i._itemData.group;
            if (group2 == 7) {
                tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(from)}}, i:{${Std.string(i)}}, old:{${Std.string(this.inventory.getTalisman())}}', cast { fileName: "src/en/Hero.hx", lineNumber: 1621, className: "en.Hero", methodName: "pickItem" });
                new ReplaceSingleItem(from, i, this.inventory.getTalisman(), finalize);
            } else {
                if (i._itemData == null) {
                    dataItem2 = Data.item;
                    var iKind6: tool.InventItemKind = i.kind;
                    switch (iKind6) {
                        case Weapon(enumParam840):
                            enumParam2 = enumParam840;
                        case Active(enumParam841):
                            enumParam2 = enumParam841;
                        case Talisman(enumParam842):
                            enumParam2 = enumParam842;
                        case BagItem(enumParam843):
                            enumParam2 = enumParam843;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam844):
                            enumParam2 = enumParam844;
                        case PreciousLoot(enumParam845):
                            enumParam2 = enumParam845;
                        case Meta(enumParam846):
                            enumParam2 = enumParam846;
                        case Perk(enumParam847):
                            enumParam2 = enumParam847;
                        case Skin(enumParam848):
                            enumParam2 = enumParam848;
                        case Head(enumParam849):
                            enumParam2 = enumParam849;
                        case Aspect(enumParam850):
                            enumParam2 = enumParam850;
                        case BossRushStatueUnlock(enumParam851):
                            enumParam2 = enumParam851;
                    }
                    i._itemData = dataItem2.byId.get(enumParam2);
                }
                itemData = (cast i._itemData);
                if ((itemData.group != 4 && itemData.group != 5 && itemData.group != 6 || !i.hasTag("DualWeaponBase") && !i.hasTag("DualWeaponOffhand")) && i.get_pairedItem() == null && !i.authorizeDoublons() && itemInInventory != null) {
                    tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(from)}}, i:{${Std.string(i)}}, old:{${Std.string(itemInInventory)}}', cast { fileName: "src/en/Hero.hx", lineNumber: 1624, className: "en.Hero", methodName: "pickItem" });
                    new ReplaceSingleItem(from, i, itemInInventory, finalize);
                } else {
                    if (i._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind7: tool.InventItemKind = i.kind;
                        switch (iKind7) {
                            case Weapon(enumParam852):
                                enumParam2 = enumParam852;
                            case Active(enumParam853):
                                enumParam2 = enumParam853;
                            case Talisman(enumParam854):
                                enumParam2 = enumParam854;
                            case BagItem(enumParam855):
                                enumParam2 = enumParam855;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam856):
                                enumParam2 = enumParam856;
                            case PreciousLoot(enumParam857):
                                enumParam2 = enumParam857;
                            case Meta(enumParam858):
                                enumParam2 = enumParam858;
                            case Perk(enumParam859):
                                enumParam2 = enumParam859;
                            case Skin(enumParam860):
                                enumParam2 = enumParam860;
                            case Head(enumParam861):
                                enumParam2 = enumParam861;
                            case Aspect(enumParam862):
                                enumParam2 = enumParam862;
                            case BossRushStatueUnlock(enumParam863):
                                enumParam2 = enumParam863;
                        }
                        i._itemData = dataItem3.byId.get(enumParam2);
                    }
                    itemData2 = (cast i._itemData);
                    if ((itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && this.inventory.nbWeapons == 1) {
                        itemInInventory = this.inventory.getEquippedWeaponOn(0);
                        tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(from)}}, i:{${Std.string(i)}}, old:{${Std.string(itemInInventory)}}', cast { fileName: "src/en/Hero.hx", lineNumber: 1628, className: "en.Hero", methodName: "pickItem" });
                        new ReplaceSingleItem(from, i, itemInInventory, finalize);
                    } else {
                        if (i._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind8: tool.InventItemKind = i.kind;
                            switch (iKind8) {
                                case Weapon(enumParam864):
                                    enumParam2 = enumParam864;
                                case Active(enumParam865):
                                    enumParam2 = enumParam865;
                                case Talisman(enumParam866):
                                    enumParam2 = enumParam866;
                                case BagItem(enumParam867):
                                    enumParam2 = enumParam867;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam868):
                                    enumParam2 = enumParam868;
                                case PreciousLoot(enumParam869):
                                    enumParam2 = enumParam869;
                                case Meta(enumParam870):
                                    enumParam2 = enumParam870;
                                case Perk(enumParam871):
                                    enumParam2 = enumParam871;
                                case Skin(enumParam872):
                                    enumParam2 = enumParam872;
                                case Head(enumParam873):
                                    enumParam2 = enumParam873;
                                case Aspect(enumParam874):
                                    enumParam2 = enumParam874;
                                case BossRushStatueUnlock(enumParam875):
                                    enumParam2 = enumParam875;
                            }
                            i._itemData = dataItem4.byId.get(enumParam2);
                        }
                        itemData3 = (cast i._itemData);
                        if ((itemData3.group == 0 || itemData3.group == 1 || itemData3.group == 2 || itemData3.group == 3) && this.inventory.nbActives == 1) {
                            itemInInventory = this.inventory.getActiveOn(0);
                            tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(from)}}, i:{${Std.string(i)}}, old:{${Std.string(itemInInventory)}}', cast { fileName: "src/en/Hero.hx", lineNumber: 1632, className: "en.Hero", methodName: "pickItem" });
                            new ReplaceSingleItem(from, i, itemInInventory, finalize);
                        } else {
                            if (i._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind9: tool.InventItemKind = i.kind;
                                switch (iKind9) {
                                    case Weapon(enumParam876):
                                        enumParam2 = enumParam876;
                                    case Active(enumParam877):
                                        enumParam2 = enumParam877;
                                    case Talisman(enumParam878):
                                        enumParam2 = enumParam878;
                                    case BagItem(enumParam879):
                                        enumParam2 = enumParam879;
                                    case __D_Passive:
                                        enumParam2 = null;
                                    case Consumable(enumParam880):
                                        enumParam2 = enumParam880;
                                    case PreciousLoot(enumParam881):
                                        enumParam2 = enumParam881;
                                    case Meta(enumParam882):
                                        enumParam2 = enumParam882;
                                    case Perk(enumParam883):
                                        enumParam2 = enumParam883;
                                    case Skin(enumParam884):
                                        enumParam2 = enumParam884;
                                    case Head(enumParam885):
                                        enumParam2 = enumParam885;
                                    case Aspect(enumParam886):
                                        enumParam2 = enumParam886;
                                    case BossRushStatueUnlock(enumParam887):
                                        enumParam2 = enumParam887;
                                }
                                i._itemData = dataItem5.byId.get(enumParam2);
                            }
                            itemData4 = (cast i._itemData);
                            if ((itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6) && (i.hasTag("DualWeaponBase") || i.hasTag("DualWeaponOffhand")) || i.get_pairedItem() != null) {
                                if (i.get_pairedItem() == null) {
                                    var iKind10: tool.InventItemKind = i.kind;
                                    switch (iKind10) {
                                        case Weapon(enumParam888):
                                            enumParam2 = enumParam888;
                                        case Active(enumParam889):
                                            enumParam2 = enumParam889;
                                        case Talisman(enumParam890):
                                            enumParam2 = enumParam890;
                                        case BagItem(enumParam891):
                                            enumParam2 = enumParam891;
                                        case __D_Passive:
                                            enumParam2 = null;
                                        case Consumable(enumParam892):
                                            enumParam2 = enumParam892;
                                        case PreciousLoot(enumParam893):
                                            enumParam2 = enumParam893;
                                        case Meta(enumParam894):
                                            enumParam2 = enumParam894;
                                        case Perk(enumParam895):
                                            enumParam2 = enumParam895;
                                        case Skin(enumParam896):
                                            enumParam2 = enumParam896;
                                        case Head(enumParam897):
                                            enumParam2 = enumParam897;
                                        case Aspect(enumParam898):
                                            enumParam2 = enumParam898;
                                        case BossRushStatueUnlock(enumParam899):
                                            enumParam2 = enumParam899;
                                    }
                                    var str: String = "Dual Weapon picked up without paired item: " + enumParam2;
                                    tool.log.LogUtils.logWarning(str, cast { fileName: "src/en/Hero.hx", lineNumber: 1637, className: "en.Hero", methodName: "pickItem" });
                                    var enumParam5:String;
                                    if (i._itemData == null) {
                                        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var iKind11: tool.InventItemKind = i.kind;
                                        switch (iKind11) {
                                            case Weapon(enumParam900):
                                                enumParam5 = enumParam900;
                                            case Active(enumParam901):
                                                enumParam5 = enumParam901;
                                            case Talisman(enumParam902):
                                                enumParam5 = enumParam902;
                                            case BagItem(enumParam903):
                                                enumParam5 = enumParam903;
                                            case __D_Passive:
                                                enumParam5 = null;
                                            case Consumable(enumParam904):
                                                enumParam5 = enumParam904;
                                            case PreciousLoot(enumParam905):
                                                enumParam5 = enumParam905;
                                            case Meta(enumParam906):
                                                enumParam5 = enumParam906;
                                            case Perk(enumParam907):
                                                enumParam5 = enumParam907;
                                            case Skin(enumParam908):
                                                enumParam5 = enumParam908;
                                            case Head(enumParam909):
                                                enumParam5 = enumParam909;
                                            case Aspect(enumParam910):
                                                enumParam5 = enumParam910;
                                            case BossRushStatueUnlock(enumParam911):
                                                enumParam5 = enumParam911;
                                        }
                                        i._itemData = dataItem6.byId.get(enumParam5);
                                    }
                                    var other: tool.InventItem = i.clone(false, i._itemData.commonProps.item);
                                    i.setPairedItem(other);
                                    other.setPairedItem(i);
                                }
                                tool.log.LogUtils.logInformation('Call ReplaceItemWithDual, from:{${Std.string(from)}}, i:{${Std.string(i)}}', cast { fileName: "src/en/Hero.hx", lineNumber: 1642, className: "en.Hero", methodName: "pickItem" });
                                new ReplaceItemWithDual(from, i, i.get_pairedItem(), finalize);
                            } else {
                                tool.log.LogUtils.logInformation('Call ReplaceItem, from:{${Std.string(from)}}, i:{${Std.string(i)}}', cast { fileName: "src/en/Hero.hx", lineNumber: 1649, className: "en.Hero", methodName: "pickItem" });
                                new ReplaceItem(from, i, finalize);
                            }
                        }
                    }
                }
            }
        } else {
            if (this._level.game.isScoring()) {
                var roomAt: Room;
                if (this._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    roomAt = levelMap.getRoomAt(this.cx, this.cy);
                }
                enumParam = "Entrance";
                if (roomAt.rType == enumParam) {
                    i.posID = 0;
                    var old = this.inventory.getEquippedWeaponOn(0);
                    var flag:Bool;
                    if (old != null) {
                        if (i._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind12: tool.InventItemKind = i.kind;
                            switch (iKind12) {
                                case Weapon(enumParam912):
                                    enumParam = enumParam912;
                                case Active(enumParam913):
                                    enumParam = enumParam913;
                                case Talisman(enumParam914):
                                    enumParam = enumParam914;
                                case BagItem(enumParam915):
                                    enumParam = enumParam915;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam916):
                                    enumParam = enumParam916;
                                case PreciousLoot(enumParam917):
                                    enumParam = enumParam917;
                                case Meta(enumParam918):
                                    enumParam = enumParam918;
                                case Perk(enumParam919):
                                    enumParam = enumParam919;
                                case Skin(enumParam920):
                                    enumParam = enumParam920;
                                case Head(enumParam921):
                                    enumParam = enumParam921;
                                case Aspect(enumParam922):
                                    enumParam = enumParam922;
                                case BossRushStatueUnlock(enumParam923):
                                    enumParam = enumParam923;
                            }
                            i._itemData = dataItem7.byId.get(enumParam);
                        }
                        itemData5 = (cast i._itemData);
                        flag = itemData5.group == 4 || itemData5.group == 5 || itemData5.group == 6;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        old = this.dropAndUpdateItem(old);
                        (new en.inter.ItemDrop(this._level, this.cx, this.cy, old, false, false)).init();
                    }
                }
            }
            if (i._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var iKind13: tool.InventItemKind = i.kind;
                switch (iKind13) {
                    case Weapon(enumParam924):
                        enumParam = enumParam924;
                    case Active(enumParam925):
                        enumParam = enumParam925;
                    case Talisman(enumParam926):
                        enumParam = enumParam926;
                    case BagItem(enumParam927):
                        enumParam = enumParam927;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam928):
                        enumParam = enumParam928;
                    case PreciousLoot(enumParam929):
                        enumParam = enumParam929;
                    case Meta(enumParam930):
                        enumParam = enumParam930;
                    case Perk(enumParam931):
                        enumParam = enumParam931;
                    case Skin(enumParam932):
                        enumParam = enumParam932;
                    case Head(enumParam933):
                        enumParam = enumParam933;
                    case Aspect(enumParam934):
                        enumParam = enumParam934;
                    case BossRushStatueUnlock(enumParam935):
                        enumParam = enumParam935;
                }
                i._itemData = dataItem8.byId.get(enumParam);
            }
            var group3: Int = i._itemData.group;
            if (group3 == 7) {
                old = this.inventory.getTalisman();
                if (old != null) {
                    old = this.dropAndUpdateItem(old);
                    (new en.inter.ItemDrop(this._level, this.cx, this.cy, old, false, false)).init();
                }
            } else {
                if (i._itemData == null) {
                    var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind14: tool.InventItemKind = i.kind;
                    switch (iKind14) {
                        case Weapon(enumParam936):
                            enumParam = enumParam936;
                        case Active(enumParam937):
                            enumParam = enumParam937;
                        case Talisman(enumParam938):
                            enumParam = enumParam938;
                        case BagItem(enumParam939):
                            enumParam = enumParam939;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam940):
                            enumParam = enumParam940;
                        case PreciousLoot(enumParam941):
                            enumParam = enumParam941;
                        case Meta(enumParam942):
                            enumParam = enumParam942;
                        case Perk(enumParam943):
                            enumParam = enumParam943;
                        case Skin(enumParam944):
                            enumParam = enumParam944;
                        case Head(enumParam945):
                            enumParam = enumParam945;
                        case Aspect(enumParam946):
                            enumParam = enumParam946;
                        case BossRushStatueUnlock(enumParam947):
                            enumParam = enumParam947;
                    }
                    i._itemData = dataItem9.byId.get(enumParam);
                }
                itemData7 = (cast i._itemData);
                var flag3: Bool;
                if (itemData7.group != 4 && itemData7.group != 5 && itemData7.group != 6 || !i.hasTag("DualWeaponBase") && !i.hasTag("DualWeaponOffhand")) {
                    if (i._itemData == null) {
                        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind15: tool.InventItemKind = i.kind;
                        switch (iKind15) {
                            case Weapon(enumParam948):
                                enumParam = enumParam948;
                            case Active(enumParam949):
                                enumParam = enumParam949;
                            case Talisman(enumParam950):
                                enumParam = enumParam950;
                            case BagItem(enumParam951):
                                enumParam = enumParam951;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam952):
                                enumParam = enumParam952;
                            case PreciousLoot(enumParam953):
                                enumParam = enumParam953;
                            case Meta(enumParam954):
                                enumParam = enumParam954;
                            case Perk(enumParam955):
                                enumParam = enumParam955;
                            case Skin(enumParam956):
                                enumParam = enumParam956;
                            case Head(enumParam957):
                                enumParam = enumParam957;
                            case Aspect(enumParam958):
                                enumParam = enumParam958;
                            case BossRushStatueUnlock(enumParam959):
                                enumParam = enumParam959;
                        }
                        i._itemData = dataItem10.byId.get(enumParam);
                    }
                    itemData8 = (cast i._itemData);
                    flag3 = (itemData8.group == 4 || itemData8.group == 5 || itemData8.group == 6) && this.inventory.hasDualWeapon();
                } else {
                    flag3 = true;
                }
                if (flag3) {
                    old = this.inventory.getEquippedWeaponOn(0);
                    if (old != null) {
                        old = this.dropAndUpdateItem(old);
                        (new en.inter.ItemDrop(this._level, this.cx, this.cy, old, false, false)).init();
                    }
                    old = this.inventory.getEquippedWeaponOn(1);
                    if (old != null) {
                        old = this.dropAndUpdateItem(old);
                        (new en.inter.ItemDrop(this._level, this.cx, this.cy, old, false, false)).init();
                    }
                }
            }
            finalize(true);
        }
    }

    public function onAfterPickItem(i: tool.InventItem): Void {
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case BagItem(var6):
                switch (var6) {
                    case "STSAltarKey", "STSEliteKey", "STSMerchantKey":
                        if (this.inventory.countItemKind("STSMerchantKey") > 0 && this.inventory.countItemKind("STSEliteKey") > 0 && this.inventory.countItemKind("STSAltarKey") > 0) {
                            var user: User = (this._level == null ? null : this._level.game.user);
                            var hasRevealedItem: Bool;
                            hasRevealedItem = user.itemMeta.hasRevealedItem("SlayTheSpire");
                            if (!hasRevealedItem && !this.hasBlueprint("SlayTheSpire")) {
                                var user2: User = (this._level == null ? null : this._level.game.user);
                                user2.itemMeta.unlockItem("SlayTheSpire");
                                this._level.game.log.blueprint("SlayTheSpire", "Enigma", true, false);
                                this._level.viewport.shakeS(0.4, 0.4, 0.4);
                                this._level.fx.dust((this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 16777215);
                                var value: Null<Float>;
                                value = 0.3;
                                var value2: Null<Float>;
                                value2 = cast 1;
                                if (value2 == null) {
                                    value2 = 0.1;
                                }
                                if (value == null) {
                                    value = 0.35;
                                }
                                this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                                this.inventory.removeAll("STSMerchantKey");
                                this.inventory.removeAll("STSEliteKey");
                                this.inventory.removeAll("STSAltarKey");
                            }
                        }
                }
            default:
        }
    }

    public function onItemRecycling(i: tool.InventItem): Void {
        if (this.inventory.hasItem("P_Food") && (i.isSmallHealing() || i.isLargeHealing())) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_Food");
            this.setAffectS(118, cast(inf.props.duration, Float), cast 1, null);
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEvent((cast loader.loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public function applyItemPickEffect(from: Entity, i: tool.InventItem): Void {
        var item2: h2d.Tile;
        var item: tool.InventItem;
        var mob: en.Mob;
        var inf2: Rows.ItemRow2;
        var n: Int;
        var inf3: Rows.AffixRow;
        var i2: tool.InventItem;
        var v: Int;
        var enumParam: String;
        var inlineL113: String;
        var unlockItem: Bool;
        if (i.hasAffix("BlueprintOnPick")) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(var140):
                    inlineL113 = var140;
                case Active(var141):
                    inlineL113 = var141;
                case Talisman(var142):
                    inlineL113 = var142;
                case BagItem(var143):
                    inlineL113 = var143;
                case __D_Passive:
                    inlineL113 = null;
                case Consumable(var145):
                    inlineL113 = var145;
                case PreciousLoot(var146):
                    inlineL113 = var146;
                case Meta(var147):
                    inlineL113 = var147;
                case Perk(var148):
                    inlineL113 = var148;
                case Skin(var149):
                    inlineL113 = var149;
                case Head(var150):
                    inlineL113 = var150;
                case Aspect(var151):
                    inlineL113 = var151;
                case BossRushStatueUnlock(var152):
                    inlineL113 = var152;
            }
            unlockItem = user.itemMeta.unlockItem(inlineL113);
        } else {
            unlockItem = false;
        }
        var enumParam2: String;
        var str: String;
        if (unlockItem) {
            var iKind9: tool.InventItemKind = i.kind;
            switch (iKind9) {
                case Weapon(enumParam1341):
                    inlineL113 = enumParam1341;
                case Active(enumParam1342):
                    inlineL113 = enumParam1342;
                case Talisman(enumParam1343):
                    inlineL113 = enumParam1343;
                case BagItem(enumParam1344):
                    inlineL113 = enumParam1344;
                case __D_Passive:
                    inlineL113 = null;
                case Consumable(enumParam1345):
                    inlineL113 = enumParam1345;
                case PreciousLoot(enumParam1346):
                    inlineL113 = enumParam1346;
                case Meta(enumParam1347):
                    inlineL113 = enumParam1347;
                case Perk(enumParam1348):
                    inlineL113 = enumParam1348;
                case Skin(enumParam1349):
                    inlineL113 = enumParam1349;
                case Head(enumParam1350):
                    inlineL113 = enumParam1350;
                case Aspect(enumParam1351):
                    inlineL113 = enumParam1351;
                case BossRushStatueUnlock(enumParam1352):
                    inlineL113 = enumParam1352;
            }
            var r: String = Cdb.getBlueprintRarity(inlineL113);
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam1353):
                    enumParam2 = enumParam1353;
                case Active(enumParam1354):
                    enumParam2 = enumParam1354;
                case Talisman(enumParam1355):
                    enumParam2 = enumParam1355;
                case BagItem(enumParam1356):
                    enumParam2 = enumParam1356;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam1357):
                    enumParam2 = enumParam1357;
                case PreciousLoot(enumParam1358):
                    enumParam2 = enumParam1358;
                case Meta(enumParam1359):
                    enumParam2 = enumParam1359;
                case Perk(enumParam1360):
                    enumParam2 = enumParam1360;
                case Skin(enumParam1361):
                    enumParam2 = enumParam1361;
                case Head(enumParam1362):
                    enumParam2 = enumParam1362;
                case Aspect(enumParam1363):
                    enumParam2 = enumParam1363;
                case BossRushStatueUnlock(enumParam1364):
                    enumParam2 = enumParam1364;
            }
            var gameLog: LogManager = this._level.game.log;
            gameLog.blueprint((enumParam = enumParam2), (str = r), true, false);
        }
        var iKind10: tool.InventItemKind = i.kind;
        switch (iKind10) {
            case Weapon(_):
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind11: tool.InventItemKind = i.kind;
                    switch (iKind11) {
                        case Weapon(enumParam1365):
                            enumParam = enumParam1365;
                        case Active(enumParam1366):
                            enumParam = enumParam1366;
                        case Talisman(enumParam1367):
                            enumParam = enumParam1367;
                        case BagItem(enumParam1368):
                            enumParam = enumParam1368;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1369):
                            enumParam = enumParam1369;
                        case PreciousLoot(enumParam1370):
                            enumParam = enumParam1370;
                        case Meta(enumParam1371):
                            enumParam = enumParam1371;
                        case Perk(enumParam1372):
                            enumParam = enumParam1372;
                        case Skin(enumParam1373):
                            enumParam = enumParam1373;
                        case Head(enumParam1374):
                            enumParam = enumParam1374;
                        case Aspect(enumParam1375):
                            enumParam = enumParam1375;
                        case BossRushStatueUnlock(enumParam1376):
                            enumParam = enumParam1376;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2 = (cast i._itemData);
                if ((itemData.group == 4 || itemData.group == 5 || itemData.group == 6 ) && i.posID == 2) {
                    this.inventory.putInBackpack(i);
                } else {
                    this.inventory.add(i);
                }
                this.onEquipedItemsChange();
                this.hudOnItemPick(i, from.get_globalSprX(), from.get_globalSprY());
                if (i._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind12: tool.InventItemKind = i.kind;
                    switch (iKind12) {
                        case Weapon(enumParam1377):
                            enumParam = enumParam1377;
                        case Active(enumParam1378):
                            enumParam = enumParam1378;
                        case Talisman(enumParam1379):
                            enumParam = enumParam1379;
                        case BagItem(enumParam1380):
                            enumParam = enumParam1380;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1381):
                            enumParam = enumParam1381;
                        case PreciousLoot(enumParam1382):
                            enumParam = enumParam1382;
                        case Meta(enumParam1383):
                            enumParam = enumParam1383;
                        case Perk(enumParam1384):
                            enumParam = enumParam1384;
                        case Skin(enumParam1385):
                            enumParam = enumParam1385;
                        case Head(enumParam1386):
                            enumParam = enumParam1386;
                        case Aspect(enumParam1387):
                            enumParam = enumParam1387;
                        case BossRushStatueUnlock(enumParam1388):
                            enumParam = enumParam1388;
                    }
                    i._itemData = dataItem2.byId.get(enumParam);
                }
                var itemData2: Rows.ItemRow2 = (cast i._itemData);
                if ((itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && (i.hasTag("DualWeaponBase") || i.hasTag("DualWeaponOffhand")) && i.get_pairedItem() != null) {
                    this.inventory.add(i.get_pairedItem());
                    this.onEquipedItemsChange();
                    this.hudOnItemPick(i.get_pairedItem(), from.get_globalSprX(), from.get_globalSprY());
                }
                var iKind13: tool.InventItemKind = i.kind;
                switch (iKind13) {
                    case Weapon(_):
                        var audioRecv13 = Audio.ME;
                        var loader13: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv13.playUIEvent((cast loader13.loadCache("sfx/inter/pick_weapon.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    case Active(_):
                        var audioRecv12 = Audio.ME;
                        var loader12: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv12.playUIEvent((cast loader12.loadCache("sfx/inter/pick_active.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    default:
                }
            case Active(_):
                if (i._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind14: tool.InventItemKind = i.kind;
                    switch (iKind14) {
                        case Weapon(enumParam1389):
                            enumParam = enumParam1389;
                        case Active(enumParam1390):
                            enumParam = enumParam1390;
                        case Talisman(enumParam1391):
                            enumParam = enumParam1391;
                        case BagItem(enumParam1392):
                            enumParam = enumParam1392;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1393):
                            enumParam = enumParam1393;
                        case PreciousLoot(enumParam1394):
                            enumParam = enumParam1394;
                        case Meta(enumParam1395):
                            enumParam = enumParam1395;
                        case Perk(enumParam1396):
                            enumParam = enumParam1396;
                        case Skin(enumParam1397):
                            enumParam = enumParam1397;
                        case Head(enumParam1398):
                            enumParam = enumParam1398;
                        case Aspect(enumParam1399):
                            enumParam = enumParam1399;
                        case BossRushStatueUnlock(enumParam1400):
                            enumParam = enumParam1400;
                    }
                    i._itemData = dataItem3.byId.get(enumParam);
                }
                var itemData3: Rows.ItemRow2 = (cast i._itemData);
                if ((itemData3.group == 4 || itemData3.group == 5 || itemData3.group == 6 ) && i.posID == 2) {
                    this.inventory.putInBackpack(i);
                } else {
                    this.inventory.add(i);
                }
                this.onEquipedItemsChange();
                this.hudOnItemPick(i, from.get_globalSprX(), from.get_globalSprY());
                if (i._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind15: tool.InventItemKind = i.kind;
                    switch (iKind15) {
                        case Weapon(enumParam1401):
                            enumParam = enumParam1401;
                        case Active(enumParam1402):
                            enumParam = enumParam1402;
                        case Talisman(enumParam1403):
                            enumParam = enumParam1403;
                        case BagItem(enumParam1404):
                            enumParam = enumParam1404;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1405):
                            enumParam = enumParam1405;
                        case PreciousLoot(enumParam1406):
                            enumParam = enumParam1406;
                        case Meta(enumParam1407):
                            enumParam = enumParam1407;
                        case Perk(enumParam1408):
                            enumParam = enumParam1408;
                        case Skin(enumParam1409):
                            enumParam = enumParam1409;
                        case Head(enumParam1410):
                            enumParam = enumParam1410;
                        case Aspect(enumParam1411):
                            enumParam = enumParam1411;
                        case BossRushStatueUnlock(enumParam1412):
                            enumParam = enumParam1412;
                    }
                    i._itemData = dataItem4.byId.get(enumParam);
                }
                var itemData4: Rows.ItemRow2 = (cast i._itemData);
                if ((itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6) && (i.hasTag("DualWeaponBase") || i.hasTag("DualWeaponOffhand")) && i.get_pairedItem() != null) {
                    this.inventory.add(i.get_pairedItem());
                    this.onEquipedItemsChange();
                    this.hudOnItemPick(i.get_pairedItem(), from.get_globalSprX(), from.get_globalSprY());
                }
                var iKind16: tool.InventItemKind = i.kind;
                switch (iKind16) {
                    case Weapon(_):
                        var audioRecv11 = Audio.ME;
                        var loader11: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv11.playUIEvent((cast loader11.loadCache("sfx/inter/pick_weapon.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    case Active(_):
                        var audioRecv10 = Audio.ME;
                        var loader10: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv10.playUIEvent((cast loader10.loadCache("sfx/inter/pick_active.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    default:
                }
            case Talisman(_):
                this.inventory.add(i);
                this.onEquipedItemsChange();
                this.hudOnItemPick(i, from.get_globalSprX(), from.get_globalSprY());
                var audioRecv9 = Audio.ME;
                var loader9: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv9.playUIEvent((cast loader9.loadCache("sfx/inter/pick_talisman.wav", hxd.res.Sound) : hxd.res.Sound), null);
            case BagItem(_):
                this.inventory.add(i);
                var iKind17: tool.InventItemKind = i.kind;
                switch (iKind17) {
                    case Weapon(enumParam1413):
                        inlineL113 = enumParam1413;
                        enumParam2 = enumParam1413;
                        enumParam = enumParam1413;
                    case Active(enumParam1414):
                        inlineL113 = enumParam1414;
                        enumParam2 = enumParam1414;
                        enumParam = enumParam1414;
                    case Talisman(enumParam1415):
                        inlineL113 = enumParam1415;
                        enumParam2 = enumParam1415;
                        enumParam = enumParam1415;
                    case BagItem(enumParam1416):
                        inlineL113 = enumParam1416;
                        enumParam2 = enumParam1416;
                        enumParam = enumParam1416;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1417):
                        inlineL113 = enumParam1417;
                        enumParam2 = enumParam1417;
                        enumParam = enumParam1417;
                    case PreciousLoot(enumParam1418):
                        inlineL113 = enumParam1418;
                        enumParam2 = enumParam1418;
                        enumParam = enumParam1418;
                    case Meta(enumParam1419):
                        inlineL113 = enumParam1419;
                        enumParam2 = enumParam1419;
                        enumParam = enumParam1419;
                    case Perk(enumParam1420):
                        inlineL113 = enumParam1420;
                        enumParam2 = enumParam1420;
                        enumParam = enumParam1420;
                    case Skin(enumParam1421):
                        inlineL113 = enumParam1421;
                        enumParam2 = enumParam1421;
                        enumParam = enumParam1421;
                    case Head(enumParam1422):
                        inlineL113 = enumParam1422;
                        enumParam2 = enumParam1422;
                        enumParam = enumParam1422;
                    case Aspect(enumParam1423):
                        inlineL113 = enumParam1423;
                        enumParam2 = enumParam1423;
                        enumParam = enumParam1423;
                    case BossRushStatueUnlock(enumParam1424):
                        inlineL113 = enumParam1424;
                        enumParam2 = enumParam1424;
                        enumParam = enumParam1424;
                }
                if (enumParam != null) {
                    switch (enumParam) {
                        case "BankFloor1Keycard", "BankFloor2Keycard", "BankFloor3Keycard":
                            var iKind3: tool.InventItemKind = i.kind;
                            switch (iKind3) {
                                case Weapon(enumParam1425):
                                    enumParam2 = enumParam1425;
                                case Active(enumParam1426):
                                    enumParam2 = enumParam1426;
                                case Talisman(enumParam1427):
                                    enumParam2 = enumParam1427;
                                case BagItem(enumParam1428):
                                    enumParam2 = enumParam1428;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam1429):
                                    enumParam2 = enumParam1429;
                                case PreciousLoot(enumParam1430):
                                    enumParam2 = enumParam1430;
                                case Meta(enumParam1431):
                                    enumParam2 = enumParam1431;
                                case Perk(enumParam1432):
                                    enumParam2 = enumParam1432;
                                case Skin(enumParam1433):
                                    enumParam2 = enumParam1433;
                                case Head(enumParam1434):
                                    enumParam2 = enumParam1434;
                                case Aspect(enumParam1435):
                                    enumParam2 = enumParam1435;
                                case BossRushStatueUnlock(enumParam1436):
                                    enumParam2 = enumParam1436;
                            }
                            var enumParam3: String;
                            if (enumParam2 == "BankFloor1Keycard") {
                                (pr.Level.inlineL41(this._level.entitiesByClass, 28307) : Array<en.inter.door.BankNpcDoor>)[0].openAndUnlock();
                            }
                            var n2: Int = 0;
                            var inlineL41: Array<en.inter.door.CardLockedDoor> = pr.Level.inlineL41(this._level.entitiesByClass, 63440);
                            while (true) {
                                if (n2 >= inlineL41.length) {
                                    break;
                                }
                                var cardDoor: en.inter.door.CardLockedDoor = inlineL41[n2];
                                n2++;
                                var iKind4: tool.InventItemKind = i.kind;
                                switch (iKind4) {
                                    case Weapon(enumParam1437):
                                        enumParam3 = enumParam1437;
                                    case Active(enumParam1438):
                                        enumParam3 = enumParam1438;
                                    case Talisman(enumParam1439):
                                        enumParam3 = enumParam1439;
                                    case BagItem(enumParam1440):
                                        enumParam3 = enumParam1440;
                                    case __D_Passive:
                                        enumParam3 = null;
                                    case Consumable(enumParam1441):
                                        enumParam3 = enumParam1441;
                                    case PreciousLoot(enumParam1442):
                                        enumParam3 = enumParam1442;
                                    case Meta(enumParam1443):
                                        enumParam3 = enumParam1443;
                                    case Perk(enumParam1444):
                                        enumParam3 = enumParam1444;
                                    case Skin(enumParam1445):
                                        enumParam3 = enumParam1445;
                                    case Head(enumParam1446):
                                        enumParam3 = enumParam1446;
                                    case Aspect(enumParam1447):
                                        enumParam3 = enumParam1447;
                                    case BossRushStatueUnlock(enumParam1448):
                                        enumParam3 = enumParam1448;
                                }
                                if (cardDoor.keyKind == enumParam3) {
                                    cardDoor.heroHasCard = true;
                                    cardDoor.minimapTracking();
                                }
                            }
                        case "BrutalityUp":
                            var gameLog2: LogManager = this._level.game.log;
                            var inlineL113 = Lang.t.get("{Brutalité@BR} augmentée !",null);
                            var iKind18: tool.InventItemKind = i.kind;
                            switch (iKind18) {
                                case Weapon(enumParam1449):
                                    str = enumParam1449;
                                case Active(enumParam1450):
                                    str = enumParam1450;
                                case Talisman(enumParam1451):
                                    str = enumParam1451;
                                case BagItem(enumParam1452):
                                    str = enumParam1452;
                                case __D_Passive:
                                    str = null;
                                case Consumable(enumParam1453):
                                    str = enumParam1453;
                                case PreciousLoot(enumParam1454):
                                    str = enumParam1454;
                                case Meta(enumParam1455):
                                    str = enumParam1455;
                                case Perk(enumParam1456):
                                    str = enumParam1456;
                                case Skin(enumParam1457):
                                    str = enumParam1457;
                                case Head(enumParam1458):
                                    str = enumParam1458;
                                case Aspect(enumParam1459):
                                    str = enumParam1459;
                                case BossRushStatueUnlock(enumParam1460):
                                    str = enumParam1460;
                            }
                            gameLog2.textBmp(inlineL113, 16777215, Icon.createItemIcon(str, null), null);
                            this.onEquipedItemsChange();
                            var me: Audio = Audio.ME;
                            var loader = hxd.Res.get_loader();
                            enumParam2 = "sfx/inter/pick_book.wav";
                            me.playUIEvent((cast loader.loadCache(enumParam2, hxd.res.Sound) : hxd.res.Sound), null);
                        case "QuarterUp":
                            if ((this.inventory.countItemKind("QuarterUp") : Int) % 4 == 0) {
                                new TierSelect(this, from, i);
                                this.inventory.removeAll("QuarterUp");
                                this.hudUpdateKeyStock();
                                return;
                            }
                        case "SurvivalUp":
                            var gameLog3: LogManager = this._level.game.log;
                            var inlineL113 = Lang.t.get("{Survie@SU} augmentée !",null);
                            var iKind19: tool.InventItemKind = i.kind;
                            switch (iKind19) {
                                case Weapon(enumParam1461):
                                    str = enumParam1461;
                                case Active(enumParam1462):
                                    str = enumParam1462;
                                case Talisman(enumParam1463):
                                    str = enumParam1463;
                                case BagItem(enumParam1464):
                                    str = enumParam1464;
                                case __D_Passive:
                                    str = null;
                                case Consumable(enumParam1465):
                                    str = enumParam1465;
                                case PreciousLoot(enumParam1466):
                                    str = enumParam1466;
                                case Meta(enumParam1467):
                                    str = enumParam1467;
                                case Perk(enumParam1468):
                                    str = enumParam1468;
                                case Skin(enumParam1469):
                                    str = enumParam1469;
                                case Head(enumParam1470):
                                    str = enumParam1470;
                                case Aspect(enumParam1471):
                                    str = enumParam1471;
                                case BossRushStatueUnlock(enumParam1472):
                                    str = enumParam1472;
                            }
                            gameLog3.textBmp(inlineL113, 16777215, Icon.createItemIcon(str, null), null);
                            this.onEquipedItemsChange();
                            var me2: Audio = Audio.ME;
                            var loader2 = hxd.Res.get_loader();
                            enumParam2 = "sfx/inter/pick_book.wav";
                            me2.playUIEvent((cast loader2.loadCache(enumParam2, hxd.res.Sound) : hxd.res.Sound), null);
                        case "TacticUp":
                            var gameLog4: LogManager = this._level.game.log;
                            var inlineL113 = Lang.t.get("{Tactique@TA} augmentée !",null);
                            var iKind20: tool.InventItemKind = i.kind;
                            switch (iKind20) {
                                case Weapon(enumParam1473):
                                    str = enumParam1473;
                                case Active(enumParam1474):
                                    str = enumParam1474;
                                case Talisman(enumParam1475):
                                    str = enumParam1475;
                                case BagItem(enumParam1476):
                                    str = enumParam1476;
                                case __D_Passive:
                                    str = null;
                                case Consumable(enumParam1477):
                                    str = enumParam1477;
                                case PreciousLoot(enumParam1478):
                                    str = enumParam1478;
                                case Meta(enumParam1479):
                                    str = enumParam1479;
                                case Perk(enumParam1480):
                                    str = enumParam1480;
                                case Skin(enumParam1481):
                                    str = enumParam1481;
                                case Head(enumParam1482):
                                    str = enumParam1482;
                                case Aspect(enumParam1483):
                                    str = enumParam1483;
                                case BossRushStatueUnlock(enumParam1484):
                                    str = enumParam1484;
                            }
                            gameLog4.textBmp(inlineL113, 16777215, Icon.createItemIcon(str, null), null);
                            this.onEquipedItemsChange();
                            var me3: Audio = Audio.ME;
                            var loader3 = hxd.Res.get_loader();
                            enumParam2 = "sfx/inter/pick_book.wav";
                            me3.playUIEvent((cast loader3.loadCache(enumParam2, hxd.res.Sound) : hxd.res.Sound), null);
                        case "TridentKey":
                            if (this.inventory.hasItem("TridentMap")) {
                                this.inventory.removeAll("TridentMap");
                                this.hudUpdateKeyStock();
                            }
                        case "TridentMapQuarter":
                            var countItemKind: Int = this.inventory.countItemKind("TridentMapQuarter");
                            var propsCount: Int = cast((cast Data.item.byId.get("TridentMap") : Rows.ItemRow2).props.count, Int);
                            if (countItemKind >= propsCount) {
                                this.inventory.removeAll("TridentMapQuarter");
                                this.hudUpdateKeyStock();
                                var mapItem: tool.InventItem = tool.InventItem.fromItem("TridentMap", null);
                                this.applyItemPickEffect(from, mapItem);
                                this.hudUpdateKeyStock();
                                var item = tool.InventItem.fromItem("TridentMapQuarter", null);
                                var n3: Int = 0;
                                var inlineL41_2: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
                                while (true) {
                                    if (n3 >= inlineL41_2.length) {
                                        break;
                                    }
                                    mob = inlineL41_2[n3];
                                    n3++;
                                    if (mob.hasLoot(LootType.InvItem(item))) {
                                        mob.loots.remove(LootType.InvItem(item));
                                    }
                                }
                                return;
                            }
                    }
                }
                if (i.hasTag("Key")) {
                    var gameLog5: LogManager = this._level.game.log;
                    var rpShort = false;
                    var iKind21: tool.InventItemKind = i.kind;
                    switch (iKind21) {
                        case Weapon(_):
                            var onlyName: String = i.getOnlyName(rpShort);
                            var enumParam4: String;
                            if (i.hasLevels()) {
                                enumParam2 = " ";
                                enumParam4 = (enumParam2 : LocaleString).add(i.getNameSuffix());
                            } else {
                                enumParam2 = "";
                                enumParam4 = enumParam2;
                            }
                            enumParam2 = (onlyName : LocaleString).add(enumParam4);
                        case Active(_):
                            var onlyName2: String = i.getOnlyName(rpShort);
                            var rpSpace2: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace2 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace2 = rpSpace;
                            }
                            enumParam2 = (onlyName2 : LocaleString).add(rpSpace2);
                        case Talisman(_):
                            var onlyName3: String = i.getOnlyName(rpShort);
                            var rpSpace3: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace3 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace3 = rpSpace;
                            }
                            enumParam2 = (onlyName3 : LocaleString).add(rpSpace3);
                        case BagItem(_):
                            var onlyName4: String = i.getOnlyName(rpShort);
                            var rpSpace4: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace4 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace4 = rpSpace;
                            }
                            enumParam2 = (onlyName4 : LocaleString).add(rpSpace4);
                        case __D_Passive:
                            enumParam2 = "";
                        case Consumable(_):
                            var onlyName5: String = i.getOnlyName(rpShort);
                            var rpSpace5: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace5 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace5 = rpSpace;
                            }
                            enumParam2 = (onlyName5 : LocaleString).add(rpSpace5);
                        case PreciousLoot(_):
                            var onlyName6: String = i.getOnlyName(rpShort);
                            var rpSpace6: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace6 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace6 = rpSpace;
                            }
                            enumParam2 = (onlyName6 : LocaleString).add(rpSpace6);
                        case Meta(_):
                            var onlyName7: String = i.getOnlyName(rpShort);
                            var rpSpace7: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace7 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace7 = rpSpace;
                            }
                            enumParam2 = (onlyName7 : LocaleString).add(rpSpace7);
                        case Perk(_):
                            var onlyName8: String = i.getOnlyName(rpShort);
                            var rpSpace8: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace8 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace8 = rpSpace;
                            }
                            enumParam2 = (onlyName8 : LocaleString).add(rpSpace8);
                        case Skin(_):
                            var onlyName9: String = i.getOnlyName(rpShort);
                            var rpSpace9: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace9 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace9 = rpSpace;
                            }
                            enumParam2 = (onlyName9 : LocaleString).add(rpSpace9);
                        case Head(_):
                            var onlyName10: String = i.getOnlyName(rpShort);
                            var rpSpace10: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace10 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace10 = rpSpace;
                            }
                            enumParam2 = (onlyName10 : LocaleString).add(rpSpace10);
                        case Aspect(_):
                            var onlyName11: String = i.getOnlyName(rpShort);
                            var rpSpace11: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace11 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace11 = rpSpace;
                            }
                            enumParam2 = (onlyName11 : LocaleString).add(rpSpace11);
                        case BossRushStatueUnlock(_):
                            var onlyName12: String = i.getOnlyName(rpShort);
                            var rpSpace12: String;
                            if (i.hasLevels()) {
                                var rpSpace = " ";
                                rpSpace12 = (rpSpace : LocaleString).add(i.getNameSuffix());
                            } else {
                                var rpSpace = "";
                                rpSpace12 = rpSpace;
                            }
                            enumParam2 = (onlyName12 : LocaleString).add(rpSpace12);
                    }
                    var inlineL113 = Std.string(enumParam2);
                    var iKind22: tool.InventItemKind = i.kind;
                    switch (iKind22) {
                        case Weapon(enumParam1485):
                            item2 = Assets.getItem(enumParam1485);
                        case Active(enumParam1486):
                            item2 = Assets.getItem(enumParam1486);
                        case Talisman(enumParam1487):
                            item2 = Assets.getItem(enumParam1487);
                        case BagItem(enumParam1488):
                            item2 = Assets.getItem(enumParam1488);
                        case __D_Passive:
                            item2 = null;
                        case Consumable(enumParam1489):
                            item2 = Assets.getItem(enumParam1489);
                        case PreciousLoot(enumParam1490):
                            item2 = Assets.getItem(enumParam1490);
                        case Meta(enumParam1491):
                            item2 = Assets.getItem(enumParam1491);
                        case Perk(enumParam1492):
                            item2 = Assets.getItem(enumParam1492);
                        case Skin(enumParam1493):
                            item2 = Assets.getItem(enumParam1493);
                        case Head(enumParam1494):
                            item2 = Assets.getItem(enumParam1494);
                        case Aspect(enumParam1495):
                            item2 = Assets.getItem(enumParam1495);
                        case BossRushStatueUnlock(enumParam1496):
                            item2 = Assets.getItem(enumParam1496);
                    }
                    gameLog5.text(inlineL113, 12759173, item2, null);
                }
                this.hudOnItemPick(i, from.get_globalSprX(), from.get_globalSprY());
            case __D_Passive:
            case Consumable(_):
                if (i._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind23: tool.InventItemKind = i.kind;
                    switch (iKind23) {
                        case Weapon(enumParam1509):
                            inlineL113 = enumParam1509;
                            enumParam2 = enumParam1509;
                            enumParam = enumParam1509;
                        case Active(enumParam1510):
                            inlineL113 = enumParam1510;
                            enumParam2 = enumParam1510;
                            enumParam = enumParam1510;
                        case Talisman(enumParam1511):
                            inlineL113 = enumParam1511;
                            enumParam2 = enumParam1511;
                            enumParam = enumParam1511;
                        case BagItem(enumParam1512):
                            inlineL113 = enumParam1512;
                            enumParam2 = enumParam1512;
                            enumParam = enumParam1512;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1513):
                            inlineL113 = enumParam1513;
                            enumParam2 = enumParam1513;
                            enumParam = enumParam1513;
                        case PreciousLoot(enumParam1514):
                            inlineL113 = enumParam1514;
                            enumParam2 = enumParam1514;
                            enumParam = enumParam1514;
                        case Meta(enumParam1515):
                            inlineL113 = enumParam1515;
                            enumParam2 = enumParam1515;
                            enumParam = enumParam1515;
                        case Perk(enumParam1516):
                            inlineL113 = enumParam1516;
                            enumParam2 = enumParam1516;
                            enumParam = enumParam1516;
                        case Skin(enumParam1517):
                            inlineL113 = enumParam1517;
                            enumParam2 = enumParam1517;
                            enumParam = enumParam1517;
                        case Head(enumParam1518):
                            inlineL113 = enumParam1518;
                            enumParam2 = enumParam1518;
                            enumParam = enumParam1518;
                        case Aspect(enumParam1519):
                            inlineL113 = enumParam1519;
                            enumParam2 = enumParam1519;
                            enumParam = enumParam1519;
                        case BossRushStatueUnlock(enumParam1520):
                            inlineL113 = enumParam1520;
                            enumParam2 = enumParam1520;
                            enumParam = enumParam1520;
                    }
                    i._itemData = dataItem5.byId.get(enumParam);
                }
                var inf: Rows.ItemRow2 = (cast i._itemData);
                if (i.isSmallHealing() || i.isLargeHealing()) {
                    var pct: Null<Float> = inf.props.prct;
                    if (this.inventory.hasItem("P_Food")) {
                        inf2 = Data.item.byId.get("P_Food");
                        var value2: Float = cast(pct, Float) * (1.0 + cast(inf2.props.prct2, Float));
                        pct = value2;
                    }
                    var value3: Float = this.maxLife * cast(pct, Float);
                    var hp: Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
                    if (this.inventory.hasItem("P_Health")) {
                        hp = 0;
                        super.popText(Lang.t.get("Sans effet",null), 11888708);
                    } else {
                        var value4: Float = cast(pct, Float) * 100.0;
                        var langT: GetText = Lang.t;
                        super.popText(langT.get("+::prct::% PV",{ _prct: Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) }), 3132017);
                    }
                    new pow.Heal(this, hp, inf.props.duration, null);
                    var audioRecv8 = Audio.ME;
                    var loader8: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv8.playUIEvent((cast loader8.loadCache("sfx/inter/pick_food.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    if (this.inventory.hasItem("P_EasierCurse")) {
                        inf2 = Data.item.byId.get("P_EasierCurse");
                        this.curse(Std.int(cast(inf2.props.count, Int) / cast(inf2.props.prct, Float)), null);
                    }
                    if (i.hasAffix("InfectedFood")) {
                        this._level.game.log.text(Lang.t.get("Nourriture infectée par le Mal-être",null), 16754176, null, null);
                        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind24: tool.InventItemKind = i.kind;
                        switch (iKind24) {
                            case Weapon(enumParam1521):
                                inlineL113 = enumParam1521;
                                enumParam2 = enumParam1521;
                                enumParam = enumParam1521;
                            case Active(enumParam1522):
                                inlineL113 = enumParam1522;
                                enumParam2 = enumParam1522;
                                enumParam = enumParam1522;
                            case Talisman(enumParam1523):
                                inlineL113 = enumParam1523;
                                enumParam2 = enumParam1523;
                                enumParam = enumParam1523;
                            case BagItem(enumParam1524):
                                inlineL113 = enumParam1524;
                                enumParam2 = enumParam1524;
                                enumParam = enumParam1524;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1525):
                                inlineL113 = enumParam1525;
                                enumParam2 = enumParam1525;
                                enumParam = enumParam1525;
                            case PreciousLoot(enumParam1526):
                                inlineL113 = enumParam1526;
                                enumParam2 = enumParam1526;
                                enumParam = enumParam1526;
                            case Meta(enumParam1527):
                                inlineL113 = enumParam1527;
                                enumParam2 = enumParam1527;
                                enumParam = enumParam1527;
                            case Perk(enumParam1528):
                                inlineL113 = enumParam1528;
                                enumParam2 = enumParam1528;
                                enumParam = enumParam1528;
                            case Skin(enumParam1529):
                                inlineL113 = enumParam1529;
                                enumParam2 = enumParam1529;
                                enumParam = enumParam1529;
                            case Head(enumParam1530):
                                inlineL113 = enumParam1530;
                                enumParam2 = enumParam1530;
                                enumParam = enumParam1530;
                            case Aspect(enumParam1531):
                                inlineL113 = enumParam1531;
                                enumParam2 = enumParam1531;
                                enumParam = enumParam1531;
                            case BossRushStatueUnlock(enumParam1532):
                                inlineL113 = enumParam1532;
                                enumParam2 = enumParam1532;
                                enumParam = enumParam1532;
                        }
                        this.addInfection(cast((cast dataItem6.byId.get(enumParam) : Rows.ItemRow2).props.count, Int), false, true);
                    }
                    if (this._level.game.data.heroInfection > 0.0 && i.hasAffix("CleanFood")) {
                        n = Std.int(cast((cast Data.affix.byId.get("CleanFood") : Rows.AffixRow).props.prct, Float) * this.getInfectionMax());
                        this.removeInfection(n, null, null);
                    }
                    if (i.hasAffix("CursedFood")) {
                        inf3 = Data.affix.byId.get("CursedFood");
                        this.curse(cast(inf3.props.count, Int), null);
                    }
                }
                var iKind25: tool.InventItemKind = i.kind;
                switch (iKind25) {
                    case Weapon(enumParam1497):
                        inlineL113 = enumParam1497;
                        enumParam2 = enumParam1497;
                        enumParam = enumParam1497;
                    case Active(enumParam1498):
                        inlineL113 = enumParam1498;
                        enumParam2 = enumParam1498;
                        enumParam = enumParam1498;
                    case Talisman(enumParam1499):
                        inlineL113 = enumParam1499;
                        enumParam2 = enumParam1499;
                        enumParam = enumParam1499;
                    case BagItem(enumParam1500):
                        inlineL113 = enumParam1500;
                        enumParam2 = enumParam1500;
                        enumParam = enumParam1500;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1501):
                        inlineL113 = enumParam1501;
                        enumParam2 = enumParam1501;
                        enumParam = enumParam1501;
                    case PreciousLoot(enumParam1502):
                        inlineL113 = enumParam1502;
                        enumParam2 = enumParam1502;
                        enumParam = enumParam1502;
                    case Meta(enumParam1503):
                        inlineL113 = enumParam1503;
                        enumParam2 = enumParam1503;
                        enumParam = enumParam1503;
                    case Perk(enumParam1504):
                        inlineL113 = enumParam1504;
                        enumParam2 = enumParam1504;
                        enumParam = enumParam1504;
                    case Skin(enumParam1505):
                        inlineL113 = enumParam1505;
                        enumParam2 = enumParam1505;
                        enumParam = enumParam1505;
                    case Head(enumParam1506):
                        inlineL113 = enumParam1506;
                        enumParam2 = enumParam1506;
                        enumParam = enumParam1506;
                    case Aspect(enumParam1507):
                        inlineL113 = enumParam1507;
                        enumParam2 = enumParam1507;
                        enumParam = enumParam1507;
                    case BossRushStatueUnlock(enumParam1508):
                        inlineL113 = enumParam1508;
                        enumParam2 = enumParam1508;
                        enumParam = enumParam1508;
                }
                if (enumParam != null) {
                    switch (enumParam) {
                        case "AllUp":
                            var i2 = tool.InventItem.fromItem("SurvivalUp", null);
                            this.inventory.add(i2);
                            this.hudOnItemPick(i2, from.get_globalSprX(), from.get_globalSprY());
                            var i3 = tool.InventItem.fromItem("BrutalityUp", null);
                            this.inventory.add(i3);
                            this.hudOnItemPick(i3, from.get_globalSprX(), from.get_globalSprY());
                            var i4 = tool.InventItem.fromItem("TacticUp", null);
                            this.inventory.add(i4);
                            this.hudOnItemPick(i4, from.get_globalSprX(), from.get_globalSprY());
                            this.computeTiers();
                            var gameLog6: LogManager = this._level.game.log;
                            var inlineL113 = Lang.t.get("Vos 3 caractéristiques ont été augmentées !",null);
                            var iKind26: tool.InventItemKind = i.kind;
                            switch (iKind26) {
                                case Weapon(enumParam1533):
                                    str = enumParam1533;
                                case Active(enumParam1534):
                                    str = enumParam1534;
                                case Talisman(enumParam1535):
                                    str = enumParam1535;
                                case BagItem(enumParam1536):
                                    str = enumParam1536;
                                case __D_Passive:
                                    str = null;
                                case Consumable(enumParam1537):
                                    str = enumParam1537;
                                case PreciousLoot(enumParam1538):
                                    str = enumParam1538;
                                case Meta(enumParam1539):
                                    str = enumParam1539;
                                case Perk(enumParam1540):
                                    str = enumParam1540;
                                case Skin(enumParam1541):
                                    str = enumParam1541;
                                case Head(enumParam1542):
                                    str = enumParam1542;
                                case Aspect(enumParam1543):
                                    str = enumParam1543;
                                case BossRushStatueUnlock(enumParam1544):
                                    str = enumParam1544;
                            }
                            gameLog6.textBmp(inlineL113, 16762368, Icon.createItemIcon(str, null), null);
                            var audioRecv7 = Audio.ME;
                            var loader7: hxd.res.Loader = hxd.Res.get_loader();
                            audioRecv7.playUIEvent((cast loader7.loadCache("sfx/inter/pick_book.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        case "AnyUp", "BSUp", "BTUp", "TSUp":
                            new TierSelect(this, from, i);
                        case "BossRushUp":
                            if (this._level.game != null && this._level.game.isBossRush()) {
                                {
                                    this._level.game.bossRush.onUpgradePick(i);
                                    var repartition: haxe.Constraints.IMap<String,Int> = cast this._level.game.bossRush.getScrollRepartition();
                                    var i: Int = 0;
                                    var repartitionGet: Null<Int> = repartition.get("Brutality");
                                    var item: tool.InventItem;
                                    while (true) {
                                        if (i >= cast(repartitionGet, Int)) {
                                            break;
                                        }
                                        i++;
                                        var item = tool.InventItem.fromItem("BrutalityUp", null);
                                        this.inventory.add(item);
                                        this.hudOnItemPick(item, from.get_globalSprX(), from.get_globalSprY());
                                    }
                                    var i = 0;
                                    var repartitionGet2: Null<Int> = repartition.get("Tactic");
                                    while (true) {
                                        if (i >= cast(repartitionGet2, Int)) {
                                            break;
                                        }
                                        i++;
                                        var item = tool.InventItem.fromItem("TacticUp", null);
                                        this.inventory.add(item);
                                        this.hudOnItemPick(item, from.get_globalSprX(), from.get_globalSprY());
                                    }
                                    var i = 0;
                                    var repartitionGet3: Null<Int> = repartition.get("Survival");
                                    while (true) {
                                        if (i >= cast(repartitionGet3, Int)) {
                                            break;
                                        }
                                        i++;
                                        var item = tool.InventItem.fromItem("SurvivalUp", null);
                                        this.inventory.add(item);
                                        this.hudOnItemPick(item, from.get_globalSprX(), from.get_globalSprY());
                                    }
                                    var flag: Bool;
                                    if (this.inventory.hasTalisman()) {
                                        var kind: tool.InventItemKind = this.inventory.getTalisman().kind;
                                        switch (kind) {
                                            case Weapon(enumParam1557):
                                                enumParam2 = enumParam1557;
                                            case Active(enumParam1558):
                                                enumParam2 = enumParam1558;
                                            case Talisman(enumParam1559):
                                                enumParam2 = enumParam1559;
                                            case BagItem(enumParam1560):
                                                enumParam2 = enumParam1560;
                                            case __D_Passive:
                                                enumParam2 = null;
                                            case Consumable(enumParam1561):
                                                enumParam2 = enumParam1561;
                                            case PreciousLoot(enumParam1562):
                                                enumParam2 = enumParam1562;
                                            case Meta(enumParam1563):
                                                enumParam2 = enumParam1563;
                                            case Perk(enumParam1564):
                                                enumParam2 = enumParam1564;
                                            case Skin(enumParam1565):
                                                enumParam2 = enumParam1565;
                                            case Head(enumParam1566):
                                                enumParam2 = enumParam1566;
                                            case Aspect(enumParam1567):
                                                enumParam2 = enumParam1567;
                                            case BossRushStatueUnlock(enumParam1568):
                                                enumParam2 = enumParam1568;
                                        }
                                        str = "PrisonerCloth";
                                        flag = enumParam2 == str;
                                    } else {
                                        flag = false;
                                    }
                                    if (flag) {
                                        this.inventory.remove(this.inventory.getTalisman());
                                    }
                                    var ig: ItemGen = new ItemGen(this._level.map.seed, pr.Game.ME.isScoring());
                                    if (!this.inventory.hasTalisman()) {
                                        var lootgen: level.LootGen = new level.LootGen((this._level == null ? null : this._level.game.user), [this._level.map], this._level.map.seed, new tool.TierDistribution(), this, false, true);
                                        var i2 = tool.InventItem.fromItem("Talisman1", null);
                                        lootgen.finalizeItem(i2, 0, (null : Room), (null : Array<String>));
                                        this.inventory.add(i2);
                                        this.hudOnItemPick(i2, from.get_globalSprX(), from.get_globalSprY());
                                    }
                                    ig.rerollAndReplaceTierAffix(this.inventory.getTalisman(), this.inventory.getMainTier(false));
                                    this.computeTiers();
                                }
                                var gameLog7: LogManager = this._level.game.log;
                                var inlineL113 = Lang.t.get("U31_BOSSRUSH_PICK_STAT_UPGRADE",null);
                                var iKind27: tool.InventItemKind = i.kind;
                                switch (iKind27) {
                                    case Weapon(enumParam1545):
                                        str = enumParam1545;
                                    case Active(enumParam1546):
                                        str = enumParam1546;
                                    case Talisman(enumParam1547):
                                        str = enumParam1547;
                                    case BagItem(enumParam1548):
                                        str = enumParam1548;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(enumParam1549):
                                        str = enumParam1549;
                                    case PreciousLoot(enumParam1550):
                                        str = enumParam1550;
                                    case Meta(enumParam1551):
                                        str = enumParam1551;
                                    case Perk(enumParam1552):
                                        str = enumParam1552;
                                    case Skin(enumParam1553):
                                        str = enumParam1553;
                                    case Head(enumParam1554):
                                        str = enumParam1554;
                                    case Aspect(enumParam1555):
                                        str = enumParam1555;
                                    case BossRushStatueUnlock(enumParam1556):
                                        str = enumParam1556;
                                }
                                gameLog7.textBmp(inlineL113, 16762368, Icon.createItemIcon(str, null), null);
                                var audioRecv6 = Audio.ME;
                                var loader6: hxd.res.Loader = hxd.Res.get_loader();
                                audioRecv6.playUIEvent((cast loader6.loadCache("sfx/inter/pick_book.wav", hxd.res.Sound) : hxd.res.Sound), null);
                            }
                        case "CellBonus":
                            new pow.CellBonus(this, i);
                        case "DeathCells":
                            var user2: User;
                            if (this._level == null) {
                                user2 = null;
                            } else {
                                user2 = this._level.game.user;
                            }
                            var v = user2.pickDeathCells();
                            if (v == 1) {
                                inlineL113 = Lang.t.get("::n:: Cellule retrouvée",{ _n: v });
                            } else {
                                inlineL113 = Lang.t.get("::n:: Cellules retrouvées",{ _n: v });
                            }
                            super.popText(inlineL113, cast(Text.COLORS.get("CE"), Int));
                            this.addCells(v, true);
                            var audioRecv5 = Audio.ME;
                            var loader5: hxd.res.Loader = hxd.Res.get_loader();
                            audioRecv5.playUIEvent((cast loader5.loadCache("sfx/inter/pick_precious.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        case "DeathMoney":
                            var user3: User;
                            if (this._level == null) {
                                user3 = null;
                            } else {
                                user3 = this._level.game.user;
                            }
                            var v = user3.pickDeathMoney();
                            super.popText(Lang.t.get("::n:: {iconCoin@img} retrouvé",{ _n: v }), 16760576);
                            this.addMoney(v, true);
                            var audioRecv4 = Audio.ME;
                            var loader4: hxd.res.Loader = hxd.Res.get_loader();
                            audioRecv4.playUIEvent((cast loader4.loadCache("sfx/inter/pick_precious.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        case "InfectionRemedy":
                            if (i._itemData == null) {
                                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind28: tool.InventItemKind = i.kind;
                                switch (iKind28) {
                                    case Weapon(enumParam1569):
                                        enumParam2 = enumParam1569;
                                    case Active(enumParam1570):
                                        enumParam2 = enumParam1570;
                                    case Talisman(enumParam1571):
                                        enumParam2 = enumParam1571;
                                    case BagItem(enumParam1572):
                                        enumParam2 = enumParam1572;
                                    case __D_Passive:
                                        enumParam2 = null;
                                    case Consumable(enumParam1573):
                                        enumParam2 = enumParam1573;
                                    case PreciousLoot(enumParam1574):
                                        enumParam2 = enumParam1574;
                                    case Meta(enumParam1575):
                                        enumParam2 = enumParam1575;
                                    case Perk(enumParam1576):
                                        enumParam2 = enumParam1576;
                                    case Skin(enumParam1577):
                                        enumParam2 = enumParam1577;
                                    case Head(enumParam1578):
                                        enumParam2 = enumParam1578;
                                    case Aspect(enumParam1579):
                                        enumParam2 = enumParam1579;
                                    case BossRushStatueUnlock(enumParam1580):
                                        enumParam2 = enumParam1580;
                                }
                                i._itemData = dataItem7.byId.get(enumParam2);
                            }
                            this.removeInfection(Std.int(cast(i._itemData.props.prct, Float) * this.getInfectionMax()), null, null);
                        case "InfectionRemedySmall":
                            if (i._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var iKind29: tool.InventItemKind = i.kind;
                                switch (iKind29) {
                                    case Weapon(enumParam1581):
                                        enumParam2 = enumParam1581;
                                    case Active(enumParam1582):
                                        enumParam2 = enumParam1582;
                                    case Talisman(enumParam1583):
                                        enumParam2 = enumParam1583;
                                    case BagItem(enumParam1584):
                                        enumParam2 = enumParam1584;
                                    case __D_Passive:
                                        enumParam2 = null;
                                    case Consumable(enumParam1585):
                                        enumParam2 = enumParam1585;
                                    case PreciousLoot(enumParam1586):
                                        enumParam2 = enumParam1586;
                                    case Meta(enumParam1587):
                                        enumParam2 = enumParam1587;
                                    case Perk(enumParam1588):
                                        enumParam2 = enumParam1588;
                                    case Skin(enumParam1589):
                                        enumParam2 = enumParam1589;
                                    case Head(enumParam1590):
                                        enumParam2 = enumParam1590;
                                    case Aspect(enumParam1591):
                                        enumParam2 = enumParam1591;
                                    case BossRushStatueUnlock(enumParam1592):
                                        enumParam2 = enumParam1592;
                                }
                                i._itemData = dataItem8.byId.get(enumParam2);
                            }
                            inf2 = (cast i._itemData);
                            var propsPower: Dynamic = inf2.props.power;
                            var rpRand:libs.Rand = null;
                            var propsPower2: Float;
                            if (propsPower == null) {
                                propsPower2 = 0.0;
                            } else {
                                var typeof: Type.ValueType = Type.typeof(propsPower);
                                switch (typeof) {
                                    case TInt, TFloat:
                                        propsPower2 = cast(propsPower, Float);
                                    case TBool:
                                        propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                                    case TClass(Array):
                                        var propsPower3: Array<Float> = propsPower;
                                        if (propsPower3.length == 1) {
                                            propsPower2 = propsPower3[0];
                                        } else {
                                            propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                        }
                                    case TClass(String):
                                        propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                                    default:
                                        propsPower2 = 0.0;
                                }
                            }
                            this.removeInfection(Std.int(propsPower2), null, null);
                        case "PermanentPoisonRemedy":
                            super.removeAllAffects(75);
                            super.popText(Lang.t.get("Corruption interrompue",null), 16744461);
                            var value5: Float = this.maxLife * cast(inf.props.prct, Float);
                            var n4: Int;
                            if (value5 > 0.0) {
                                var n5: Int = Std.int(value5 + 0.5);
                                n4 = (n5 < value5 ? n5 + 1 : n5);
                            } else {
                                if (value5 < 0.0) {
                                    var n6: Int = Std.int(value5 - 0.5);
                                    n4 = (n6 < value5 ? n6 + 1 : n6);
                                } else {
                                    n4 = 0;
                                }
                            }
                            new pow.Heal(this, n4, 0.5, null);
                            var audioRecv3 = Audio.ME;
                            var loader3: hxd.res.Loader = hxd.Res.get_loader();
                            audioRecv3.playUIEvent((cast loader3.loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound) : hxd.res.Sound), null);
                        case "TwitchAnyUp":
                            new tool.vote.ChooseScroll(true, true, true);
                        case "TwitchBSUp":
                            new tool.vote.ChooseScroll(true, false, true);
                        case "TwitchBTUp":
                            new tool.vote.ChooseScroll(true, true, false);
                        case "TwitchTSUp":
                            new tool.vote.ChooseScroll(false, true, true);
                    }
                }
            case PreciousLoot(_):
                var iKind30: tool.InventItemKind = i.kind;
                var value2: Int;
                var value: Int;
                switch (iKind30) {
                    case PreciousLoot(_):
                        if (i._itemData == null) {
                            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind31: tool.InventItemKind = i.kind;
                            switch (iKind31) {
                                case Weapon(enumParam1593):
                                    enumParam2 = enumParam1593;
                                case Active(enumParam1594):
                                    enumParam2 = enumParam1594;
                                case Talisman(enumParam1595):
                                    enumParam2 = enumParam1595;
                                case BagItem(enumParam1596):
                                    enumParam2 = enumParam1596;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam1597):
                                    enumParam2 = enumParam1597;
                                case PreciousLoot(enumParam1598):
                                    enumParam2 = enumParam1598;
                                case Meta(enumParam1599):
                                    enumParam2 = enumParam1599;
                                case Perk(enumParam1600):
                                    enumParam2 = enumParam1600;
                                case Skin(enumParam1601):
                                    enumParam2 = enumParam1601;
                                case Head(enumParam1602):
                                    enumParam2 = enumParam1602;
                                case Aspect(enumParam1603):
                                    enumParam2 = enumParam1603;
                                case BossRushStatueUnlock(enumParam1604):
                                    enumParam2 = enumParam1604;
                            }
                            i._itemData = dataItem9.byId.get(enumParam = enumParam2);
                        }
                        value2 = Const.prettifyPrice(cast(i._itemData.props.power, Float));
                        value = value2;
                    default:
                        value2 = 0;
                        value = value2;
                }
                if (this._level.game.isScoring()) {
                    var game: pr.Game = this._level.game;
                    if (i._itemData == null) {
                        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var iKind32: tool.InventItemKind = i.kind;
                        switch (iKind32) {
                            case Weapon(enumParam1605):
                                enumParam = enumParam1605;
                            case Active(enumParam1606):
                                enumParam = enumParam1606;
                            case Talisman(enumParam1607):
                                enumParam = enumParam1607;
                            case BagItem(enumParam1608):
                                enumParam = enumParam1608;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1609):
                                enumParam = enumParam1609;
                            case PreciousLoot(enumParam1610):
                                enumParam = enumParam1610;
                            case Meta(enumParam1611):
                                enumParam = enumParam1611;
                            case Perk(enumParam1612):
                                enumParam = enumParam1612;
                            case Skin(enumParam1613):
                                enumParam = enumParam1613;
                            case Head(enumParam1614):
                                enumParam = enumParam1614;
                            case Aspect(enumParam1615):
                                enumParam = enumParam1615;
                            case BossRushStatueUnlock(enumParam1616):
                                enumParam = enumParam1616;
                        }
                        i._itemData = dataItem10.byId.get(enumParam);
                    }
                    game.addScore(from, cast(i._itemData.props.power, Int));
                } else {
                    from.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: value2 }), 16760576);
                    this.addMoney(value);
                    this.hudOnItemPick(i, from.get_globalSprX(), from.get_globalSprY());
                    var iKind33: tool.InventItemKind = i.kind;
                    switch (iKind33) {
                        case Weapon(enumParam1617):
                            enumParam = enumParam1617;
                        case Active(enumParam1618):
                            enumParam = enumParam1618;
                        case Talisman(enumParam1619):
                            enumParam = enumParam1619;
                        case BagItem(enumParam1620):
                            enumParam = enumParam1620;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1621):
                            enumParam = enumParam1621;
                        case PreciousLoot(enumParam1622):
                            enumParam = enumParam1622;
                        case Meta(enumParam1623):
                            enumParam = enumParam1623;
                        case Perk(enumParam1624):
                            enumParam = enumParam1624;
                        case Skin(enumParam1625):
                            enumParam = enumParam1625;
                        case Head(enumParam1626):
                            enumParam = enumParam1626;
                        case Aspect(enumParam1627):
                            enumParam = enumParam1627;
                        case BossRushStatueUnlock(enumParam1628):
                            enumParam = enumParam1628;
                    }
                    var enumParam5: String;
                    if (enumParam == "CursedGem") {
                        if (i._itemData == null) {
                            var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var iKind34: tool.InventItemKind = i.kind;
                            switch (iKind34) {
                                case Weapon(enumParam1629):
                                    enumParam5 = enumParam1629;
                                case Active(enumParam1630):
                                    enumParam5 = enumParam1630;
                                case Talisman(enumParam1631):
                                    enumParam5 = enumParam1631;
                                case BagItem(enumParam1632):
                                    enumParam5 = enumParam1632;
                                case __D_Passive:
                                    enumParam5 = null;
                                case Consumable(enumParam1633):
                                    enumParam5 = enumParam1633;
                                case PreciousLoot(enumParam1634):
                                    enumParam5 = enumParam1634;
                                case Meta(enumParam1635):
                                    enumParam5 = enumParam1635;
                                case Perk(enumParam1636):
                                    enumParam5 = enumParam1636;
                                case Skin(enumParam1637):
                                    enumParam5 = enumParam1637;
                                case Head(enumParam1638):
                                    enumParam5 = enumParam1638;
                                case Aspect(enumParam1639):
                                    enumParam5 = enumParam1639;
                                case BossRushStatueUnlock(enumParam1640):
                                    enumParam5 = enumParam1640;
                            }
                            i._itemData = dataItem11.byId.get(enumParam5);
                        }
                        this.curse(cast(i._itemData.props.count, Int), Lang.t.get("Vous avez ramassé un artefact maudit !",null));
                    }
                }
                this._level.fx.pickUpMoney((from.cx + from.xr) * 24.0, (from.cy + from.yr) * 24.0 - from.hei * 0.5);
                var audioRecv2 = Audio.ME;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playUIEvent((cast loader2.loadCache("sfx/inter/pick_precious.wav", hxd.res.Sound) : hxd.res.Sound), null);
            case Meta(_):
                var user4: User;
                if (this._level == null) {
                    user4 = null;
                } else {
                    user4 = this._level.game.user;
                }
                var iKind35: tool.InventItemKind = i.kind;
                switch (iKind35) {
                    case Weapon(enumParam1641):
                        inlineL113 = enumParam1641;
                        enumParam2 = enumParam1641;
                        enumParam = enumParam1641;
                    case Active(enumParam1642):
                        inlineL113 = enumParam1642;
                        enumParam2 = enumParam1642;
                        enumParam = enumParam1642;
                    case Talisman(enumParam1643):
                        inlineL113 = enumParam1643;
                        enumParam2 = enumParam1643;
                        enumParam = enumParam1643;
                    case BagItem(enumParam1644):
                        inlineL113 = enumParam1644;
                        enumParam2 = enumParam1644;
                        enumParam = enumParam1644;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1645):
                        inlineL113 = enumParam1645;
                        enumParam2 = enumParam1645;
                        enumParam = enumParam1645;
                    case PreciousLoot(enumParam1646):
                        inlineL113 = enumParam1646;
                        enumParam2 = enumParam1646;
                        enumParam = enumParam1646;
                    case Meta(enumParam1647):
                        inlineL113 = enumParam1647;
                        enumParam2 = enumParam1647;
                        enumParam = enumParam1647;
                    case Perk(enumParam1648):
                        inlineL113 = enumParam1648;
                        enumParam2 = enumParam1648;
                        enumParam = enumParam1648;
                    case Skin(enumParam1649):
                        inlineL113 = enumParam1649;
                        enumParam2 = enumParam1649;
                        enumParam = enumParam1649;
                    case Head(enumParam1650):
                        inlineL113 = enumParam1650;
                        enumParam2 = enumParam1650;
                        enumParam = enumParam1650;
                    case Aspect(enumParam1651):
                        inlineL113 = enumParam1651;
                        enumParam2 = enumParam1651;
                        enumParam = enumParam1651;
                    case BossRushStatueUnlock(enumParam1652):
                        inlineL113 = enumParam1652;
                        enumParam2 = enumParam1652;
                        enumParam = enumParam1652;
                }
                if (user4.itemMeta.addPermanentItem(enumParam)) {
                    this.inventory.add(i);
                    this._level.game.modalPause();
                    var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind36: tool.InventItemKind = i.kind;
                    switch (iKind36) {
                        case Weapon(enumParam1653):
                            inlineL113 = enumParam1653;
                            str = enumParam1653;
                            enumParam2 = enumParam1653;
                        case Active(enumParam1654):
                            inlineL113 = enumParam1654;
                            str = enumParam1654;
                            enumParam2 = enumParam1654;
                        case Talisman(enumParam1655):
                            inlineL113 = enumParam1655;
                            str = enumParam1655;
                            enumParam2 = enumParam1655;
                        case BagItem(enumParam1656):
                            inlineL113 = enumParam1656;
                            str = enumParam1656;
                            enumParam2 = enumParam1656;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam1657):
                            inlineL113 = enumParam1657;
                            str = enumParam1657;
                            enumParam2 = enumParam1657;
                        case PreciousLoot(enumParam1658):
                            inlineL113 = enumParam1658;
                            str = enumParam1658;
                            enumParam2 = enumParam1658;
                        case Meta(enumParam1659):
                            inlineL113 = enumParam1659;
                            str = enumParam1659;
                            enumParam2 = enumParam1659;
                        case Perk(enumParam1660):
                            inlineL113 = enumParam1660;
                            str = enumParam1660;
                            enumParam2 = enumParam1660;
                        case Skin(enumParam1661):
                            inlineL113 = enumParam1661;
                            str = enumParam1661;
                            enumParam2 = enumParam1661;
                        case Head(enumParam1662):
                            inlineL113 = enumParam1662;
                            str = enumParam1662;
                            enumParam2 = enumParam1662;
                        case Aspect(enumParam1663):
                            inlineL113 = enumParam1663;
                            str = enumParam1663;
                            enumParam2 = enumParam1663;
                        case BossRushStatueUnlock(enumParam1664):
                            inlineL113 = enumParam1664;
                            str = enumParam1664;
                            enumParam2 = enumParam1664;
                    }
                    new RewardPopup(dataItem12.byId.get(enumParam2), () -> this._level.game.resume());
                    var iKind37: tool.InventItemKind = i.kind;
                    switch (iKind37) {
                        case Weapon(enumParam1665):
                            str = enumParam1665;
                        case Active(enumParam1666):
                            str = enumParam1666;
                        case Talisman(enumParam1667):
                            str = enumParam1667;
                        case BagItem(enumParam1668):
                            str = enumParam1668;
                        case __D_Passive:
                            str = null;
                        case Consumable(enumParam1669):
                            str = enumParam1669;
                        case PreciousLoot(enumParam1670):
                            str = enumParam1670;
                        case Meta(enumParam1671):
                            str = enumParam1671;
                        case Perk(enumParam1672):
                            str = enumParam1672;
                        case Skin(enumParam1673):
                            str = enumParam1673;
                        case Head(enumParam1674):
                            str = enumParam1674;
                        case Aspect(enumParam1675):
                            str = enumParam1675;
                        case BossRushStatueUnlock(enumParam1676):
                            str = enumParam1676;
                    }
                    var enumParam6: String;
                    if (str == "LadderKey") {
                        var n7: Int = 0;
                        var inlineL41_3: Array<en.inter.VineLadder> = pr.Level.inlineL41(this._level.entitiesByClass, 35400);
                        while (true) {
                            if (n7 >= inlineL41_3.length) {
                                break;
                            }
                            var vl: en.inter.VineLadder = inlineL41_3[n7];
                            n7++;
                            vl.minimapTracking();
                        }
                        Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_VINE);
                    } else {
                        var iKind5: tool.InventItemKind = i.kind;
                        switch (iKind5) {
                            case Weapon(enumParam1689):
                                enumParam6 = enumParam1689;
                            case Active(enumParam1690):
                                enumParam6 = enumParam1690;
                            case Talisman(enumParam1691):
                                enumParam6 = enumParam1691;
                            case BagItem(enumParam1692):
                                enumParam6 = enumParam1692;
                            case __D_Passive:
                                enumParam6 = null;
                            case Consumable(enumParam1693):
                                enumParam6 = enumParam1693;
                            case PreciousLoot(enumParam1694):
                                enumParam6 = enumParam1694;
                            case Meta(enumParam1695):
                                enumParam6 = enumParam1695;
                            case Perk(enumParam1696):
                                enumParam6 = enumParam1696;
                            case Skin(enumParam1697):
                                enumParam6 = enumParam1697;
                            case Head(enumParam1698):
                                enumParam6 = enumParam1698;
                            case Aspect(enumParam1699):
                                enumParam6 = enumParam1699;
                            case BossRushStatueUnlock(enumParam1700):
                                enumParam6 = enumParam1700;
                        }
                        var enumParam7: String;
                        if (enumParam6 == "TeleportKey") {
                            var n8: Int = 0;
                            var inlineL41_4: Array<en.inter.RedTeleporter> = pr.Level.inlineL41(this._level.entitiesByClass, 23651);
                            while (true) {
                                if (n8 >= inlineL41_4.length) {
                                    break;
                                }
                                var rt: en.inter.RedTeleporter = inlineL41_4[n8];
                                n8++;
                                rt.minimapTracking();
                            }
                            var n9: Int = 0;
                            var inlineL41_5: Array<en.inter.npc.SewerCreature> = pr.Level.inlineL41(this._level.entitiesByClass, 24790);
                            while (true) {
                                if (n9 >= inlineL41_5.length) {
                                    break;
                                }
                                var sc: en.inter.npc.SewerCreature = inlineL41_5[n9];
                                n9++;
                                sc.updateProgress();
                            }
                            Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_TELEPORT);
                        } else {
                            var iKind6: tool.InventItemKind = i.kind;
                            switch (iKind6) {
                                case Weapon(enumParam1701):
                                    enumParam7 = enumParam1701;
                                case Active(enumParam1702):
                                    enumParam7 = enumParam1702;
                                case Talisman(enumParam1703):
                                    enumParam7 = enumParam1703;
                                case BagItem(enumParam1704):
                                    enumParam7 = enumParam1704;
                                case __D_Passive:
                                    enumParam7 = null;
                                case Consumable(enumParam1705):
                                    enumParam7 = enumParam1705;
                                case PreciousLoot(enumParam1706):
                                    enumParam7 = enumParam1706;
                                case Meta(enumParam1707):
                                    enumParam7 = enumParam1707;
                                case Perk(enumParam1708):
                                    enumParam7 = enumParam1708;
                                case Skin(enumParam1709):
                                    enumParam7 = enumParam1709;
                                case Head(enumParam1710):
                                    enumParam7 = enumParam1710;
                                case Aspect(enumParam1711):
                                    enumParam7 = enumParam1711;
                                case BossRushStatueUnlock(enumParam1712):
                                    enumParam7 = enumParam1712;
                            }
                            var enumParam9: String;
                            if (enumParam7 == "ScoringKey") {
                                Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_SCORING);
                            } else {
                                var iKind7: tool.InventItemKind = i.kind;
                                switch (iKind7) {
                                    case Weapon(enumParam1713):
                                        enumParam9 = enumParam1713;
                                    case Active(enumParam1714):
                                        enumParam9 = enumParam1714;
                                    case Talisman(enumParam1715):
                                        enumParam9 = enumParam1715;
                                    case BagItem(enumParam1716):
                                        enumParam9 = enumParam1716;
                                    case __D_Passive:
                                        enumParam9 = null;
                                    case Consumable(enumParam1717):
                                        enumParam9 = enumParam1717;
                                    case PreciousLoot(enumParam1718):
                                        enumParam9 = enumParam1718;
                                    case Meta(enumParam1719):
                                        enumParam9 = enumParam1719;
                                    case Perk(enumParam1720):
                                        enumParam9 = enumParam1720;
                                    case Skin(enumParam1721):
                                        enumParam9 = enumParam1721;
                                    case Head(enumParam1722):
                                        enumParam9 = enumParam1722;
                                    case Aspect(enumParam1723):
                                        enumParam9 = enumParam1723;
                                    case BossRushStatueUnlock(enumParam1724):
                                        enumParam9 = enumParam1724;
                                }
                                var enumParam8: String;
                                if (enumParam9 == "BreakableGroundKey") {
                                    var n10: Int = 0;
                                    var inlineL41_6: Array<en.inter.BreakableGround> = pr.Level.inlineL41(this._level.entitiesByClass, 32866);
                                    while (true) {
                                        if (n10 >= inlineL41_6.length) {
                                            break;
                                        }
                                        var bg: en.inter.BreakableGround = inlineL41_6[n10];
                                        n10++;
                                        bg.minimapTracking();
                                    }
                                    Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_BREAKGROUND);
                                } else {
                                    var iKind8: tool.InventItemKind = i.kind;
                                    switch (iKind8) {
                                        case Weapon(enumParam1725):
                                            enumParam8 = enumParam1725;
                                        case Active(enumParam1726):
                                            enumParam8 = enumParam1726;
                                        case Talisman(enumParam1727):
                                            enumParam8 = enumParam1727;
                                        case BagItem(enumParam1728):
                                            enumParam8 = enumParam1728;
                                        case __D_Passive:
                                            enumParam8 = null;
                                        case Consumable(enumParam1729):
                                            enumParam8 = enumParam1729;
                                        case PreciousLoot(enumParam1730):
                                            enumParam8 = enumParam1730;
                                        case Meta(enumParam1731):
                                            enumParam8 = enumParam1731;
                                        case Perk(enumParam1732):
                                            enumParam8 = enumParam1732;
                                        case Skin(enumParam1733):
                                            enumParam8 = enumParam1733;
                                        case Head(enumParam1734):
                                            enumParam8 = enumParam1734;
                                        case Aspect(enumParam1735):
                                            enumParam8 = enumParam1735;
                                        case BossRushStatueUnlock(enumParam1736):
                                            enumParam8 = enumParam1736;
                                    }
                                    if (enumParam8 == "WallJumpKey") {
                                        Achievements.setAchievement(EAchievement.EXPLO_GETRUNE_WALLGRAB);
                                    }
                                }
                            }
                        }
                    }
                    var iKind38: tool.InventItemKind = i.kind;
                    switch (iKind38) {
                        case Weapon(enumParam1677):
                            enumParam6 = enumParam1677;
                        case Active(enumParam1678):
                            enumParam6 = enumParam1678;
                        case Talisman(enumParam1679):
                            enumParam6 = enumParam1679;
                        case BagItem(enumParam1680):
                            enumParam6 = enumParam1680;
                        case __D_Passive:
                            enumParam6 = null;
                        case Consumable(enumParam1681):
                            enumParam6 = enumParam1681;
                        case PreciousLoot(enumParam1682):
                            enumParam6 = enumParam1682;
                        case Meta(enumParam1683):
                            enumParam6 = enumParam1683;
                        case Perk(enumParam1684):
                            enumParam6 = enumParam1684;
                        case Skin(enumParam1685):
                            enumParam6 = enumParam1685;
                        case Head(enumParam1686):
                            enumParam6 = enumParam1686;
                        case Aspect(enumParam1687):
                            enumParam6 = enumParam1687;
                        case BossRushStatueUnlock(enumParam1688):
                            enumParam6 = enumParam1688;
                    }
                    if (Cdb.itemHasTag(Data.item.byId.get(enumParam6), Cdb.BOSS_RUNE)) {
                        var user5: User;
                        if (this._level == null) {
                            user5 = null;
                        } else {
                            user5 = this._level.game.user;
                        }
                        if (user5.br_numGot() >= 1) {
                            Achievements.setAchievement(EAchievement.EXPLO_GETBOSSRUNE_FIRST);
                        }
                        var user6: User;
                        if (this._level == null) {
                            user6 = null;
                        } else {
                            user6 = this._level.game.user;
                        }
                        if (user6.br_numGot() >= 2) {
                            Achievements.setAchievement(EAchievement.EXPLO_GETBOSSRUNE_SECOND);
                        }
                        var user7: User;
                        if (this._level == null) {
                            user7 = null;
                        } else {
                            user7 = this._level.game.user;
                        }
                        if (user7.br_numGot() >= 3) {
                            Achievements.setAchievement(EAchievement.EXPLO_GETBOSSRUNE_THIRD);
                        }
                        var user8: User;
                        if (this._level == null) {
                            user8 = null;
                        } else {
                            user8 = this._level.game.user;
                        }
                        if (user8.br_numGot() >= 4) {
                            Achievements.setAchievement(EAchievement.EXPLO_GETBOSSRUNE_FOURTH);
                        }
                        var user9: User;
                        if (this._level == null) {
                            user9 = null;
                        } else {
                            user9 = this._level.game.user;
                        }
                        if (user9.br_numGot() >= 5) {
                            Achievements.setAchievement(EAchievement.EXPLO_GETBOSSRUNE_FIFTH);
                        }
                        var user10: User;
                        if (this._level == null) {
                            user10 = null;
                        } else {
                            user10 = this._level.game.user;
                        }
                        var br_numGot: Int = user10.br_numGot();
                        if (br_numGot == 1) {
                            var user11: User;
                            if (this._level == null) {
                                user11 = null;
                            } else {
                                user11 = this._level.game.user;
                            }
                            user11.story.counters.set("1BCPopUp", 1);
                        }
                    }
                } else {
                    this._level.game.log.text(Lang.t.get("Artefact meta déjà obtenu.",null), 13578292, null, null);
                }
            case Perk(_):
                this.inventory.add(i);
                this.refillAllAmmo();
                this.onEquipedItemsChange();
                this.refreshInfectionHud();
                var audioRecv1 = Audio.ME;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playUIEvent((cast loader1.loadCache("sfx/inter/pick_talisman.wav", hxd.res.Sound) : hxd.res.Sound), null);
            case Skin(_):
                throw "Cannot apply item pick effect on Skin";
            case Head(_):
                throw "Cannot apply item pick effect on Skin";
            case Aspect(_):
                this.inventory.add(i);
                this.refillAllAmmo();
                this.onEquipedItemsChange();
                this.refreshInfectionHud();
                var audioRecv = Audio.ME;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playUIEvent((cast loader.loadCache("sfx/inter/pick_talisman.wav", hxd.res.Sound) : hxd.res.Sound), null);
            case BossRushStatueUnlock(_):
                throw "Cannot apply item pick effect on Skin";
        }
        this.mainSkillsManager.onPickItem(from, i);
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (this.lastHeadPos != null) {
            var lastHeadPos: tool.FPoint = this.lastHeadPos;
            lastHeadPos.x = 0.0;
            lastHeadPos.y = 0.0;
        }
        this.onSetPosCase(this.cx, this.cy);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (this.lastHeadPos != null) {
            var lastHeadPos: tool.FPoint = this.lastHeadPos;
            lastHeadPos.x = 0.0;
            lastHeadPos.y = 0.0;
        }
    }

    public function hasWeaponEquipped(id: String): Bool {
        return this.weaponsManager.hasItemKindInMain(id);
    }

    public function hasWeaponEquippedInBackpack(id: String): Bool {
        return this.weaponsManager.hasItemKindInBackpack(id);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.heroSignals.damagedSignal.dispatch(a);
        this.cd._setF(1581252608, 0.65 * this.cd.baseFps, false);
        if (!a.hasTag(16)) {
            this.resetKillCount();
        }
        if (!a.hasTag(27)) {
            this.removeFlawlessLoot(a);
            super.removeAllAffects(132);
            this._level.game.hud.comboCount.reset();
        }
        if (a.dmgType == DamageType.Physical) {
            this.cd._setF(1256194048 | (this.dir & 2097151), 1.1 * this.cd.baseFps, false);
            this.cd._setF(1256194048 | (-this.dir & 2097151), 1.1 * this.cd.baseFps, false);
            if (this.collisionMode == CollisionMode.WallGrab) {
                this.stopClimbing();
            }
        }
        if (a.source != null && Std.is(a.source, en.LevelTrap)) {
            this._level.game.data.trapHitCount++;
        }
        var disengageRatio: Null<Float> = (cast Data.item.byId.get("P_Disengage") : Rows.ItemRow2).props.prct;
        var inf: Rows.ItemRow2;
        if (this.life > 0 && !this.destroyed && this.inventory.hasItem("P_Disengage") && !this.hasPerkCooldownFor(null, "P_Disengage")) {
                        if (super.getLifeRatio() <= cast(disengageRatio, Float)) {
                inf = Data.item.byId.get("P_Disengage");
                var value: Float;
                value = this.maxLife * cast(disengageRatio, Float);
                var value2: Float;
                                var n: Int;
                if (value > 0.0) {
                    var n2: Int;
                    n2 = Std.int(value + 0.5);
                    n = (n2 < value ? n2 + 1 : n2);
                } else {
                                        if (value < 0.0) {
                        var n3: Int;
                        n3 = Std.int(value - 0.5);
                        n = (n3 < value ? n3 + 1 : n3);
                    } else {
                        n = 0;
                    }
                }
                var curRally: Float = this.curRally;
                this.setLifeAndRally(n, Std.int((curRally > 0.0 ? curRally + 0.5 : (curRally < 0.0 ? curRally - 0.5 : 0.0))));
                this.setAffectS(28, cast(inf.props.duration, Float));
                this.setPerkCooldownS(null, "P_Disengage", 99999.0);
                this._level.game.log.text(Lang.t.get(inf.name, null), null, Assets.getItem(inf.id), null);
                this._level.fx.dust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 11548106);
                var value3: Null<Float>;
                value3 = 0.2;
                var value4: Null<Float>;
                value4 = cast 1;
                if (value4 == null) {
                    value4 = 0.1;
                }
                if (value3 == null) {
                    value3 = 0.35;
                }
                this._level.fx.customMask(3972804, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
                Boot.ME.slowMo(1.0, 0.4, true, null);
                this.hudUpdatePerkStock();
                super.removeAllAffects(90);
                var oldValue: Float;
                oldValue = this.getAffectResist(90);
                super.setAffectResist(90, 1.0);
                this.delayer.addS(null, () -> this.setAffectResist(90, oldValue), cast(inf.props.duration, Float));
            }
        }
        this.checkCursedWeaponHit(a);
        if (this.life > 0 && !this.destroyed && this.inventory.hasItem("P_DmgRevenge")) {
            inf = Data.item.byId.get("P_DmgRevenge");
            this._level.game.hero.setAffectS(57, cast(inf.props.duration, Float));
            this._level.game.hero.setAffectS(117, cast(inf.props.duration2, Float), cast 1, null);
        }
        if (this.inventory.hasEquipedAffix("Retaliation") && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) && !a.hasTag(27) && a.source.canBeHitBy(this)) {
            if (Std.int(a.finalDmg * cast((cast Data.affix.byId.get("Retaliation") : Rows.AffixRow).props.prct, Float)) > 0) {
            tool.atk.AttackUtils.hit(tool.atk.AttackUtils.createRetaliation(a), a.source);
            }
        }
        if (this._level.game.hasGameplayMod(GameplayMod.FullPoison) && a.dmgType == DamageType.Physical) {
            this.setAffectS(90, cast 2, Const.scaleMobValueToTier(((cast 3) : Float), this._level.map.mobDmgTier), null);
        }
        this.cd._setF(377487360, 0.3 * this.cd.baseFps, true);
        this.cd._unsetK(494927872);
        this.tailUpdate = function() {
        if (this.cd.fastCheck.exists(377487360) && !this.cd.fastCheck.exists(494927872)) {
            this._level.fx.tailLine(this, 16755712, 0.5 * (0.1 + 0.9 * this.cd._getRatio(377487360)), 4.0, null);
            return;
        }
    };
        if (a.source != null) {
            this.onCombatAction();
        }
        if (a.hitResult != HitResult.Critical && a.dmgType != DamageType.Poison) {
            this._level.fx.bloodHit(a, this);
        }
        if (a.source != null) {
            for (s in this.sideKicks) {
                if (Std.is(s, en.Mob)) {
                    var aRawFinalDmg: Float;
                    aRawFinalDmg = a.rawFinalDmg;
                    (cast s : en.Mob).addThreat(a.source, Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) * 0.5);
                }
            }
        }
        this.onHitGlobalShield(a);
        var value5: Float = a.finalDmg / (this.maxLife + this.bonusLife);
        var dmgRatio: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
        if (a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.BleedExplosion && a.dmgType != DamageType.Poison && a.dmgType != DamageType.DarkMatter && a.dmgType != DamageType.ElectricityOverflow && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
            if (!this.weaponsManager.hasChargingUninterruptibleWeapon()) {
                var f: Float = super.getDiminishingFactor(1, 1, 5, null);
                if (dmgRatio < 0.1) {
                    this.setAffectS(8, 0.15 * f);
                } else {
                    if (dmgRatio <= 0.25) {
                        this.setAffectS(8, 0.25 * f);
                    } else {
                        this.setAffectS(8, 0.5 * f);
                    }
                }
                this.cd._setF(1589641216, 2.0 * this.cd.baseFps, false);
            }
            if ((a.carrier != null ? a.carrier : a.source) != null && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && !a.hasTag(4)) {
                var f: Float = (a.isSuccess() ? 1.0 : 0.3);
                var carrier: Entity = (a.carrier != null ? a.carrier : a.source);
                this.bump(((carrier.cx + carrier.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1) * (0.1 + (Math.random() * 0.1 : Float)) * f, -(0.1 + Math.random() * 0.1) * f, null);
            }
        }
        this.onInvisibilityBreakingAction();
        this.damageFeedback(a, dmgRatio);
        this.updateLifeBar();
    }

    public function onHitGlobalShield(a: tool.atk.AttackData): Void {
        if (this.inventory.hasEquipedTag("Shield") && !a.hasTag(10) && a.dmgType != DamageType.DarkMatter && a.dmgType != DamageType.ElectricityOverflow && a.dmgType != DamageType.Poison && a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.BleedExplosion) {
            this.setAffectS(28, this.get_infos().props.onHitGlobalShield);
        }
    }

    public override function onAttackMissed(atk: tool.atk.AttackData): Void {
        super.onAttackMissed(atk);
        this.heroSignals.attackMissedSignal.dispatch(atk);
    }

    public function onPerfectParry(a: tool.atk.AttackData): Void {
        this.heroSignals.perfectParrySignal.dispatch(a);
    }

    public function resetKillCount(): Void {
        var n: Null<Int> = null;
        var n2: Null<Int> = null;
        var n3: Null<Int> = null;
        var n4: Null<Int> = 0;
        var n5: Null<Int> = null;
        var levelMap: level.LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag: Bool;
        if (n != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(n, Int) != 0;
        } else {
            if (n2 != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(n2, Int) != 0;
            } else {
                if (n3 != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n3, Int) != 0;
                } else {
                    if (n4 != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(n4, Int) != 0;
                    } else {
                        flag = n5 == null || infosFlagsProps.visualFlags & 1 << cast(n5, Int) != 0;
                    }
                }
            }
        }
        if (flag) {
            this._level.game.data.killCount = this._level.game.data.maxKillCount = -99999;
        } else {
            this._level.game.data.killCount = 0;
        }
        var gameHud: ui.HUD = this._level.game.hud;
        var killCount: Int = this._level.game.data.killCount;
        if (gameHud.game.data.maxKillCount >= Std.int(Std.int((60 : Float)))) {
            gameHud.killCount.setIcon(Assets.fx.getTile("iconPerfect60"));
            gameHud.killCount.onResize();
        } else {
            if (gameHud.game.data.maxKillCount >= Std.int(Std.int((60 : Float)) * 0.5)) {
                gameHud.killCount.setIcon(Assets.fx.getTile("iconPerfect30"));
                gameHud.killCount.onResize();
            }
        }
        if (killCount < 0) {
            killCount = 0;
        }
        gameHud.killCount.setValue(killCount, true);
    }

    public function removeFlawlessLoot(a: tool.atk.AttackData): Void {
        if (a.source != null && Std.is(a.source, en.Mob)) {
            (cast a.source : en.Mob).removeFlawlessLoots();
            if (this._level.game.isBossRush()) {
                this._level.game.bossRush.bossHitHero();
            }
        }
        var noDamageDuringBossBattle: Bool = cast(this.noDamageDuringBossBattle, Bool);
        if (noDamageDuringBossBattle) {
            this.noDamageDuringBossBattle = false;
            for (boss in (cast pr.Level.inlineL41(this._level.entitiesByClass, 44161) : Array<en.mob.Boss>)) {
                boss.removeFlawlessLoots();
            }
        }
    }

    public function checkCursedWeaponHit(a: tool.atk.AttackData): Void {
        if (a.isSuccess() && a.dmgType != DamageType.DarkMatter && !a.hasTag(11)) {
            if (this.affects[32].length > 0 || this.hasWeaponEquipped("EvilSword") || this.hasWeaponEquippedInBackpack("EvilSword")) {
                if (this._level.game.data.cgData != null && this._level.game.data.cgData.curseHitOnePercent && this.oldLife >= this.maxLife * 0.25 && !this.cd._hasSetF(765460480, (cast 45) * this.cd.baseFps, false)) {
                    this.life = 1;
                    this.oneHitProtectionTrigger();
                    return;
                }
                if (this.inventory.hasItem("P_DamnedVigor")) {
                    if (this.cd.fastCheck.exists(1583349760)) {
                        return;
                    }
                    if (!this.hasPerkCooldownFor(null, "P_DamnedVigor")) {
                        this.applyDamnedVigorEffect();
                        return;
                    }
                }
                if (!this.checkContinueMode(a)) {
                    if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
                        this.kill();
                    } else {
                        this.deathRespawn();
                    }
                }
                return;
            }
        }
    }

    public function damageFeedback(a: tool.atk.AttackData, dmgRatio: Float): Void {
#if deadcells_windows
        pr.ChromaEffectPlayer.instance().play(chroma.effects.ChromaEffectList.hitEffect);
#end
        if (a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.BleedExplosion && a.dmgType != DamageType.Poison && a.dmgType != DamageType.DarkMatter && a.dmgType != DamageType.ElectricityOverflow) {
            var controller: tool.Controller.ControllerAccess = this.controller;
            if (controller.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && controller.parent.gc != null) {
                var value: Float;
                value = dmgRatio * 4.0;
                var value2: Float;
                value2 = dmgRatio * 2.0;
                controller.parent.gc.rumble((value < 0.2 ? 0.2 : (value > 1.0 ? 1.0 : value)), (value2 < 0.15 ? 0.15 : value2));
            }
        }
        if (a.dmgType != DamageType.Fire && a.dmgType != DamageType.Bleed && a.dmgType != DamageType.BleedExplosion && a.dmgType != DamageType.Poison && a.dmgType != DamageType.DarkMatter && a.dmgType != DamageType.ElectricityOverflow) {
            var value3: Null<Float> = 0.15 + dmgRatio * 0.7;
            var value4: Null<Float> = 0.1 + dmgRatio * 0.35;
            if (value4 == null) {
                value4 = 0.1;
            }
            if (value3 == null) {
                value3 = 0.35;
            }
            this._level.fx.customMask(16711680, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
        }
        if (dmgRatio >= 0.3) {
            Boot.ME.slowMo(0.3, 0.35, true, null);
        }
        if (a.hitResult != HitResult.Partial) {
            var baseSnd: hxd.res.Sound = this.getHitSound();
            var enumIndex: Int = Type.enumIndex(a.dmgType);
            var typeSnd: hxd.res.Sound;
            switch (enumIndex) {
                case 2, 11:
                    typeSnd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/hit_blood.wav", hxd.res.Sound); }) : hxd.res.Sound);
                case 3:
                    typeSnd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/hit_blood.wav", hxd.res.Sound); }) : hxd.res.Sound);
                case 5:
                    typeSnd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/hit_fire.wav", hxd.res.Sound); }) : hxd.res.Sound);
                case 7:
                    typeSnd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/hit_blood.wav", hxd.res.Sound); }) : hxd.res.Sound);
                case 8:
                    baseSnd = null;
                    typeSnd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/hit_darkMatter.wav", hxd.res.Sound); }) : hxd.res.Sound);
                default:
                    typeSnd = null;
            }
            var baseVolume: Float = 1.0;
            if (typeSnd != null) {
                this._level.lAudio.playEvent(typeSnd, 0.75, null, null);
                baseVolume = 0.25;
            }
            if (baseSnd != null) {
                this._level.lAudio.playEvent(baseSnd, baseVolume, null, null);
            }
        }
    }

    public function getHitSound(): hxd.res.Sound {
        if (this.customHitSound != null && this.customHitSound.length > 0) {
            return this.customHitSound[Std.random(this.customHitSound.length - 1 + 1)];
        }
        return hxd.Res.load(this.get_infos().sounds.dmg).toSound();
    }

    public function tryToPlayAtkSound(chance: Float = 0.3, baseVolume: Float = 1.0): Void {
        if (chance >= Math.random() && this.customAtkSound != null && this.customAtkSound.length > 0) {
            var n = this.customAtkSound.length - 1 + 1;
            this._level.lAudio.playEvent(this.customAtkSound[Std.random(n)], baseVolume, null, null);
        }
    }

    public function updateLifeBar(): Void {
        var lifeBar: LifeBar = HUD.ME.heroLifeBar;
        var rv: Float = this.curRally - this.life;
        if (rv < 0.0) {
            rv = 0.0;
        }
        var maxLife: Float = this.maxLife;
        if (lifeBar.curState.maxLife != maxLife) {
            lifeBar.curState.maxLife = maxLife;
            lifeBar.updateContent();
        }
        var life: Float = this.life;
        if (lifeBar.curState.life != life) {
            var oldStateLife: Float = lifeBar.oldState.life;
            var value: Float = (lifeBar.curState.life - oldStateLife) * lifeBar.stateFade + oldStateLife;
            lifeBar.curState.life = life;
            lifeBar.updateContent();
            if (!lifeBar.isInit) {
                var oldStateLife2: Float;
                oldStateLife2 = lifeBar.oldState.life;
                if (value < (lifeBar.curState.life - oldStateLife2) * lifeBar.stateFade + oldStateLife2) {
                    var oldStateLife3: Float;
                    oldStateLife3 = lifeBar.oldState.life;
                    lifeBar.onHeal(value, (lifeBar.curState.life - oldStateLife3) * lifeBar.stateFade + oldStateLife3);
                }
                var oldStateLife4: Float;
                oldStateLife4 = lifeBar.oldState.life;
                if ((lifeBar.curState.life - oldStateLife4) * lifeBar.stateFade + oldStateLife4 < value) {
                    var oldStateLife5: Float;
                    oldStateLife5 = lifeBar.oldState.life;
                    lifeBar.onDamage(value, (lifeBar.curState.life - oldStateLife5) * lifeBar.stateFade + oldStateLife5);
                }
            }
        }
        if (lifeBar.curState.recover != rv) {
            lifeBar.curState.recover = rv;
            lifeBar.updateContent();
        }
        var bonusLife: Float = this.bonusLife;
        if (lifeBar.curState.bonusLife != bonusLife) {
            var oldStateBonusLife: Float = lifeBar.oldState.bonusLife;
            var value2: Float = (lifeBar.curState.bonusLife - oldStateBonusLife) * lifeBar.stateFade + oldStateBonusLife;
            lifeBar.curState.bonusLife = bonusLife;
            lifeBar.updateContent();
            var flag: Bool;
            if (!lifeBar.isInit) {
                var oldStateBonusLife2: Float;
                oldStateBonusLife2 = lifeBar.oldState.bonusLife;
                flag = (lifeBar.curState.bonusLife - oldStateBonusLife2) * lifeBar.stateFade + oldStateBonusLife2 < value2;
            } else {
                flag = false;
            }
            if (flag) {
                var oldStateBonusLife3: Float;
                oldStateBonusLife3 = lifeBar.oldState.bonusLife;
                lifeBar.onDamageBonus(value2, (lifeBar.curState.bonusLife - oldStateBonusLife3) * lifeBar.stateFade + oldStateBonusLife3);
            }
        }
    }

    public function reduceCurse(n: Int): Void {
        if (this.curseCounter <= 0) {
            return;
        }
        var n2: Int = this.curseCounter - n;
        this.curseCounter = (n2 < 0 ? 0 : n2);
        if (this.curseCounter > 0) {
            if (this.curseLabel == null) {
                this.curseLabel = new LightTip(this, Direction.Up);
            }
            this.curseLabel.clear();
            this.curseLabel.addText(Lang.t.untranslated(Std.string(this.curseCounter) + "{iconCursed@img}"), null);
        } else {
            if (this.curseLabel != null) {
                this.curseLabel.destroyed = true;
            }
            this.curseLabel = null;
        }
        if (this.curseCounter <= 0) {
            this.curseCounter = 0;
            this.endCurse();
        }
    }

    public function curse(count: Int, reason: String, hidePopup: Bool = false, useAltSound: Bool = false): Void {
        if (count <= 0) {
            return;
        }
        if (this.inventory.hasItem("P_Curse")) {
            var propsPrct2: Float = cast((cast Data.item.byId.get("P_Curse") : Rows.ItemRow2).props.prct2, Float);
            var value: Float = count * (1.0 + propsPrct2);
            if (value > 0.0) {
                var n: Int;
                n = Std.int(value + 0.5);
                count = (n < value ? n + 1 : n);
            } else {
                if (value < 0.0) {
                    var n2: Int;
                    n2 = Std.int(value - 0.5);
                    count = (n2 < value ? n2 + 1 : n2);
                } else {
                    count = 0;
                }
            }
        }
        if (this.inventory.hasItem("P_EasierCurse")) {
            var propsPrct: Float = cast((cast Data.item.byId.get("P_EasierCurse") : Rows.ItemRow2).props.prct, Float);
            var value2: Float = count * propsPrct;
            if (value2 > 0.0) {
                var n3: Int;
                n3 = Std.int(value2 + 0.5);
                count = (n3 < value2 ? n3 + 1 : n3);
            } else {
                if (value2 < 0.0) {
                    var n4: Int;
                    n4 = Std.int(value2 - 0.5);
                    count = (n4 < value2 ? n4 + 1 : n4);
                } else {
                    count = 0;
                }
            }
        }
        this.curseCounter += count;
        this.displayCursePopup(count, reason, hidePopup);
        if (useAltSound) {
            Audio.ME.playJingle(GetAudio.inlineL62(Audio.a, "U35_WeaponCurse", SoundType.GpFeedback));
        } else {
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/curse_pop2.wav", hxd.res.Sound) : hxd.res.Sound));
        }
        this.setAffectS(32, 99999.0);
        if (this.curseCounter > 0) {
            if (this.curseLabel == null) {
                this.curseLabel = new LightTip(this, Direction.Up);
            }
            this.curseLabel.clear();
            this.curseLabel.addText(Lang.t.untranslated(Std.string(this.curseCounter) + "{iconCursed@img}"), null);
        } else {
            if (this.curseLabel != null) {
                this.curseLabel.destroyed = true;
            }
            this.curseLabel = null;
        }
        if (this.curCurseMaxReached < this.curseCounter) {
            this.curCurseMaxReached = this.curseCounter;
        }
    }

    public function displayCursePopup(count: Int, reason: String, hidePopup: Bool = false): Void {
        if (!Main.ME.options.hideCursePopup && !hidePopup) {
            var e: ModalPopUp = new ModalPopUp(5179136);
            if (reason == null) {
                e.text(Lang.t.get("Vous avez offensé les Dieux !",null), 16760576, true);
            } else {
                e.text(reason, 16760576, true);
            }
            e.icon(Assets.ui.getTile("iconCursed18"));
            e.text(Lang.t.get("Un seul coup reçu... et vous êtes MORT. Eliminez ::n:: ennemis pour lever cette malédiction.",{ _n: count }), null, true);
            if (this._level.game.isScoring()) {
                e.text(Lang.t.get("Une fois levée, vous gagnerez 25 points supplémentaires !",null), 16760576);
                var gameScoring: ScoringMode;
                gameScoring = this._level.game.scoring;
                gameScoring.curseMult++;
            }
        }
    }

    public function endCurse(): Void {
        var healAmount: Int;
        var pct: Float;
        var value: Float;
        var value2: Float;
        this._level.game.log.text(this._level.game.isScoring() ? Lang.t.get("Malédiction levée (::pts:: points !)",{ _pts: Std.int(cast 25) }) : Lang.t.get("Malédiction levée.",null), null, null, null);
        if (this.cd.fastCheck.exists(681574400)) {
            Audio.ME.playJingle(GetAudio.inlineL62(Audio.a, "U35_CurseEnd", SoundType.GpFeedback));
        } else {
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/curse_end.wav", hxd.res.Sound) : hxd.res.Sound));
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(681574400, 15.0 * this.cd.baseFps, false);
        super.removeAllAffects(32);
        Achievements.setAchievement(EAchievement.FEAT_SURVIVE_CURSE);
        var userStats: UserStats = (this._level == null ? null : this._level.game.user).userStats;
        userStats.set_curseSurvived(userStats.curseSurvived + 1);
        if (this._level.game.isScoring()) {
            this._level.game.addScore(this, Std.int(cast 25) * this._level.game.scoring.curseMult);
            this._level.game.scoring.curseMult = 0;
        }
        if (this.inventory.hasItem("P_Curse")) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_Curse");
            if (this.curCurseMaxReached >= cast(inf.props.min, Float)) {
                value2 = (this.curCurseMaxReached + 1 - (Std.int(cast(inf.props.min, Float)) : Int)) / ((Std.int(cast(inf.props.max, Float)) : Int) - (Std.int(cast(inf.props.min, Float)) : Int));
                pct = value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2);
                value = pct * this.maxLife;
                healAmount = Std.int(value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0));
                new pow.Heal(this, healAmount, inf.props.effectCharge, null);
            }
        }
        this.curCurseMaxReached = 0;
}

    public function oneHitProtectionTrigger(): Void {
        var e: tool.Team.TeamIterator;
        var e2: Entity;
        var value: Float;
        var value2: Float;
        Boot.ME.slowMo(1.0, 0.4, true, null);
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            e2 = e.next();
            if (e2 == null) {
                value = 99999.0;
            } else {
                if (e2 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float = this.cx + this.xr - (e2.cx + e2.xr);
                    var value4: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e2.cy + e2.yr - 0.020833333333333332 * e2.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value <= 9.0) {
                e2.bump((e2 == null ? this.dir : ((e2.cx + e2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * (0.6 + Math.random() * 0.20000000000000007), -(0.2 + Math.random() * 0.09999999999999998), null);
                e2.setAffectS(8, 0.5 + Math.random() * 0.5);
            }
        }
        this.setAffectS(28, 0.4);
    }

    public function applyDamnedVigorEffect(): Void {
        var inf: Rows.ItemRow2 = Data.item.byId.get("P_DamnedVigor");
        this.life = 1;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(671088640, cast(inf.props.duration, Float) * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(1583349760, 0.1 * this.cd.baseFps, false);
        this.setPerkCooldownS(null, "P_DamnedVigor", 99999.0);
        this._level.game.log.text(Lang.t.get(inf.name, null), null, Assets.getItem(inf.id), null);
        Audio.ME.fadeModalEffect(1.0);
        this._level.lAudio.playEvent(GetAudio.inlineL62(Audio.a, "damned_vigor_trigger", SoundType.GpFeedback), null, null, null);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        if (a.dmgType == DamageType.Poison) {
            this.life = 1;
            super.removeAllAffects(90);
            if (prevLife != 1.0) {
                return !(this.affects[32].length > 0 || this.hasWeaponEquipped("EvilSword") || this.hasWeaponEquippedInBackpack("EvilSword"));
            }
            return true;
        }
        if (this.inventory.hasItem("ASP_Berzerker") && this.curRally >= 2.0 && this.curRally > this.life) {
            this.life = 1;
            return true;
        }
        if (this.affects[32].length <= 0 && !this.hasWeaponEquipped("EvilSword") && !this.hasWeaponEquippedInBackpack("EvilSword") || this.inventory.hasItem("ASP_Damned")) {
            if (this.inventory.hasItem("P_Disengage") && !this.hasPerkCooldownFor(null, "P_Disengage")) {
                this.life = 1;
                return true;
            }
            var flag: Bool;
            if (prevLife >= this.maxLife * 0.25 || this.cd.fastCheck.exists(-1759510528)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value: Float;
                value = 45 * this.cd.baseFps;
                var flag2: Bool;
                if (cd2.fastCheck.exists(765460480)) {
                    flag2 = true;
                } else {
                    cd2._setF(765460480, value, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag && (this._level.game.data.cgData == null || !this._level.game.data.cgData.oneShotProtectionDisabled)) {
                this.life = 1;
                this.oneHitProtectionTrigger();
                return true;
            }
            if (this.tryToApplyYoloPerk()) {
                return true;
            }
        }
        var flag3: Bool;
        if (this.cd.fastCheck.exists(1063256064) && this._level.boss != null) {
            var boss: en.mob.Boss = this._level.boss;
            flag3 = boss.life > 0 && !boss.destroyed;
        } else {
            flag3 = false;
        }
        if (flag3 && Std.is(this._level.boss, en.mob.boss.Queen)) {
            if (this._level.boss.getLifeRatio() > this._level.boss.getLifeRatioForStep(3)) {
                this.life = 1;
                this.clearFocus();
                super.cleanDOT();
                super.removeAllAffects(28);
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(767557632, 1.0, false);
                var heroDeathChannel: hxd.snd.Channel;
                heroDeathChannel = Audio.ME.playUIEvent(hxd.Res.load(this.get_infos().sounds.death).toSound(), null);
                new cine.FakeHeroDeath(this, (cast this._level.boss : en.mob.boss.Queen), this.cd.fastCheck.exists(264241152), this._level.boss.getOldSkillInfos("grabHero"), heroDeathChannel);
                HUD.ME.hide(null);
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4._unsetK(1063256064);
                return true;
            }
        }
        if (this.inventory.hasItem("P_DamnedVigor")) {
            if (!this.hasPerkCooldownFor(null, "P_DamnedVigor")) {
                this.applyDamnedVigorEffect();
                return true;
            }
            if (this.cd.fastCheck.exists(1583349760)) {
                this.life = 1;
                return true;
            }
        }
        if (this.checkContinueMode(a)) {
            return true;
        }
        if (this._level.game.isTraining() || this._level.game.isBossRush()) {
            this.deathRespawn();
            return true;
        }
        return super.tryToPreventDeath(a, prevLife);
    }

    public function deathRespawn(): Void {
        if (this.cd.fastCheck.exists(264241152)) {
            this.respawnOnLastStable(false, 0.0);
            this.spr.get_anim().stopWithStateAnims();
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(767557632, 1.0, false);
        }
        this.life = 1;
        this.clearFocus();
        super.cleanDOT();
        super.removeAllAffects(28);
        super.removeAllAffects(44);
        this.setHeadMode(tool.HeadMode.Normal, 99999.0, null);
        new cine.HeroDeathRespawn(this);
        var audioRecv = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playUIEvent((cast loader.loadCache("sfx/hero/hero_die.wav", hxd.res.Sound) : hxd.res.Sound), null);
        HUD.ME.hide(null);
    }

    public function checkContinueMode(a: tool.atk.AttackData): Bool {
        if (this._level.game != null && this._level.game.isBossRush()) {
            return false;
        }
        if (this.checkLifeRemaining()) {
            this.onHeroDie();
            this.life = 0;
            this.clearFocus();
            super.cleanDOT();
            super.removeAllAffects(28);
            a.addTag(11);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(767557632, 99999.0, false);
        } else {
            return false;
        }
        this.onDieDone = true;
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(671088640);
        new HeroDeathContinue(this, this.cd.fastCheck.exists(264241152));
        HUD.ME.hide(null);
        return true;
    }

    public function checkLifeRemaining(): Bool {
        if (this._level.game.isTraining() || !Main.ME.options.assistMode.continueEnabled) {
            return false;
        }
        var assistModeGameContinue: Int = Main.ME.options.assistMode.gameContinue;
        switch (assistModeGameContinue) {
            case 0:
                return false;
            case 1:
                return this._level.game.data.continueCount < 1;
            case 2:
                return this._level.game.data.continueCount < 3;
            case 3:
                return this._level.game.data.continueCount < 7;
            case 4:
                return true;
            default:
                return false;
        }
    }

    public function tryToApplyYoloPerk(): Bool {
        var item: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var fn: ((Int, Int) -> Bool);
        for (i in this.inventory.items) {
            var iKind: tool.InventItemKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam1014):
                    enumParam = enumParam1014;
                case Active(enumParam1015):
                    enumParam = enumParam1015;
                case Talisman(enumParam1016):
                    enumParam = enumParam1016;
                case BagItem(enumParam1017):
                    enumParam = enumParam1017;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1018):
                    enumParam = enumParam1018;
                case PreciousLoot(enumParam1019):
                    enumParam = enumParam1019;
                case Meta(enumParam1020):
                    enumParam = enumParam1020;
                case Perk(enumParam1021):
                    enumParam = enumParam1021;
                case Skin(enumParam1022):
                    enumParam = enumParam1022;
                case Head(enumParam1023):
                    enumParam = enumParam1023;
                case Aspect(enumParam1024):
                    enumParam = enumParam1024;
                case BossRushStatueUnlock(enumParam1025):
                    enumParam = enumParam1025;
            }
            var str:String;
            if (enumParam == "P_Yolo") {
                var maxLife: Int = this.maxLife;
                var str2: String;
                if (i._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var iKind2: tool.InventItemKind = i.kind;
                    switch (iKind2) {
                        case Weapon(var142):
                            str = var142;
                            str2 = var142;
                        case Active(var143):
                            str = var143;
                            str2 = var143;
                        case Talisman(var144):
                            str = var144;
                            str2 = var144;
                        case BagItem(var145):
                            str = var145;
                            str2 = var145;
                        case __D_Passive:
                            str = null;
                        case Consumable(var147):
                            str = var147;
                            str2 = var147;
                        case PreciousLoot(var148):
                            str = var148;
                            str2 = var148;
                        case Meta(var149):
                            str = var149;
                            str2 = var149;
                        case Perk(var150):
                            str = var150;
                            str2 = var150;
                        case Skin(var151):
                            str = var151;
                            str2 = var151;
                        case Head(var152):
                            str = var152;
                            str2 = var152;
                        case Aspect(var153):
                            str = var153;
                            str2 = var153;
                        case BossRushStatueUnlock(var154):
                            str = var154;
                            str2 = var154;
                    }
                    i._itemData = dataItem.byId.get(str);
                }
                this.life = Std.int(maxLife * cast(i._itemData.props.prct, Float));
                this.updateLifeBar();
                this.setAffectS(28, 3.0);
                super.removeAllAffects(90);
                super.removeAllAffects(89);
                super.removeAllAffects(88);
                super.removeAllAffects(91);
            this.cd._setF(-1761607680, 0.3 * this.cd.baseFps, false);
                this.setInfection(0.0, true);
                this.setAffectS(8, 1.0);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e: Entity = e.next();
                var value:Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            var rpHalf = 0.020833333333333332;
                            var value3 = this.cx + this.xr - (e.cx + e.xr);
                            var rpY = this.cy + this.yr - rpHalf * this.hei - (e.cy + e.yr - rpHalf * e.hei);
                            value2 = value3 * value3 + rpY * rpY;
                        }
                        value = Math.sqrt(value2);
                    }
                var hasLevels:Bool;
                    if (value <= 9.0) {
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var tr0_var13: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = this._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            hasLevels = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = tr0_rtOwner0._level.map;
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
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = tr0_rtOwner0._level.map;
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
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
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
                                    hasLevels = false;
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
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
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
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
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
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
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
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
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
                                    hasLevels = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    hasLevels = false;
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
                                    hasLevels = tr0_var626;
                                }
                            }
                        }
                    } else {
                        hasLevels = false;
                    }
                    if (hasLevels) {
                        e.setAffectS(23, 3.0 + Math.random() * 2.0);
                    }
                }
                var fromItem: tool.InventItem = tool.InventItem.fromItem("P_YoloDepleted", null);
                this.transformInventoryPerk(i, fromItem);
                var gameLog: LogManager = this._level.game.log;
                var rpShort = false;
                var iKind3: tool.InventItemKind = i.kind;
                switch (iKind3) {
                    case Weapon(_):
                        var onlyName: String = i.getOnlyName(rpShort);
                        var hasLevels = i.hasLevels();
                        var str3: String;
                        if (hasLevels) {
    str2 = " ";
                            str3 = (str2 : LocaleString).add(i.getNameSuffix());
                        } else {
    str2 = "";
                            str3 = str2;
                        }
                        str2 = (onlyName : LocaleString).add(str3);
                    case Active(_):
                        var onlyName2: String = i.getOnlyName(rpShort);
                        var hasLevels5 = i.hasLevels();
                        var rpSpace: String;
                        if (hasLevels5) {
    var rpSpace537 = " ";
                            rpSpace = (rpSpace537 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace537 = "";
                            rpSpace = rpSpace537;
                        }
                        str2 = (onlyName2 : LocaleString).add(rpSpace);
                    case Talisman(_):
                        var onlyName3: String = i.getOnlyName(rpShort);
                        var hasLevels6 = i.hasLevels();
                        var rpSpace2: String;
                        if (hasLevels6) {
    var rpSpace548 = " ";
                            rpSpace2 = (rpSpace548 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace548 = "";
                            rpSpace2 = rpSpace548;
                        }
                        str2 = (onlyName3 : LocaleString).add(rpSpace2);
                    case BagItem(_):
                        var onlyName4: String = i.getOnlyName(rpShort);
                        var hasLevels7 = i.hasLevels();
                        var rpSpace3: String;
                        if (hasLevels7) {
    var rpSpace559 = " ";
                            rpSpace3 = (rpSpace559 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace559 = "";
                            rpSpace3 = rpSpace559;
                        }
                        str2 = (onlyName4 : LocaleString).add(rpSpace3);
                    case __D_Passive:
                        str2 = "";
                    case Consumable(_):
                        var onlyName5: String = i.getOnlyName(rpShort);
                        var hasLevels8 = i.hasLevels();
                        var rpSpace4: String;
                        if (hasLevels8) {
    var rpSpace572 = " ";
                            rpSpace4 = (rpSpace572 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace572 = "";
                            rpSpace4 = rpSpace572;
                        }
                        str2 = (onlyName5 : LocaleString).add(rpSpace4);
                    case PreciousLoot(_):
                        var onlyName6: String = i.getOnlyName(rpShort);
                        var hasLevels9 = i.hasLevels();
                        var rpSpace5: String;
                        if (hasLevels9) {
    var rpSpace583 = " ";
                            rpSpace5 = (rpSpace583 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace583 = "";
                            rpSpace5 = rpSpace583;
                        }
                        str2 = (onlyName6 : LocaleString).add(rpSpace5);
                    case Meta(_):
                        var onlyName7: String = i.getOnlyName(rpShort);
                        var hasLevels10 = i.hasLevels();
                        var rpSpace6: String;
                        if (hasLevels10) {
    var rpSpace594 = " ";
                            rpSpace6 = (rpSpace594 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace594 = "";
                            rpSpace6 = rpSpace594;
                        }
                        str2 = (onlyName7 : LocaleString).add(rpSpace6);
                    case Perk(_):
                        var onlyName8: String = i.getOnlyName(rpShort);
                        var hasLevels11 = i.hasLevels();
                        var rpSpace7: String;
                        if (hasLevels11) {
    var rpSpace605 = " ";
                            rpSpace7 = (rpSpace605 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace605 = "";
                            rpSpace7 = rpSpace605;
                        }
                        str2 = (onlyName8 : LocaleString).add(rpSpace7);
                    case Skin(_):
                        var onlyName9: String = i.getOnlyName(rpShort);
                        var hasLevels12 = i.hasLevels();
                        var rpSpace8: String;
                        if (hasLevels12) {
    var rpSpace616 = " ";
                            rpSpace8 = (rpSpace616 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace616 = "";
                            rpSpace8 = rpSpace616;
                        }
                        str2 = (onlyName9 : LocaleString).add(rpSpace8);
                    case Head(_):
                        var onlyName10: String = i.getOnlyName(rpShort);
                        var hasLevels2: Bool = i.hasLevels();
                        var rpSpace9: String;
                        if (hasLevels2) {
    var rpSpace627 = " ";
                            rpSpace9 = (rpSpace627 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace627 = "";
                            rpSpace9 = rpSpace627;
                        }
                        str2 = (onlyName10 : LocaleString).add(rpSpace9);
                    case Aspect(_):
                        var onlyName11: String = i.getOnlyName(rpShort);
                        var hasLevels3: Bool = i.hasLevels();
                        var rpSpace10: String;
                        if (hasLevels3) {
    var rpSpace638 = " ";
                            rpSpace10 = (rpSpace638 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace638 = "";
                            rpSpace10 = rpSpace638;
                        }
                        str2 = (onlyName11 : LocaleString).add(rpSpace10);
                    case BossRushStatueUnlock(_):
                        var onlyName12: String = i.getOnlyName(rpShort);
                        var hasLevels4: Bool = i.hasLevels();
                        var rpSpace11: String;
                        if (hasLevels4) {
    var rpSpace649 = " ";
                            rpSpace11 = (rpSpace649 : LocaleString).add(i.getNameSuffix());
                        } else {
    var rpSpace649 = "";
                            rpSpace11 = rpSpace649;
                        }
                        str2 = (onlyName12 : LocaleString).add(rpSpace11);
                }
                gameLog.textWithTitle(str2, Lang.t.get("Mort évitée !",null), null, Assets.gameElements.getTile("affectCurse"));
                this._level.fx.yolo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                this._level.fx.dust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 11548106);
                var value4: Null<Float> = 0.3;
                var value5: Null<Float> = (2 : Int);
                if (value5 == null) {
                    value5 = 0.1;
                }
                if (value4 == null) {
                    value4 = 0.35;
                }
                var fx4: Fx = this._level.fx;
                fx4.customMask(8925391, cast(value4, Float), 0.04, cast(value5, Float), cast(value5, Float) * 1.5, null);
                Boot.ME.slowMo(1.0, 0.4, true, null);
                var total: Int = this.cells;
                var cells: Int = this.cells;
                var ncells: Int = (cells > 75 ? 75 : cells);
                for (i in 0...ncells) {
                    if (!(total > 0)) {
                        break;
                    }
                    var val: Int = Math.ceil(total / (ncells - i));
                    if (total < val) {
                        val = total;
                    }
                    total -= val;
                    var e: en.loot.GenericCell = new en.loot.GenericCell(this._level, this.cx, this.cy, false, 0.5 + Math.random() * 0.5, null);
                    e.init();
                    e.isAlwaysUpdated = true;
                    e.disableStats = true;
                    e.value = val;
                    e.dx = -0.9 + 1.8 * i / this.cells + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    e.dy = -(0.2 + Math.random() * 0.39999999999999997);
                }
                this.cells = 0;
                this.hudSetCells(this.cells);
                var me: Audio = Audio.ME;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                me.playJingle((cast loader.loadCache("sfx/gpfeedback/perc_yolo.wav", hxd.res.Sound) : hxd.res.Sound));
                var featKillyourselfNope: EAchievement = EAchievement.FEAT_KILLYOURSELF_NOPE;
                Achievements.setAchievement(featKillyourselfNope);
                return true;
            }
        }
        return false;
    }

    public function tryToApplyWishesPerk(itemToLeg: tool.InventItem): Void {
        var legendaryForm: Rows.ItemRow2;
        var item2: Rows.ItemRow2;
        var itemData: Rows.ItemRow2;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        for (item in this.inventory.items) {
            var itemKind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (itemKind) {
                case Weapon(enumParam363):
                    enumParam = enumParam363;
                case Active(enumParam364):
                    enumParam = enumParam364;
                case Talisman(enumParam365):
                    enumParam = enumParam365;
                case BagItem(enumParam366):
                    enumParam = enumParam366;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam367):
                    enumParam = enumParam367;
                case PreciousLoot(enumParam368):
                    enumParam = enumParam368;
                case Meta(enumParam369):
                    enumParam = enumParam369;
                case Perk(enumParam370):
                    enumParam = enumParam370;
                case Skin(enumParam371):
                    enumParam = enumParam371;
                case Head(enumParam372):
                    enumParam = enumParam372;
                case Aspect(enumParam373):
                    enumParam = enumParam373;
                case BossRushStatueUnlock(enumParam374):
                    enumParam = enumParam374;
            }

            var ctlValue2: String = "P_Wishes";
            if (enumParam == ctlValue2) {
                if (itemToLeg._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemToLegKind: tool.InventItemKind = itemToLeg.kind;
                    switch (itemToLegKind) {
                        case Weapon(var105):
                            var ctlValue = var105;
                            ctlValue2 = ctlValue;
                        case Active(var106):
                            var ctlValue = var106;
                            ctlValue2 = ctlValue;
                        case Talisman(var107):
                            var ctlValue = var107;
                            ctlValue2 = ctlValue;
                        case BagItem(var108):
                            var ctlValue = var108;
                            ctlValue2 = ctlValue;
                        case __D_Passive:
                            ctlValue2 = null;
                        case Consumable(var110):
                            var ctlValue = var110;
                            ctlValue2 = ctlValue;
                        case PreciousLoot(var111):
                            var ctlValue = var111;
                            ctlValue2 = ctlValue;
                        case Meta(var112):
                            var ctlValue = var112;
                            ctlValue2 = ctlValue;
                        case Perk(var113):
                            var ctlValue = var113;
                            ctlValue2 = ctlValue;
                        case Skin(var114):
                            var ctlValue = var114;
                            ctlValue2 = ctlValue;
                        case Head(var115):
                            var ctlValue = var115;
                            ctlValue2 = ctlValue;
                        case Aspect(var116):
                            var ctlValue = var116;
                            ctlValue2 = ctlValue;
                        case BossRushStatueUnlock(var117):
                            var ctlValue = var117;
                            ctlValue2 = ctlValue;
                    }
                    itemToLeg._itemData = dataItem.byId.get(ctlValue2);
                }
                legendaryForm = (cast ((cast itemToLeg._itemData.commonProps : Data.Item_commonProps).legendaryForm));
                if (legendaryForm != null) {
                    if (itemToLeg._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var itemToLegKind2: tool.InventItemKind = itemToLeg.kind;
                        switch (itemToLegKind2) {
                            case Weapon(var127):
                                var ctlValue = var127;
                                ctlValue2 = ctlValue;
                            case Active(var128):
                                var ctlValue = var128;
                                ctlValue2 = ctlValue;
                            case Talisman(var129):
                                var ctlValue = var129;
                                ctlValue2 = ctlValue;
                            case BagItem(var130):
                                var ctlValue = var130;
                                ctlValue2 = ctlValue;
                            case __D_Passive:
                                ctlValue2 = null;
                            case Consumable(var132):
                                var ctlValue = var132;
                                ctlValue2 = ctlValue;
                            case PreciousLoot(var133):
                                var ctlValue = var133;
                                ctlValue2 = ctlValue;
                            case Meta(var134):
                                var ctlValue = var134;
                                ctlValue2 = ctlValue;
                            case Perk(var135):
                                var ctlValue = var135;
                                ctlValue2 = ctlValue;
                            case Skin(var136):
                                var ctlValue = var136;
                                ctlValue2 = ctlValue;
                            case Head(var137):
                                var ctlValue = var137;
                                ctlValue2 = ctlValue;
                            case Aspect(var138):
                                var ctlValue = var138;
                                ctlValue2 = ctlValue;
                            case BossRushStatueUnlock(var139):
                                var ctlValue = var139;
                                ctlValue2 = ctlValue;
                        }
                        itemToLeg._itemData = dataItem2.byId.get(ctlValue2);
                    }

                    var newItem: tool.InventItem = itemToLeg.clone(false, itemToLeg._itemData.commonProps.legendaryForm);
                    if (itemToLeg._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var itemToLegKind3: tool.InventItemKind = itemToLeg.kind;
                        switch (itemToLegKind3) {
                            case Weapon(var151):
                                var ctlValue = var151;
                                ctlValue2 = ctlValue;
                            case Active(var152):
                                var ctlValue = var152;
                                ctlValue2 = ctlValue;
                            case Talisman(var153):
                                var ctlValue = var153;
                                ctlValue2 = ctlValue;
                            case BagItem(var154):
                                var ctlValue = var154;
                                ctlValue2 = ctlValue;
                            case __D_Passive:
                                ctlValue2 = null;
                            case Consumable(var156):
                                var ctlValue = var156;
                                ctlValue2 = ctlValue;
                            case PreciousLoot(var157):
                                var ctlValue = var157;
                                ctlValue2 = ctlValue;
                            case Meta(var158):
                                var ctlValue = var158;
                                ctlValue2 = ctlValue;
                            case Perk(var159):
                                var ctlValue = var159;
                                ctlValue2 = ctlValue;
                            case Skin(var160):
                                var ctlValue = var160;
                                ctlValue2 = ctlValue;
                            case Head(var161):
                                var ctlValue = var161;
                                ctlValue2 = ctlValue;
                            case Aspect(var162):
                                var ctlValue = var162;
                                ctlValue2 = ctlValue;
                            case BossRushStatueUnlock(var163):
                                var ctlValue = var163;
                                ctlValue2 = ctlValue;
                        }
                        itemToLeg._itemData = dataItem3.byId.get(ctlValue2);
                    }
                    itemData = (cast itemToLeg._itemData);
                    if ((itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (itemToLeg.hasTag("DualWeaponBase") || itemToLeg.hasTag("DualWeaponOffhand"))) {
                        var other: tool.InventItem = itemToLeg.get_pairedItem();
                        if (other != null) {
                            this.inventory.remove(other);
                        }
                    }
                    this.transformInventoryItem(itemToLeg, newItem);
                    this.hudInitItems();
                    itemToLeg = newItem;
                }
                var ig: ItemGen = new ItemGen(this._level.map.seed, pr.Game.ME.isScoring());
                var user: User;
                if (this._level == null) {
                    user = null;
                } else {
                    user = this._level.game.user;
                }
                ig.generateStats(itemToLeg, user, true, true, (null:Array<String>));
                ig.finalizeLegendary(itemToLeg);
                if (itemToLeg.hasTag("DualWeaponBase") && itemToLeg.get_pairedItem() != null) {
                    var offhand: tool.InventItem = itemToLeg.get_pairedItem();
                    var user2: User;
                    if (this._level == null) {
                        user2 = null;
                    } else {
                        user2 = this._level.game.user;
                    }
                    ig.generateStats(offhand, user2, true, true, (null:Array<String>));
                    ig.finalizeLegendary(offhand);
                }
                var value: Null<Float> = 0.3;
                var value2: Null<Float> = cast 2;
                if (value2 == null) {
                    value2 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(15843890, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                this._level.fx.dust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 15843890);
                var audioRecv = Audio.ME;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playJingle((cast loader.loadCache("sfx/inter/epic_mutation.wav", hxd.res.Sound) : hxd.res.Sound));
                var gameLog: LogManager = this._level.game.log;
                var rtNeutral: Bool = false;
                var itemToLegKind4: tool.InventItemKind = itemToLeg.kind;
                var ctlLabel: String;
                switch (itemToLegKind4) {
                    case Weapon(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Active(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Talisman(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case BagItem(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case __D_Passive:
                        ctlLabel = "";
                    case Consumable(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case PreciousLoot(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Meta(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Perk(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Skin(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Head(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case Aspect(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                    case BossRushStatueUnlock(_):
                        ctlValue2 = itemToLeg.getOnlyName(rtNeutral);
                        var rtSuffix: String;
                        if (itemToLeg.hasLevels()) {
                            rtSuffix = (" " : LocaleString).add(itemToLeg.getNameSuffix());
                        } else {
                            rtSuffix = "";
                        }
                        ctlLabel = (ctlValue2 : LocaleString).add(rtSuffix);
                }
                var inlineL113: String = Lang.t.get("U31_WISHES_GRANTED",null);
                get2 = Data.truelle.byId.get("WishGranted");
                gameLog.textWithTitle(ctlLabel, inlineL113, null, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
                this.transformInventoryPerk(item, tool.InventItem.fromItem("P_WishesDepleted", null));
                this.delayer.addF(null, () -> this.onEquipedItemsChange(true), 1.0);
                return;
            }
        }
    }

    public function onOwnAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        this.heroSignals.attackDealtSignal.dispatch(atk, target);
        if (this.life > 0 && !this.destroyed) {
            this.onCombatAction();
        }
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (this.ignoreGround != null && this.cy >= this.ignoreGround.untilY - 1 && a.source != null && a.source.cy < this.ignoreGround.untilY - 1 && !a.disableOneWayProtection) {
            return false;
        }
        return super.canReceiveAttack(a);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        if (!this.activeSkillsManager.onTryApplyAttackResult(a)) {
            return;
        }
        if (this.lastHitTimer <= 0.0 && a.isSuccess() && !this.inventory.hasItem("ASP_Berzerker")) {
            this.curRally = this.life;
            if (ui.Console.ME.flags.exists("rally")) {
                ui.Console.ME.log("Init rally cur=" + this.curRally, 65535);
            }
        }
        this.lastHitTimer = 36.0;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(-1832910848, this.get_infos().props.rallyLossTick * cd3.baseFps, false);
        var prevLife: Int = this.life;
        super.applyAttackResult(a);
        var preventDeathThreshold: Float = this.maxLife * 0.25;
        if (this.life > 0 && !this.cd.fastCheck.exists(765460480) && this.life < preventDeathThreshold && prevLife >= preventDeathThreshold) {
            this.cd._setF(-1759510528, 0.6 * this.cd.baseFps, false);
        }
        this.heroSignals.attackReceivedSignal.dispatch(a);
        if (a.hitResult == HitResult.Block) {
            if (this.affects[28].length > 0 && a.source != null) {
                var dir: Int;
                dir = a.dirSourceToTarget();
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -dir, 16777215, null);
                if (a.carrier == null && !a.hasTag(14)) {
                    a.source.bump(-a.source.dir * 0.3, 0.0, null);
                }
            }
        }
        var damageTaken: Int = prevLife - this.life;
        if (damageTaken > 0) {
            var trueDamage: Float;
            if (this.inventory.hasItem("P_Health")) {
                trueDamage = 0.0;
            } else {
                trueDamage = damageTaken * this.get_infos().props.unrallyableDamage;
            }
            this.curRally -= trueDamage;
        }
        if (this.curRally != this.life && ui.Console.ME.flags.exists("rally")) {
            ui.Console.ME.log("maxRally=" + (this.curRally - this.life) + " HP", 65535);
        }
    }

    public override function getAdjustedWeightFactor(against: Entity): Float {
        var dir: Int;
        if (against == null) {
            dir = this.dir;
        } else {
            dir = ((this.cx + this.xr) * 24.0 > (against.cx + against.xr) * 24.0 ? -1 : 1);
        }
        var flag: Bool;
        if (dir == -1) {
            if (this._level != null) {
                var levelMap: level.LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: level.LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap3: level.LevelMap;
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            var cx3: Int;
                            cx3 = this.cx;
                            var cy2: Int;
                            cy2 = this.cy;
                            flag = cx3 >= 0 && cx3 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei && levelMap3.collisions[cx3 + cy2 * levelMap3.wid] & 512 != 0;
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
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var value: Float;
            if (super.get_pf() == null) {
                value = 0.0;
            } else {
                var value2: Float;
                value2 = this.cx + this.xr;
                var pf: level.Platform;
                pf = super.get_pf();
                var value3: Float;
                value3 = value2 - (pf.left + pf.wid - 1 + 1);
                value = (value3 < 0.0 ? -value3 : value3);
            }
            flag2 = value <= 1.0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            return 99999.0;
        }
        var dir2: Int;
        if (against == null) {
            dir2 = this.dir;
        } else {
            dir2 = ((this.cx + this.xr) * 24.0 > (against.cx + against.xr) * 24.0 ? -1 : 1);
        }
        var flag3: Bool;
        if (dir2 == 1) {
            if (this._level != null) {
                var levelMap4: level.LevelMap;
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                if (levelMap4 != null) {
                    var levelMap5: level.LevelMap;
                    if (this._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = this._level.map;
                    }
                    var cx4: Int;
                    cx4 = this.cx;
                    var n2: Int;
                    n2 = this.cy + 1;
                    if ((cx4 >= 0 && cx4 < levelMap5.wid && n2 >= 0 && n2 < levelMap5.hei ? levelMap5.collisions[cx4 + n2 * levelMap5.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag3 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap6: level.LevelMap;
                            if (this._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = this._level.map;
                            }
                            var cx5: Int;
                            cx5 = this.cx;
                            var cy3: Int;
                            cy3 = this.cy;
                            flag3 = cx5 >= 0 && cx5 < levelMap6.wid && cy3 >= 0 && cy3 < levelMap6.hei && levelMap6.collisions[cx5 + cy3 * levelMap6.wid] & 512 != 0;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3) {
            var value4: Float;
            if (super.get_pf() == null) {
                value4 = 0.0;
            } else {
                var value5: Float;
                value5 = this.cx + this.xr - super.get_pf().left;
                value4 = (value5 < 0.0 ? -value5 : value5);
            }
            flag4 = value4 <= 1.0;
        } else {
            flag4 = false;
        }
        if (flag4) {
            return 99999.0;
        }
        return super.getAdjustedWeightFactor(against);
    }

    public override function canApplyRepelling(): Bool {
        if (!this._level.game.hasCinematic()) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function isFallingTooFast(): Bool {
        return super.getCurFallHeight() >= 1.7;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
        if (this.affects[80].length > 0) {
            this.recoilX += dx;
        }
        if (this.affects[98].length > 0) {
            super.bump(dx * 0.33, dy * 0.33, ignoreResist);
        } else {
            super.bump(dx, dy, ignoreResist);
        }
    }

    public function landStun(sec: Float, stun: Bool): Void {
        if (this.affects[63].length > 0) {
            return;
        }
        this.setAffectS(0, sec);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, (sec + 0.05) * this.cd.baseFps, false);
        if (stun) {
            this.setAffectS(8, sec);
            this._level.lAudio.playEvent(hxd.Res.load(this.get_infos().sounds.stun).toSound(), null, null, null);
        } else {
            this.lockControlsS(sec);
        }
        if (sec >= 0.5) {
            this.accelFactor = 0.0;
        }
        if (!this.isChargingSkill()) {
            if (this.affects[23].length <= 0) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public function breakBreakableGround(x: Int, y: Int): Void {
        var any: Bool = false;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32866) : Array<en.inter.BreakableGround>)) {
            if (e.cy == y + 1 && x >= e.cx && e.cx + e.cwid >= x) {
                var user: User = (this._level == null ? null : this._level.game.user);
                if (user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
                    any = true;
                    e.kill();
                } else {
                    e.refuse();
                }
            }
        }
        if (any) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/hero/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public function pushFloatingPlatform(x: Int, y: Int, force: Float): Void {
        var fp: en.inter.FloatingPlatform = null;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35390) : Array<en.inter.FloatingPlatform>)) {
            if (e.cy + e.offsetY == y + 1 && x >= e.cx + e.offsetX && e.cx + e.offsetX + e.cwid >= x) {
                fp = e;
            }
        }
        if (fp != null) {
            fp.addForce(force);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by) && !this._level.game.hasCinematic()) {
            return !this._level.game.paused;
        }
        return false;
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.heroSignals.touchGroundSignal.dispatch();
    }

    public override function onLand(height: Float): Void {
        super.onLand(height);
        this.diminishingReturns[0] = 0;
        this.diminishingReturnsTimers[0] = 0.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(736100352);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(-1845493760);
        var flag: Bool;
        if (this.affects[23].length <= 0) {
            var anim: AnimManager = this.spr.get_anim();
            var anim2: AnimManager;
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "airShoot") {
                    anim2 = this.spr.get_anim();
                    flag = !anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "jumpTransition";
                } else {
                    flag = true;
                }
            } else {
                anim2 = this.spr.get_anim();
                flag = !anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "jumpTransition";
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.spr.get_anim().stopWithStateAnims();
        }
        this.heroSignals.landSignal.dispatch(height);
        if (this.affects[3].length > 0) {
            height *= 0.65;
        }
        if (height >= 0.4 && height <= 0.6) {
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 20);
        }
        if (height >= 0.3) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/hero/land.wav", hxd.res.Sound) : hxd.res.Sound), 0.25, null, null);
            this.playStepSound();
        }
        if (!(0.6 >= height)) {
            if (this.affects[62].length <= 0) {
                if (this.affects[67].length <= 0) {
                    if (height <= 1.3) {
                        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 20);
                        this.landStun(0.01, false);
                    } else {
                        if (height <= 2.0) {
                            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 48);
                            this.landStun(0.1, false);
                        } else {
                            if (height <= 3.0) {
                                this.landStun(1.0, true);
                                this.interruptHeroSkills();
                                this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 48);
                                this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
                                this._level.viewport.shakeS(0.2, 0.5, 0.5);
                            } else {
                                this.landStun(2.0, true);
                                this.interruptHeroSkills();
                                this._level.viewport.shakeS(0.2, 0.5, 1.3);
                                this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
                            }
                        }
                    }
                    super.removeAllAffects(63);
                    return;
                }
            }
        }
    }

    public override function onLeaveMap(): Void {
        if (!this.cd.fastCheck.exists(264241152) && this.lastStablePt != null && !this.cd.fastCheck.exists(354418688)) {
            this.setPosCase(this.lastStablePt.cx, this.lastStablePt.cy, null, null);
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        if (this.cd != null && this.cd.fastCheck.exists(815792128)) {
            return;
        }
        super.onFatalFallStart(delay);
        if (this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
            new tool.vote.FallTaunt();
        }
        this._level.viewport.stopTracking();
        this.lockControlsS(99999.0);
        var debug: Bool = false;
        if (debug) {
            Boot.ME.slowMo(1.0, 0.1, null, null);
        }
        var pt: tool.CPoint = this.getBestRespawnPointAfterFatalFall(debug);
        if (pt != null) {
            this.lastStablePt = pt;
        } else {
            ui.Console.ME.log("ERROR: no valid repop spot!", 16711680);
        }
        if (debug) {
            this._level.fx.markerCase(this.lastStablePt.cx, this.lastStablePt.cy, 65280, cast 10);
        }
    }

    public function getBestRespawnPointAfterFatalFall(debug: Bool): tool.CPoint {
        var floatingPlatforms: Array<en.inter.DookuBreakableFloor> = pr.Level.inlineL41(this._level.entitiesByClass, 24137);
        if (floatingPlatforms.length > 0) {
            var canBeRespawnedOn: Bool = false;
            for (pf in floatingPlatforms) {
                canBeRespawnedOn = canBeRespawnedOn && pf.targetedOrBroken();
            }
            if (!canBeRespawnedOn) {
                return this.lastStablePt;
            }
        }
        var lx: Int = this.cx;
        var rx: Int = this.cx;
        if (!this.cd.fastCheck.exists(836763648)) {
            while (true) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                 var bit_var76: Int = 12;
                var n: Int = lx - 1 + this.cy * levelMap.wid;
                var flag: Bool;
                if (n >= levelMap.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags = levelMap.fastSpots[n];
                    if (fastSpot != null && (bit_var76 > 31 ? fastSpot.high : fastSpot.low) & 1 << bit_var76 != 0) { flag = true; } else { flag = false; }
                }
                if (!flag) {
                    break;
                }
                lx--;
            }
            while (true) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var bit_var101: Int = 12;
                var n2: Int = rx + 1 + this.cy * levelMap2.wid;
                var flag2: Bool;
                if (n2 >= levelMap2.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap2.fastSpots[n2];
                    if (fastSpot2 != null && (bit_var101 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << bit_var101 != 0) { flag2 = true; } else { flag2 = false; }
                }
                if (!flag2) {
                    break;
                }
                rx++;
            }
        } else {
            lx = 0;
            rx = this._level.map.wid;
        }
        if (debug) {
            for (x in lx - 1...(rx + 2)) {
                this._level.fx.markerCaseDot(x, this.cy, 16711680, cast 10);
            }
        }
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (x in lx - 1...(rx + 2)) {
            var y: Int = this.cy;
            while (y > 0) {
                var levelMap3: LevelMap;
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var flag3: Bool;
                if (levelMap3.hasColl(x, y)) {
                    var levelMap4: LevelMap;
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    flag3 = !(levelMap4.hasColl(x, y - 1));
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var levelMap5: LevelMap;
                    if (this._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = this._level.map;
                    }
                    var bit_var175: Int = 23;
                    var n3: Int = x + y * levelMap5.wid;
                    var flag5: Bool;
                    if (n3 >= levelMap5.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot3: SpotFlags = levelMap5.fastSpots[n3];
                        if (fastSpot3 != null && (bit_var175 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << bit_var175 != 0) { flag5 = true; } else { flag5 = false; }
                    }
                    flag4 = !flag5;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    pts.push(new tool.CPoint(x, y - 1));
                }
                y--;
            }
        }
        if (debug) {
            for (pt in pts) {
                this._level.fx.markerCaseDot(pt.cx, pt.cy, 47615, cast 10);
            }
        }
        if (this.lastStablePt != null && !this.cd.fastCheck.exists(182452224)) {
            pts.push(this.lastStablePt);
        }
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
        dh.score(function(element1) {
            var pt1: tool.CPoint = null;
            var cx3: Null<Float> = (this.cx : Float);
            var cy2: Null<Float> = (this.cy : Float);
            var value: Float;
                        if (pt1 != null) {
                var cx4: Float = element1.cx;
                var cy3: Float = element1.cy;
                var cx2: Float = pt1.cx;
                var cy4: Float = pt1.cy;
                value = Math.sqrt((cx4 - cx2) * (cx4 - cx2) + (cy3 - cy4) * (cy3 - cy4));
            } else {
                var cx5: Float = element1.cx;
                var cy5: Float = element1.cy;
                var cx3_2: Float = cast(cx3, Float);
                var cy2_2: Float = cast(cy2, Float);
                value = Math.sqrt((cx5 - cx3_2) * (cx5 - cx3_2) + (cy5 - cy2_2) * (cy5 - cy2_2));
            }
            return -value * 0.1;
        });
        dh.score(function(element2) {
            var result: Float;
            if (this.lastStablePt != null) {
                var pt2: tool.CPoint = null;
                var lastStablePtCx: Null<Float> = (this.lastStablePt.cx : Float);
                var lastStablePtCy: Null<Float> = (this.lastStablePt.cy : Float);
                var value2: Float;
                if (pt2 != null) {
                    var cx6: Float = element2.cx;
                    var cy6: Float = element2.cy;
                    var cx7: Float = pt2.cx;
                    var cy7: Float = pt2.cy;
                    value2 = Math.sqrt((cx6 - cx7) * (cx6 - cx7) + (cy6 - cy7) * (cy6 - cy7));
                } else {
                    var cx8: Float = element2.cx;
                    var cy8: Float = element2.cy;
                    var lastStablePtCx2: Float = cast(lastStablePtCx, Float);
                    var lastStablePtCy2: Float = cast(lastStablePtCy, Float);
                    value2 = Math.sqrt((cx8 - lastStablePtCx2) * (cx8 - lastStablePtCx2) + (cy8 - lastStablePtCy2) * (cy8 - lastStablePtCy2));
                }
                result = -value2 * 0.1;
            } else {
                result = 0.0;
            }
            return result;
        });
        dh.score(function(element3) {
            var levelMap6: LevelMap;
            if (this._level == null) {
                levelMap6 = null;
            } else {
                levelMap6 = this._level.map;
            }
            var n4: Int = element3.cx - 1;
            var n5: Int = element3.cy + 1;
            var flag6: Bool;
            if (levelMap6.hasColl(n4, n5)) {
                var levelMap7: LevelMap;
                if (this._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = this._level.map;
                }
                var n6: Int = element3.cx + 1;
                var n7: Int = element3.cy + 1;
                flag6 = !(levelMap7.hasColl(n6, n7));
            } else {
                flag6 = true;
            }
            return flag6 ? 2.0 : 0.0;
        });
        if (this.cd.fastCheck.exists(836763648)) {
            dh.score(function(element4) return element4.cy < this.cy - 6 ? 20.0 : 0.0);
        }
        dh.score(function(element5) {
            var levelMap8: LevelMap;
            if (this._level == null) {
                levelMap8 = null;
            } else {
                levelMap8 = this._level.map;
            }
            var platformGrid: Platform = levelMap8.platformGrid[element5.cx + element5.cy * levelMap8.wid];
            return platformGrid != null && platformGrid.wid > 2 ? 2.0 : 0.0;
        });
        return dh.getBest();
    }

    public override function onFatalFallDamage(): Void {
        super.onFatalFallDamage();
        this._level.fx.outOfScreenDeath(this, 16735067);
        super.removeAllAffects(22);
        if (this._level.map.infos.id != "T_Queen") {
            var d: Float = cast 30;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(null, d, levelMap.mobDmgTier);
            a.dmgType = DamageType.Fall;
            a.addTag(3);
            a.addTag(7);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, this);
        }
        if (this.life <= 0 || this.cd.fastCheck.exists(767557632)) {
            this._level.fx.outOfScreenDeath(this, 16711680);
        } else {
            this.cd._setF(-1753219072, 0.5 * this.cd.baseFps, false);
        }
        this._level.lAudio.playEvent(hxd.Res.load(this.get_infos().sounds.fall).toSound(), null, null, null);
    }

    public function respawnOnLastStable(hasClimbAnim: Bool, immunityS: Float): Void {
        var owner = this;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var lastStablePtCx: Int = this.lastStablePt.cx;
        var lastStablePtCy: Int = this.lastStablePt.cy;
        var flag: Bool;
        if (!(levelMap.hasColl(lastStablePtCx, lastStablePtCy))) {
            var y: LevelMap;
            if (this._level == null) {
                y = null;
            } else {
                y = this._level.map;
            }
            var lastStablePtCx2: Int = this.lastStablePt.cx;
            var n: Int = this.lastStablePt.cy + 1;
            flag = !(y.hasColl(lastStablePtCx2, n));
        } else {
            flag = true;
        }
        if (flag) {
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 20) : Array<h2d.col.IPoint>));
            for (i in 0...dh.elementsCount) {
                var flag2: Bool;
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i];
                    var item2: h2d.col.IPoint = all.item;
                    var hasColl = (owner._level == null ? null : owner._level.map).hasColl(item2.x, item2.y);
                    var hasColl2: Bool;
                    if (!hasColl) {
                        hasColl2 = (owner._level == null ? null : owner._level.map).hasColl(item2.x, item2.y + 1);
                    } else {
                        hasColl2 = false;
                    }
                    flag2 = !hasColl2;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    dh.all[i].out = true;
                }
            }
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                    var score2: Float = all2.score;
                    var all3: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                    var item5: h2d.col.IPoint = all3.item;
                    var lastStablePt2: tool.CPoint = owner.lastStablePt;
                    var other:tool.CPoint = null;
                    var x2: Null<Float> = (item5.x : Float);
                    var y2: Null<Float> = (item5.y : Float);
                    var value: Float;
                    if (other != null) {
                        var cx4: Float = lastStablePt2.cx;
                        var cy2: Float = lastStablePt2.cy;
                        var cx2: Float = other.cx;
                        var cy3: Float = other.cy;
                        value = Math.sqrt((cx4 - cx2) * (cx4 - cx2) + (cy2 - cy3) * (cy2 - cy3));
                    } else {
                        var cx7: Float = lastStablePt2.cx;
                        var cy7: Float = lastStablePt2.cy;
                        var x2_2: Float = cast(x2, Float);
                        var y2_2: Float = cast(y2, Float);
                        value = Math.sqrt((cx7 - x2_2) * (cx7 - x2_2) + (cy7 - y2_2) * (cy7 - y2_2));
                    }
                    all2.score = score2 + -value * 0.1;
                }
            }
            for (i3 in 0...dh.elementsCount) {
                if (!dh.all[i3].out) {
                    var all4: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                    var score3: Float = all4.score;
                    var all5: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                    var item7: h2d.col.IPoint = all5.item;
                    var allowSlope = false;
                    var spot:Null<Int> = null;
                    var caster:Entity = owner;
                    var cx = owner.lastStablePt.cx;
                    var cy = owner.lastStablePt.cy;
                    var x = item7.x;
                    var y = item7.y;
                    var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                    var flag4: Bool;
                    if (levelMap2 == null) {
                        flag4 = true;
                    } else {
                        var levelMap3: LevelMap = (owner._level == null ? null : owner._level.map);
                        var levelMap4: LevelMap;
                        var flag3: Bool;
                        if (!(cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && (!levelMap3.hasColl(cx, cy) || levelMap3.collisions[cx + cy * levelMap3.wid] & 4 != 0))) {
                            if (allowSlope) {
                                if (owner._level == null) {
                                    levelMap4 = null;
                                } else {
                                    levelMap4 = owner._level.map;
                                }
                                if (cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei) {
                                    if (levelMap4.collisions[cx + cy * levelMap4.wid] & 8 != 0) {
                                        if (levelMap4.hasColl(cx, cy + 1)) {
                                            var rpAbove = cy - 1;
                                            flag3 = cx >= 0 && cx < levelMap4.wid && rpAbove >= 0 && rpAbove < levelMap4.hei && levelMap4.collisions[cx + rpAbove * levelMap4.wid] & 512 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else flag3 = true;
                        if (!flag3) {
                            if (spot != null) {
                                var levelMap5: LevelMap = (owner._level == null ? null : owner._level.map);
                                var spot2: Int = cast(spot, Int);
                                var n2: Int = cx + cy * levelMap5.wid;
                                if (n2 >= levelMap5.fastSpots.length) {
                                    flag4 = false;
                                } else {
                                    var fastSpot: SpotFlags = levelMap5.fastSpots[n2];
                                    var flag5: Bool;
                                    if (fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0) { flag5 = true; } else { flag5 = false; }
                                    flag4 = flag5;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                    }
                    var flag6: Bool;
                    if (flag4) {
                        var levelMap6: LevelMap = (owner._level == null ? null : owner._level.map);
                        var flag7: Bool;
                        if (levelMap6 == null) {
                            flag7 = true;
                        } else {
                            var levelMap7: LevelMap = (owner._level == null ? null : owner._level.map);
                            var levelMap8: LevelMap;
                            var hasColl2: Bool;
                            if (!(x >= 0 && x < levelMap7.wid && y >= 0 && y < levelMap7.hei && (!levelMap7.hasColl(x, y) || levelMap7.collisions[x + y * levelMap7.wid] & 4 != 0))) {
                                if (allowSlope) {
                                    if (owner._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = owner._level.map;
                                    }
                                    if (x >= 0 && x < levelMap8.wid && y >= 0 && y < levelMap8.hei) {
                                        if (levelMap8.collisions[x + y * levelMap8.wid] & 8 != 0) {
                                            if (levelMap8.hasColl(x, y + 1)) {
                                                var rpAbove3 = y - 1;
                                                hasColl2 = x >= 0 && x < levelMap8.wid && rpAbove3 >= 0 && rpAbove3 < levelMap8.hei && levelMap8.collisions[x + rpAbove3 * levelMap8.wid] & 512 != 0;
                                            } else {
                                                hasColl2 = true;
                                            }
                                        } else {
                                            hasColl2 = false;
                                        }
                                    } else {
                                        hasColl2 = false;
                                    }
                                } else {
                                    hasColl2 = false;
                                }
                            } else hasColl2 = true;
                            if (!hasColl2) {
                                if (spot != null) {
                                    var levelMap9: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var spot3: Int = cast(spot, Int);
                                    var n3: Int = x + y * levelMap9.wid;
                                    if (n3 >= levelMap9.fastSpots.length) {
                                        flag7 = false;
                                    } else {
                                        var fastSpot2: SpotFlags = levelMap9.fastSpots[n3];
                                        var flag8: Bool;
                                        if (fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0) { flag8 = true; } else { flag8 = false; }
                                        flag7 = flag8;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = true;
                            }
                        }
                        flag6 = !flag7;
                    } else {
                        flag6 = true;
                    }
                    var flag9: Bool;
                    if (flag6) {
                        flag9 = false;
                    } else {
                        var n4: Int = y - cy;
                        var n5: Int = x - cx;
                        var n6: Int = (n4 < 0 ? -n4 : n4);
                        var n7: Int = (n5 < 0 ? -n5 : n5);
                        var flag10: Bool = n6 > n7;
                        if (flag10) {
                            var cx3: Int = cx;
                            cx = cy;
                            cy = cx3;
                            var n8: Int = x;
                            x = y;
                            y = n8;
                        }
                        if (x < cx) {
                            var cx5: Int = cx;
                            cx = x;
                            x = cx5;
                            var cy4: Int = cy;
                            cy = y;
                            y = cy4;
                        }
                        var n9: Int = x - cx;
                        var n10: Int = y - cy;
                        var n11: Int = (n10 < 0 ? -n10 : n10);
                        var n12: Int = Math.floor(n11);
                        var n13: Int = Math.floor(n9 / 2.0);
                        var cy5: Int = cy;
                        var n14: Int = (cy < y ? 1 : -1);
                        var flag11: Bool = true;
                        if (flag10) {
                            for (i4 in cx...(x + 1)) {
                                var levelMap10: LevelMap = (caster._level == null ? null : caster._level.map);
                                var flag12: Bool;
                                if (levelMap10 == null) {
                                    flag12 = true;
                                } else {
                                    var levelMap11: LevelMap = (caster._level == null ? null : caster._level.map);
                                    var levelMap12: LevelMap;
                                    var flag13: Bool;
                                    if (!(cy5 >= 0 && cy5 < levelMap11.wid && i4 >= 0 && i4 < levelMap11.hei && (!levelMap11.hasColl(cy5, i4) || levelMap11.collisions[cy5 + i4 * levelMap11.wid] & 4 != 0))) {
                                        if (allowSlope) {
                                            if (caster._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = caster._level.map;
                                            }
                                            if (cy5 >= 0 && cy5 < levelMap12.wid && i4 >= 0 && i4 < levelMap12.hei) {
                                                if (levelMap12.collisions[cy5 + i4 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(cy5, i4 + 1)) {
                                                        var rpAbove5 = i4 - 1;
                                                        flag13 = cy5 >= 0 && cy5 < levelMap12.wid && rpAbove5 >= 0 && rpAbove5 < levelMap12.hei && levelMap12.collisions[cy5 + rpAbove5 * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag13 = true;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else flag13 = true;
                                    if (!flag13) {
                                        if (spot != null) {
                                            var levelMap13: LevelMap = (caster._level == null ? null : caster._level.map);
                                            var spot4: Int = cast(spot, Int);
                                            var n15: Int = cy5 + i4 * levelMap13.wid;
                                            if (n15 >= levelMap13.fastSpots.length) {
                                                flag12 = false;
                                            } else {
                                                var fastSpot3: SpotFlags = levelMap13.fastSpots[n15];
                                                var flag14: Bool;
                                                if (fastSpot3 != null && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0) { flag14 = true; } else { flag14 = false; }
                                                flag12 = flag14;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                }
                                if (!flag12) {
                                    flag11 = false;
                                    break;
                                }
                                var n16: Int = n13 - n12;
                                n13 = n16;
                                if (n16 < 0) {
                                    cy5 += n14;
                                    n13 += n9;
                                }
                            }
                        } else {
                            for (i5 in cx...(x + 1)) {
                                var levelMap14: LevelMap = (caster._level == null ? null : caster._level.map);
                                var flag15: Bool;
                                if (levelMap14 == null) {
                                    flag15 = true;
                                } else {
                                    var levelMap15: LevelMap = (caster._level == null ? null : caster._level.map);
                                    var levelMap16: LevelMap;
                                    var flag16: Bool;
                                    if (!(i5 >= 0 && i5 < levelMap15.wid && cy5 >= 0 && cy5 < levelMap15.hei && (!levelMap15.hasColl(i5, cy5) || levelMap15.collisions[i5 + cy5 * levelMap15.wid] & 4 != 0))) {
                                        if (allowSlope) {
                                            if (caster._level == null) {
                                                levelMap16 = null;
                                            } else {
                                                levelMap16 = caster._level.map;
                                            }
                                            if (i5 >= 0 && i5 < levelMap16.wid && cy5 >= 0 && cy5 < levelMap16.hei) {
                                                if (levelMap16.collisions[i5 + cy5 * levelMap16.wid] & 8 != 0) {
                                                    if (levelMap16.hasColl(i5, cy5 + 1)) {
                                                        var rpAbove7 = cy5 - 1;
                                                        flag16 = i5 >= 0 && i5 < levelMap16.wid && rpAbove7 >= 0 && rpAbove7 < levelMap16.hei && levelMap16.collisions[i5 + rpAbove7 * levelMap16.wid] & 512 != 0;
                                                    } else {
                                                        flag16 = true;
                                                    }
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    } else flag16 = true;
                                    if (!flag16) {
                                        if (spot != null) {
                                            var levelMap17: LevelMap = (caster._level == null ? null : caster._level.map);
                                            var spot5: Int = cast(spot, Int);
                                            var n17: Int = i5 + cy5 * levelMap17.wid;
                                            if (n17 >= levelMap17.fastSpots.length) {
                                                flag15 = false;
                                            } else {
                                                var fastSpot4: SpotFlags = levelMap17.fastSpots[n17];
                                                var flag17: Bool;
                                                if (fastSpot4 != null && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0) { flag17 = true; } else { flag17 = false; }
                                                flag15 = flag17;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                }
                                if (!flag15) {
                                    flag11 = false;
                                    break;
                                }
                                var n18: Int = n13 - n12;
                                n13 = n18;
                                if (n18 < 0) {
                                    cy5 += n14;
                                    n13 += n9;
                                }
                            }
                        }
                        flag9 = flag11;
                    }
                    all4.score = score3 + (flag9 ? 10.0 : 0.0);
                }
            }
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                var lastStablePt5: tool.CPoint = this.lastStablePt;
                lastStablePt5.cx = pt.x;
                lastStablePt5.cy = pt.y;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(264241152);
        this.unlockControls();
        this.ignoreGround = null;
        super.cancelVelocities();
        this.cancelMainSkills(null);
        this.setAffectS(28, immunityS);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            e.setAffectS(9, immunityS);
        }
        super.disableRepellingForS(immunityS, true);
        var lastStablePtCx3: Int = this.lastStablePt.cx;
        var lastStablePtCy2: Int = this.lastStablePt.cy;
        var value2: Null<Float>;
        if (this.dir == 1) {
            value2 = 0.25;
        } else {
            value2 = 0.75;
        }
        this.setPosCase(lastStablePtCx3, lastStablePtCy2, value2, cast 1);
        this._level.viewport.track(this, null);
        if (hasClimbAnim) {
            this.lockControlsS(1.0);
            var levelMap18: LevelMap;
            if (this._level == null) {
                levelMap18 = null;
            } else {
                levelMap18 = this._level.map;
            }
            var n19: Int = this.cx - 1;
            var n20: Int = this.cy + 1;
            if (!(levelMap18.hasColl(n19, n20))) {
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                @:bypassAccessor this.dir = 1;
            }
            var levelMap19: LevelMap;
            if (this._level == null) {
                levelMap19 = null;
            } else {
                levelMap19 = this._level.map;
            }
            var n21: Int = this.cx + 1;
            var n22: Int = this.cy + 1;
            if (!(levelMap19.hasColl(n21, n22))) {
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                @:bypassAccessor this.dir = -1;
            }
            var play2: AnimManager = this.spr.get_anim().play("endClimb", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.3;
            }
        } else {
            var play3: AnimManager = this.spr.get_anim().play("rise", null, null);
            if (!play3.destroyed && play3.stack.length > 0) {
                play3.stack[play3.stack.length - 1].speed = 0.75;
            }
            this.lockControlsS(0.5);
        }
    }

    public function tryToShieldRepelGrenades(): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e.parent != null && e.life > 0 && !e.destroyed) {
                var flag: Bool;
                if (e._level != null) {
                    var levelMap: LevelMap;
                    if (e._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = e._level.map;
                    }
                    if (levelMap != null) {
                        var levelMap2: LevelMap;
                        if (e._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = e._level.map;
                        }
                        if (levelMap2.hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                            flag = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                var levelMap3: LevelMap;
                                if (e._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = e._level.map;
                                }
                                flag = e.cx >= 0 && e.cx < levelMap3.wid && e.cy >= 0 && e.cy < levelMap3.hei && levelMap3.collisions[e.cx + e.cy * levelMap3.wid] & 512 != 0;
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
                if (flag) {
                    var value: Float;
                    value = this.dx + this.bdx;
                    flag2 = (value < 0.0 ? -value : value) >= 0.1;
                } else {
                    flag2 = true;
                }
                if (flag2 && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= (this.cy + this.yr) * 24.0 - this.hei && (this.cy + this.yr) * 24.0 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 && (this.dir == -1 && (e.cx + e.xr) * 24.0 >= (this.cx + this.xr) * 24.0 - 30.0 && (this.cx + this.xr) * 24.0 + 10.0 >= (e.cx + e.xr) * 24.0 || this.dir == 1 && (e.cx + e.xr) * 24.0 >= (this.cx + this.xr) * 24.0 - 10.0 && (this.cx + this.xr) * 24.0 + 30.0 >= (e.cx + e.xr) * 24.0)) {
                    if (!this.cd._hasSetF(362807296, 0.2 * this.cd.baseFps, false)) {
                        if (Std.is(e.parent, en.Mob)) {
                            this.weaponsManager.tryToCounterGrenade(e);
                        } else {
                            e.dx += 0.4 * this.dir;
                        }
                    }
                }
            }
        }
    }

    public function tryToKickGrenades(a: tool.Area, item: tool.InventItem, repel: Float, tier: Int, shield: tool.weap.BaseShield, onRepel: (Void -> Void)): Void {
        var flag: Bool;
        var hasRepelled: Bool = false;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e.parent != null && e.life > 0 && !e.destroyed && !Std.is(e.parent, en.Hero)) {
                var flag2: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (a.isCircle) {
                            var value: Float;
                            if (a.relativeTo == null) {
                                value = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                value = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag3: Bool;
                            if (value >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (a.relativeTo == null) {
                                    value2 = a.x;
                                } else {
                                    var aRelativeTo2: Entity;
                                    aRelativeTo2 = a.relativeTo;
                                    value2 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag3 = value2 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            var flag4: Bool;
                            if (flag3) {
                                var value3: Float;
                                if (a.relativeTo == null) {
                                    value3 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo3: Entity;
                                        aRelativeTo3 = a.relativeTo;
                                        value3 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity;
                                        aRelativeTo4 = a.relativeTo;
                                        value3 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                flag4 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                var value4: Float;
                                if (a.relativeTo == null) {
                                    value4 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo5: Entity;
                                        aRelativeTo5 = a.relativeTo;
                                        value4 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        value4 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                flag2 = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                        } else {
                            var value5: Float;
                            if (a.relativeTo == null) {
                                value5 = a.x;
                            } else {
                                var aRelativeTo7: Entity;
                                aRelativeTo7 = a.relativeTo;
                                value5 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag5: Bool;
                            if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx * 0.5) {
                                var value7: Float;
                                if (a.relativeTo == null) {
                                    value7 = a.x;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
                                    value7 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag5 = value7 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var value8: Float;
                                if (a.relativeTo == null) {
                                    value8 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo9: Entity;
                                        aRelativeTo9 = a.relativeTo;
                                        value8 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        value8 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                flag6 = value8 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                flag6 = false;
                            }
                            if (flag6) {
                                var value9: Float;
                                if (a.relativeTo == null) {
                                    value9 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        value9 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
                                        value9 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                flag2 = value9 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var value6: Float;
                            if (a.relativeTo == null) {
                                value6 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                value6 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var value10: Float;
                            if (a.relativeTo == null) {
                                value10 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity;
                                    aRelativeTo14 = a.relativeTo;
                                    value10 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    value10 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var value11: Float;
                            value11 = (e.cx + e.xr) * 24.0;
                            var value12: Float;
                            value12 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            flag2 = (value6 - value11) * (value6 - value11) + (value10 - value12) * (value10 - value12) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var value13: Float;
                            if (a.relativeTo == null) {
                                value13 = a.x;
                            } else {
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                value13 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((e.cx + e.xr) * 24.0 >= value13 - a.widPx * 0.5 - e.radius * 0.75) {
                                var value14: Float;
                                if (a.relativeTo == null) {
                                    value14 = a.x;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    value14 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag7 = (e.cx + e.xr) * 24.0 < value14 + a.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value15: Float;
                                if (a.relativeTo == null) {
                                    value15 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        value15 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        value15 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                flag8 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - a.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value16: Float;
                                if (a.relativeTo == null) {
                                    value16 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        value16 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity;
                                        aRelativeTo21 = a.relativeTo;
                                        value16 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                    }
                                }
                                flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + a.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag2 = false;
                            }
                        }
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    flag = item.getKindId() == "Shovel" || !this.cd.fastCheck.exists(362807296);
                } else {
                    flag = false;
                }
                if (flag) {
                    if (Std.is(e.parent, en.Mob)) {
                        if (shield != null) {
                            shield.counterGrenade(e);
                        } else {
                            e.counter(item, tier);
                        }
                    } else {
                        e.dx = repel * this.dir;
                        e.dy -= repel * 0.2;
                    }
                    if (onRepel != null) {
                        onRepel();
                    }
                    hasRepelled = true;
                }
            }
        }
        if (hasRepelled) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(362807296, 0.2 * this.cd.baseFps, false);
        }
    }

    public function setFocus(e: Entity): Void {
        if (!this.controlsLocked() && e != this.focused && !e.destroyed && this.life > 0 && !this._level.game.hasCinematic()) {
            this.clearFocus();
            e.onFocus();
            this.focused = e;
            return;
        }
    }

    public function clearFocus(): Void {
        if (this.focused != null) {
            this.focused.onBlur();
            this.focused = null;
        }
    }

    public function activateFocus(longPress: Bool): Void {
        if (this.focused == null) {
            return;
        }
        var e: Entity = this.focused;
        if (!Std.is(this.focused, en.Pet) && !Std.is(this.focused, en.pet.PetMob) || !longPress) {
            this.clearFocus();
        }
        this.needReleaseActivate = true;
        this.interruptHeroSkills();
        this.weaponsManager.cancelWeaponsAnticipation();
        this.cancelMainSkills(null);
        e.onActivate(this, longPress);
        if (!Std.is(e, en.inter.Door)) {
            this.onInvisibilityBreakingAction();
        }
    }

    public function setHeadMode(m: tool.HeadMode, durationS: Float, id: Null<Int>): Void {
        this.heroHead.pushHeadMode(m, durationS, id);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(360710144, durationS * this.cd.baseFps, false);
    }

    public function setHeadDepth(layer: Int): Void {
        this.heroHead.initHead(this._level, layer);
    }

    public function updateInteraction(): Void {
        var owner = this;
        var maxDist: Int = 72;
        var best: Entity = null;
        var bestScore: Float = 0.0;
        for (e in this._level.entities) {
            var flag: Bool;
            if (e.canBeActivated(this)) {
                var dx = this.cx - e.get_interactX() / 24.0;
                flag = (dx < 0.0 ? -dx : dx) >= 5.0;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var dy = this.cy - e.get_interactY() / 24.0;
                flag2 = (dy < 0.0 ? -dy : dy) >= 5.0;
            } else {
                flag2 = true;
            }
            if (flag2) {
                continue;
            }
            var value = (this.cx + this.xr) * 24.0;
            var value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var interactX: Float = e.get_interactX();
            var interactY: Float = e.get_interactY();
            var value3: Float = Math.sqrt((value - interactX) * (value - interactX) + (value2 - interactY) * (value2 - interactY));
            var flag3: Bool;
            if (maxDist >= value3) {
                if (best != null) {
                    var value4: Float;
                    if (e.cx == owner.cx && e.cy == owner.cy) {
                        value4 = 20.0 + e.activationPriority * 0.001;
                    } else {
                        var dx = (owner.cx + owner.xr) * 24.0 - e.get_interactX();
                        var sc = (maxDist - (dx < 0.0 ? -dx : dx)) / 24.0 + e.activationPriority;
                        value4 = sc + (owner.dir == (e == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) ? 0.3 : 0.0);
                    }
                    flag3 = value4 > bestScore;
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                if (e.cx == owner.cx && e.cy == owner.cy) {
                    bestScore = 20.0 + e.activationPriority * 0.001;
                } else {
                    var dx = (owner.cx + owner.xr) * 24.0 - e.get_interactX();
                    var sc = (maxDist - (dx < 0.0 ? -dx : dx)) / 24.0 + e.activationPriority;
                    bestScore = sc + (owner.dir == (e == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) ? 0.3 : 0.0);
                }
                best = e;
            }
        }
        if (!this._level.game.paused && best != null && best != this.focused) {
            this.setFocus(best);
        }
        if (best == null) {
            this.clearFocus();
        }
        var flag4: Bool;
        if (!this._level.game.hasCinematic()) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "crouchInteract") {
                flag4 = true;
            } else {
                var anim3 = this.spr.get_anim();
                flag4 = !anim3.destroyed && anim3.stack.length > 0 && anim3.stack[0].group == "Petting";
            }
        } else {
            flag4 = false;
        }
        var flag5: Bool;
        if (flag4) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDown: Bool = controller2.isDown(6);
            flag5 = !isDown || this.focused == null;
        } else {
            flag5 = false;
        }
        if (flag5) {
            var flag6: Bool;
            if (this.focused != null) {
                var anim2: AnimManager = this.spr.get_anim();
                flag6 = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "Petting");
            } else {
                flag6 = false;
            }
            if (flag6) {
                this.focused.onInterruptLongPress();
            }
            this.spr.get_anim().stopWithStateAnims();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(-1860173824);
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        var isDown2: Bool = controller7.isDown(6);
        if (!isDown2) {
            this.needReleaseActivate = false;
            if (this.cd.fastCheck.exists(-1858076672) && this.focused != null) {
                this.focused.onInterruptLongPress();
            }
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-1855979520);
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(-1860173824);
        }
        if (this.focused != null) {
            if (!this.needReleaseActivate) {
                if (this.focused.needsLongPress) {
                    if (Main.ME.options.longActivateBind == 0) {
                        var controller3: tool.Controller.ControllerAccess = this.controller;
                        var key3 = 6;
                        var flag7: Bool;
                        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var held2: Float;
                            if (controller3.parent.framePresses[key3] > 0 || controller3.parent.pressTimers[key3] < 0.0) {
                                held2 = 0.0;
                            } else {
                                var held = (Sys.time() - controller3.parent.pressTimers[key3] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS);
                                held2 = held < 0.0 ? 0.0 : (held > 1.0 ? 1.0 : held);
                            }
                            flag7 = held2 > 0.0;
                        } else {
                            flag7 = false;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            flag8 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        } else {
                            flag8 = false;
                        }
                        if (flag8 && !this.cd.fastCheck.exists(-1860173824) && !Std.is(this.focused, en.inter.Npc)) {
                            if (!Std.is(this.focused, en.pet.PetMob) && !Std.is(this.focused, en.Pet)) {
                                this.spr.get_anim().play("crouchInteract", null, null).loop(null);
                            } else {
                                this.spr.get_anim().play("Petting", null, null).loop(null);
                            }
                            var cd5: tool.Cooldown = this.cd;
                            cd5._setF(-1860173824, 99.0 * this.cd.baseFps, false);
                            this.focused.onBeginLongPress();
                        }
                        var controller4: tool.Controller.ControllerAccess = this.controller;
                        var key4 = 6;
                        var flag9: Bool;
                        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                            var held3: Float;
                            if (controller4.parent.framePresses[key4] > 0 || controller4.parent.pressTimers[key4] < 0.0) {
                                held3 = 0.0;
                            } else {
                                var held = (Sys.time() - controller4.parent.pressTimers[key4] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS);
                                held3 = held < 0.0 ? 0.0 : (held > 1.0 ? 1.0 : held);
                            }
                            flag9 = held3 > 0.0;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            this.lockControlsS(0.1);
                        }
                        var controller5: tool.Controller.ControllerAccess = this.controller;
                        var key5 = 6;
                        var flag10: Bool;
                        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                            var held4: Float;
                            if (controller5.parent.framePresses[key5] > 0 || controller5.parent.pressTimers[key5] < 0.0) {
                                held4 = 0.0;
                            } else {
                                var held = (Sys.time() - controller5.parent.pressTimers[key5] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS);
                                held4 = held < 0.0 ? 0.0 : (held > 1.0 ? 1.0 : held);
                            }
                            flag10 = held4 > 0.0;
                        } else {
                            flag10 = false;
                        }
                        if (flag10 && !this.cd.fastCheck.exists(-1855979520)) {
                            var fx2: Fx = this._level.fx;
                            var focused: Entity = this.focused;
                            var controller6: tool.Controller.ControllerAccess = this.controller;
                            var key6 = 6;
                            var held5: Float;
                            if (controller6.parent.framePresses[key6] > 0 || controller6.parent.pressTimers[key6] < 0.0) {
                                held5 = 0.0;
                            } else {
                                var held = (Sys.time() - controller6.parent.pressTimers[key6] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS);
                                held5 = held < 0.0 ? 0.0 : (held > 1.0 ? 1.0 : held);
                            }
                            fx2.longPress(focused, 0.0, held5, 15641617);
                        }
                        var controller8: tool.Controller.ControllerAccess = this.controller;
                        var value5 = !controller8.isInputLocked() && controller8.parent.framePresses[6] == 2 || this.controller.isPressed(35);
                        if (value5) {
                            var cd6: tool.Cooldown = this.cd;
                            cd6._setF(-1855979520, 99999.0 * this.cd.baseFps, false);
                            this.activateFocus(true);
                        }
                    } else {
                        if (Main.ME.options.longActivateBind == 1) {
                            var controller9: tool.Controller.ControllerAccess = this.controller;
                            var isPressed: Bool = controller9.isPressed(35);
                            if (isPressed) {
                                this.activateFocus(true);
                            }
                        }
                    }
                    var controller10: tool.Controller.ControllerAccess = this.controller;
                    if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                        if (controller10.parent.framePresses[6] == 1) {
                            this.activateFocus(false);
                        }
                    }
                } else {
                    var controller11: tool.Controller.ControllerAccess = this.controller;
                    var isPressed2: Bool = controller11.isPressed(6);
                    if (isPressed2) {
                        this.activateFocus(false);
                    }
                }
            }
        } else {
            if (this.inventory.hasWeaponInBackpack()) {
                var controller12: tool.Controller.ControllerAccess = this.controller;
                var key12 = 6;
                var flag11: Bool;
                if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                    var held6: Float;
                    if (controller12.parent.framePresses[key12] > 0 || controller12.parent.pressTimers[key12] < 0.0) {
                        held6 = 0.0;
                    } else {
                        var held = (Sys.time() - controller12.parent.pressTimers[key12] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS);
                        held6 = held < 0.0 ? 0.0 : (held > 1.0 ? 1.0 : held);
                    }
                    flag11 = held6 > 0.0;
                } else {
                    flag11 = false;
                }
                if (flag11 && !this._level.game.hasCinematic()) {
                    this.lockControlsS(0.1);
                    if (!this.cd.fastCheck.exists(-1855979520)) {
                        var fx3: Fx = this._level.fx;
                        var controller13: tool.Controller.ControllerAccess = this.controller;
                        var key13 = 6;
                        var held7: Float;
                        if (controller13.parent.framePresses[key13] > 0 || controller13.parent.pressTimers[key13] < 0.0) {
                            held7 = 0.0;
                        } else {
                            var held = (Sys.time() - controller13.parent.pressTimers[key13] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS);
                            held7 = held < 0.0 ? 0.0 : (held > 1.0 ? 1.0 : held);
                        }
                        fx3.longPress(this, 0.0, held7, 15641617);
                    }
                    var cd7: tool.Cooldown = this.cd;
                    cd7._setF(-1860173824, 99.0 * this.cd.baseFps, false);
                }
                var controller14: tool.Controller.ControllerAccess = this.controller;
                if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                    if (controller14.parent.framePresses[6] == 2 && !this._level.game.hasCinematic()) {
                        var cd8: tool.Cooldown = this.cd;
                        cd8._setF(-1855979520, 99999.0 * this.cd.baseFps, false);
                        var bpItem: tool.InventItem = this.dropAndUpdateItem(this.inventory.getBackpackWeapon());
                        var user: User = (this._level == null ? null : this._level.game.user);
                        if (user.tutorial.complete("dropBackpack") && this.tutoTip != null) {
                            this.tutoTip.hide();
                        }
                        if (bpItem != null) {
                            (new en.inter.ItemDrop(this._level, this.cx, this.cy, bpItem, false, false)).init();
                        }
                    }
                }
            }
        }
    }

    public function resetHeadMode(): Void {
        this.heroHead.resetHeadMode();
    }

    public function lockControlsF(frames: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames2: Float = Math.ffloor(frames * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(255852544);
        if (get2 != null && frames2 < get2.frames) {
            return;
        }
        if (frames2 <= 0.0 && get2 != null) {
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        } else {
            if (get2 != null) {
                get2.frames = frames2;
            } else {
                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(255852544, frames2);
                cd2.fastCheck.set(255852544, cdInst);
                cd2.cdList.push(cdInst);
            }
        }
    }

    public function lockControlsS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(255852544);
        if (get2 != null && frames < get2.frames) {
            return;
        }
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
                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(255852544, frames);
                cd2.fastCheck.set(255852544, cdInst);
                cd2.cdList.push(cdInst);
            }
        }
    }

    public function lockControlFromSkill(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(174063616);
        if (get2 == null || !(frames < get2.frames)) {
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
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(174063616, frames);
                    cd2.fastCheck.set(174063616, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function cancelSkillControlLock(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(174063616);
    }

    public function applyHudLockFade(): Void {
        this.weaponsManager.applyHudLockFade();
        this.activeSkillsManager.applyHudLockFade();
    }

    public function controlsLocked(isMenu: Bool = false): Bool {
        var flag: Bool;
        if (!this.destroyed && this.awake && this._level != null && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(255852544) && (isMenu || !this.cd.fastCheck.exists(174063616))) {
            var controller: tool.Controller.ControllerAccess = this.controller;
            flag = controller.manualLock || controller.parent.isLocked || controller.parent.exclusiveId != null && controller.parent.exclusiveId != controller.id || Sys.time() < controller.parent.suspendTimer;
        } else {
            flag = true;
        }
        if (!flag && !super.isUnconscious()) {
            var levelMap: LevelMap;
            if (!isMenu) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
            } else {
                return false;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var collision: Int;
            if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                collision = levelMap.collisions[cx2 + cy2 * levelMap.wid];
            } else {
                return false;
            }
            return collision & 64 != 0;
        }
        return true;
    }

    public function moveControlled(): Bool {
        return this.cd.fastCheck.exists(1231028224);
    }

    public override function kill(): Void {
        if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
            super.kill();
            return;
        }
        this.deathRespawn();
    }

    public override function onDie(): Void {
        var userUserStats: UserStats;
        var lastAtkDataSource: en.Mob;
        var userUserStats2: UserStats;
        var userUserStats3: UserStats;
        var userUserStats4: UserStats;
        var userUserStats5: UserStats;
        var user: User;
        var aspectToUnlock: Rows.ItemRow2;
        this.onHeroDie();
        super.onDie();
        tool.log.LogUtils.logInformation("Hero died", cast { fileName: "src/en/Hero.hx", lineNumber: 3393, className: "en.Hero", methodName: "onDie" });
        if (this.lastAtkData != null) {
            var rtBatchAttack = this.lastAtkData;
            if (rtBatchAttack.source != null && Std.is(rtBatchAttack.source, en.Mob)) {
                userUserStats = this._level.game.user.userStats;
                lastAtkDataSource = (cast this.lastAtkData.source : en.Mob);
                if (lastAtkDataSource._infos == null) {
                    lastAtkDataSource._infos = Data.mob.byId.get(lastAtkDataSource.type);
                }
                userUserStats.killedByMob(lastAtkDataSource._infos.id);
            } else {
                var rtBatchAttack = this.lastAtkData;
                if (rtBatchAttack.source != null && Std.is(rtBatchAttack.source, en.LevelTrap)) {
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
                        if (this._level.game.data.heroInfection >= this.getInfectionMax() && this.lastAtkData.dmgType == DamageType.Poison) {
                            userUserStats5 = this._level.game.user.userStats;
                            userUserStats5.deathByInfection++;
                        }
                    }
                }
            }
        }
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        user.consecutiveCompletedRuns = 0;
        this.clearFocus();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(671088640);
        this.startDeathCine();
        HUD.ME.hide(null);
        this._level.game.killTwitchVotes(null);
        pr.ModEventManager.get_instance().heroDies();
        Audio.ME.playUIEvent(hxd.Res.load(this.get_infos().sounds.death).toSound(), null);
        if (!this._level.game.isTraining()) {
            var lockedAspects: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
            for (item in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
                if (item.group == 15 && !pr.Game.ME.user.itemMeta.hasUnlockedItem(item.id)) {
                    lockedAspects.push(item);
                }
            }
            if (lockedAspects.length > 0) {
                aspectToUnlock = lockedAspects[Std.random(lockedAspects.length)];
                pr.Game.ME.user.itemMeta.unlockItem(aspectToUnlock.id);
            }
        }
    }

    public function startDeathCine(): Void {
        if (this.hasAPurpleSkin()) {
            new HeroDeathDLCP(this, this.cd.fastCheck.exists(264241152));
        } else {
            new HeroDeath(this, this.cd.fastCheck.exists(264241152));
        }
    }

    public function fullHeal(): Void {
        super.removeAllAffects(44);
        this.heal(this.maxLife);
        this.heroSignals.fullHealSignal.dispatch();
    }

    public override function get_weight(): Float {
        if (this.life <= 0) {
            return 0.0;
        }
        if (this.affects[48].length > 0) {
            return 0.0;
        }
        return super.get_weight();
    }

    public function drawTrail(col: Int, add: Null<Bool> = true, alpha: Null<Float> = 0.35): Void {
        var t: HSprite = this.trail[this.curTrail];
        this.curTrail++;
        var curTrail: Int = this.curTrail;
        if (curTrail >= this.trail.length) {
            this.curTrail = 0;
        }
        this.copyTrail(this.spr, t);
        var tColor: h3d.Vector = t.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | col;
        tColor.x = (n >> 16 & 255) / 255.0;
        tColor.y = (n >> 8 & 255) / 255.0;
        tColor.z = (n & 255) / 255.0;
        tColor.w = (n >>> 24) / 255.0;
        var add2: h2d.BlendMode = (cast(add, Bool) ? h2d.BlendMode.Add : h2d.BlendMode.Alpha);
        t.blendMode = add2;
        t.set_visible(true);
        t.alpha = cast(alpha, Float);
    }

    public function copyTrail(from: HSprite, to: HSprite): Void {
        to.set_visible(to.x != from.x || to.y != from.y);
        to.x = from.x;
        to.y = from.y;
        var fromGroupName: String = from.groupName;
        var fromFrame: Int = from.frame;
                to.set(null, fromGroupName, fromFrame);
        to.scaleX = from.scaleX;
        to.scaleY = from.scaleY;
    }

    public function blink(frames: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1514143744, frames, false);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        super.setAffectS(x, sec, val, ignoreResist);
    }

    public override function refreshIcons(): Void {
        super.refreshIcons();
        if (this.icons == null) {
            return;
        }
        if (this._level.game.data.heroInfection >= this.getInfectionMax()) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var sbUi: HSpriteBatch = this._level.sbUi;
            if (sbUi.tile.isDisposed() && assetsGameElements.pages.length == 1) {
                sbUi.tile.setTexture(assetsGameElements.pages[0].innerTex);
            }
            var i: HSpriteBE = new HSpriteBE(sbUi, assetsGameElements, "affectInfectionFull", 0);
            var iPivot: SpritePivot = i.pivot;
            iPivot.centerFactorX = 0.0;
            iPivot.centerFactorY = 0.0;
            iPivot.usingFactor = true;
            iPivot.isUndefined = false;
            i.updateTile();
            var iPivot2: SpritePivot = i.pivot;
            iPivot2.centerFactorX = 0.5;
            iPivot2.centerFactorY = 0.5;
            iPivot2.usingFactor = true;
            iPivot2.isUndefined = false;
            i.updateTile();
            this.icons.push(new StatusIcon(i));
        }
    }

    public override function getAffectResist(a: Null<Int>): Float {
        if (a == 8) {
            if (!this.weaponsManager.hasChargingUninterruptibleWeapon()) {
                if (this.affects[134].length > 0) {
                    return 1.0;
                }
            } else {
                return 1.0;
            }
        }
        return super.getAffectResist(a);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 96 && !isActive) {
            if (this.lastParryShield != null && !this.lastParryShield.destroyed) {
                this.lastParryShield.onShieldEndParry();
            }
            this.lastParryShield = null;
        }
        if (x == 124) {
            if (isActive) {
                super.initIceClones();
                for (c in this.iceClones) {
                    c.e.set_visible(true);
                }
            } else {
                if (this.affects[124].length <= 0) {
                    for (c in this.iceClones) {
                        c.e.set_visible(false);
                    }
                }
            }
        }
        if (x == 132 && !isActive) {
            this._level.game.hud.comboCount.reset();
        }
        if (isActive && x == 8) {
            this.blink(super.getHighestAffectDurationF(x));
        }
        this.mainSkillsManager.onAffectChange(x, isActive);
        this.weaponsManager.onAffectChange(x, isActive);
        if (x == 124) {
            if (isActive) {
                super.initIceClones();
                for (c in this.iceClones) {
                    c.e.set_visible(true);
                }
            } else {
                for (c in this.iceClones) {
                    c.e.set_visible(false);
                }
            }
        }
        if (x == 0 && isActive) {
            this._level.lAudio.playEvent(hxd.Res.load(this.get_infos().sounds.duck).toSound(), 0.5, null, null);
        }
        if (x == 72 || x == 69 || x == 71 || x == 70 || x == 78) {
            if (isActive) {
                this._level.fx.speedComboChange(this, true);
                this.customStatuses.remove("affectSpeedUp");
                this.refreshIcons();
                this.customStatuses.push("affectSpeedUp");
                this.refreshIcons();
            } else {
                this._level.fx.speedComboChange(this, false);
                if (!this.hasAnySpeedBuff()) {
                    this.customStatuses.remove("affectSpeedUp");
                    this.refreshIcons();
                }
            }
        }
    }

    public function updateBodyHeight(): Void {
        var flag: Bool;
        if (this.affects[1].length <= 0) {
            var flag2: Bool;
            if (this._level != null) {
                var levelMap: level.LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: level.LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap3: level.LevelMap;
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            var cx3: Int;
                            cx3 = this.cx;
                            var cy2: Int;
                            cy2 = this.cy;
                            flag2 = cx3 >= 0 && cx3 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei && levelMap3.collisions[cx3 + cy2 * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = flag2 && this.affects[0].length > 0;
        } else {
            flag = true;
        }
        if (!flag && !this.mainSkillsManager.shouldHaveSmallHitbox()) {
            var flag3: Bool;
            if (this.smallHitbox) {
                if (this._level != null) {
                    var levelMap4: level.LevelMap;
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    if (levelMap4 != null) {
                        var levelMap5: level.LevelMap;
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        var cx4: Int;
                        cx4 = this.cx;
                        var n2: Int;
                        n2 = this.cy + 1;
                        if ((cx4 >= 0 && cx4 < levelMap5.wid && n2 >= 0 && n2 < levelMap5.hei ? levelMap5.collisions[cx4 + n2 * levelMap5.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag3 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var levelMap6: level.LevelMap;
                                if (this._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = this._level.map;
                                }
                                var cx5: Int;
                                cx5 = this.cx;
                                var cy3: Int;
                                cy3 = this.cy;
                                flag3 = cx5 >= 0 && cx5 < levelMap6.wid && cy3 >= 0 && cy3 < levelMap6.hei && levelMap6.collisions[cx5 + cy3 * levelMap6.wid] & 512 != 0;
                            } else {
                                flag3 = false;
                            }
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var frames: Float;
                frames = Math.ffloor(0.13 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = cd2.fastCheck.get(-1835008000);
                if (get2 == null || !(frames < get2.frames) || !false) {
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
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(-1835008000, frames);
                            cd2.fastCheck.set(-1835008000, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            this.smallHitbox = false;
            if (!this.cd.fastCheck.exists(-1835008000)) {
                this.radius = 16.799999999999997;
                this.hei = this.bodyHei * 24.0;
            }
        } else {
            this.radius = 12.0;
            this.hei = this.crouchHei * 24.0;
            this.smallHitbox = true;
        }
    }

    public function isExplorersInstinctActive(): Bool {
        var lvl: pr.Level = pr.Game.ME.subLevels[0];
        if (lvl != null && lvl.map != null && pr.Game.ME.user.itemMeta.hasPermanentItem("ExploKey") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked("ExploKey"))) {
            var rooms: Array<Room> = ([] : Array<Room>);
            for (room in lvl.map.rooms) {
                if (!room.isInZBranch()) {
                    rooms.push(room);
                }
            }
            var mapRooms: Array<Room> = rooms;
            var rooms2: Array<Room> = ([] : Array<Room>);
            for (room2 in rooms) {
                if (room2.revealed) {
                    rooms2.push(room2);
                }
            }
            return rooms2.length / mapRooms.length >= cast((cast Data.item.byId.get("ExploKey") : Rows.ItemRow2).props.prct, Float);
        }
        return false;
    }

    public override function onEnterRoom(r: Room): Void {
    super.onEnterRoom(r);
    switch (r.rType) {
        case "Shop", "ShopMimic":
            if (Main.ME.options.playShopMusic) {
                var music: hxd.res.Sound;
                music = this.getCurrentShopMusic(r.merchant);
                Audio.ME.overrideMusic(music, null, 1.33);
            }
    }
    switch (r.rTemplate) {
        case "BankElevatorHub":
        case "DockToShipwreck":
            Audio.ME.overrideMusic(tool.MusicManager.get("Cliff", null), null, 2.5);
        case "HyperLightDrifterRoom", "SaveRoom":
            Audio.ME.overrideMusicVolume(0.0, 1.0);
    }
    var flagGen: Null<Int>;
    var flagLoot: Null<Int>;
    var flagGameplay: Null<Int>;
    var flagMeta: Null<Int>;
    var flagVisual: Null<Int>;
    flagGen = null;
    flagLoot = null;
    flagGameplay = null;
    flagMeta = 0;
    flagVisual = null;
    var flag: Bool;
    if (!r.revealed && !pr.Game.ME.isScoring()) {
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var infosGroup: Int = levelMap.infos.group;
        if (infosGroup != 1) {
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            infosFlagsProps = levelMap2.infos.flagsProps;
            var flag2: Bool;
            if (flagGen != null) {
                flag2 = infosFlagsProps.genFlags & 1 << cast(flagGen, Int) != 0;
            } else {
                if (flagLoot != null) {
                    flag2 = infosFlagsProps.lootFlags & 1 << cast(flagLoot, Int) != 0;
                } else {
                    if (flagGameplay != null) {
                        flag2 = infosFlagsProps.gameplayFlags & 1 << cast(flagGameplay, Int) != 0;
                    } else {
                        if (flagMeta != null) {
                            flag2 = infosFlagsProps.metaFlags & 1 << cast(flagMeta, Int) != 0;
                        } else {
                            flag2 = flagVisual == null || infosFlagsProps.visualFlags & 1 << cast(flagVisual, Int) != 0;
                        }
                    }
                }
            }
            flag = !flag2;
        } else {
            flag = false;
        }
    } else {
        flag = false;
    }
    if (flag) {
        var levelMap3: LevelMap;
        if (this._level == null) {
            levelMap3 = null;
        } else {
            levelMap3 = this._level.map;
        }
        if (levelMap3.infos.id != "Challenge") {
            var user: User;
            if (this._level == null) {
                user = null;
            } else {
                user = this._level.game.user;
            }
            if (user.itemMeta.hasPermanentItem("ExploKey") && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.itemIsLocked("ExploKey"))) {
                r.revealed = true;
                if (this.isExplorersInstinctActive()) {
                    this.triggerExplorerInstinct();
                }
            }
        }
    }
}

    public function getCurrentShopMusic(merchant: MerchantData): hxd.res.Sound {
        if (merchant != null) {
            switch (merchant.type) {
                case Mini, Actives:
                    if ((this._level == null ? null : this._level.map).infos.props.defaultShopMusic != null) {
                        return tool.MusicManager.get((this._level == null ? null : this._level.map).infos.props.defaultShopMusic, null);
                    }
                    return tool.MusicManager.get("shop_loop1", null);
                case Heals:
                    if ((this._level == null ? null : this._level.map).infos.props.healShopMusic != null) {
                        return tool.MusicManager.get((this._level == null ? null : this._level.map).infos.props.healShopMusic, null);
                    }
                    return tool.MusicManager.get("shop_loop_food", null);
                case Weapons:
                    if ((this._level == null ? null : this._level.map).infos.props.weaponShopMusic != null) {
                        return tool.MusicManager.get((this._level == null ? null : this._level.map).infos.props.weaponShopMusic, null);
                    }
                    return tool.MusicManager.get("shop_loop_forge", null);
                default:
            }
        }
        if ((this._level == null ? null : this._level.map).infos.props.defaultShopMusic != null) {
            return tool.MusicManager.get((this._level == null ? null : this._level.map).infos.props.defaultShopMusic, null);
        }
        return tool.MusicManager.get("shop_loop1", null);
    }

    public function triggerExplorerInstinct(feedback: Bool = true): Void {
        if (feedback) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/active/active_map_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this._level.fx.dispShockWave(this.get_headX(), this.get_headY(), 240.0, null, null);
            this._level.game.log.text(Lang.t.get("Instinct de l'explorateur",null), null, null, null);
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        for (r in levelMap.rooms) {
            r.revealed = true;
        }
        this._level.game.hud.minimap.forceRenderRooms();
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (Std.is(e2, en.Mob)) {
                if (e2.affects[81].length <= 0) {
                    this._level.game.hud.minimap.track(e2, null, ((cast e2 : en.Mob).hasImportantLoot() ? "affectStar" : "skull"), null, null, null, null, null);
                }
            }
        }
    }

    public override function onLeaveRoom(r: Room): Void {
        super.onLeaveRoom(r);
        var rRType: String = r.rType;
        switch (rRType) {
            case "Entrance":
                if (this._level.game.isScoring() && !this._level.game.scoring.started) {
                    this._level.game.scoring.started = true;
                    this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.0, null, null);
                    this._level.game.log.text(Lang.t.get("C'est parti !",null), 12898011, null, null);
                    var audioRecv = Audio.ME;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/daily_start1.wav", hxd.res.Sound) : hxd.res.Sound));
                }
            case "Shop", "ShopMimic":
                Audio.ME.stopOverrideMusic(1.33);
        }
        var rRTemplate: String = r.rTemplate;
        switch (rRTemplate) {
            case "DockToShipwreck":
                Audio.ME.stopOverrideMusic(1.33);
            case "HyperLightDrifterRoom", "SaveRoom":
                Audio.ME.overrideMusicVolume(1.0, 1.0);
        }
    }

    public function triggerOnUseAffixes(i: tool.InventItem): Void {
        if (i.hasAffix("GlobalShieldOnUse")) {
            this.setAffectS(28, cast((cast Data.affix.byId.get("GlobalShieldOnUse") : Rows.AffixRow).props.duration, Float));
        }
        if (i.hasAffix("RunSpeedOnUse")) {
            this.setAffectS(69, cast((cast Data.affix.byId.get("RunSpeedOnUse") : Rows.AffixRow).props.duration, Float));
        }
        var inf: Rows.AffixRow;
        if (i.hasAffix("HealOnUse")) {
            inf = Data.affix.byId.get("HealOnUse");
            new pow.Heal(this, Std.int(this.maxLife * cast(inf.props.prct, Float)), cast 2, null);
        }
        if (i.hasAffix("OilOnUse")) {
            inf = Data.affix.byId.get("OilOnUse");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.radius, Float)), function(x: Int, y: Int) {this._level.addAreaAffectS(x, y, cast(inf.props.aoeDuration, Float), 94, cast(inf.props.aoeDuration, Float), 0.0, null);
});
        }
        if (i.hasAffix("PoisonOnUse")) {
            var inf2: Rows.AffixRow = Data.affix.byId.get("PoisonOnUse");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (x, inf) -> {
        if (this.sightCheckCase(x, inf, false, null)) {
            this._level.addAreaAffectS(x, inf, cast(inf2.props.aoeDuration, Float), 90, cast(inf2.props.duration, Float), Const.scaleHeroValueToTier(inf2.props.dps, this.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus()), null);
        }
        return;
    });
        }
        if (i.hasAffix("FireOnUse")) {
            var inf2: Rows.AffixRow = Data.affix.byId.get("FireOnUse");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (x, inf) -> {
        if (this.sightCheckCase(x, inf, false, null)) {
            this._level.addAreaAffectS(x, inf, cast(inf2.props.aoeDuration, Float), 88, cast(inf2.props.duration, Float), Const.scaleHeroValueToTier(inf2.props.dps, this.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus()), null);
        }
        return;
    });
        }
        if (i.hasAffix("OilAndFireOnUse")) {
            var inf2: Rows.AffixRow = Data.affix.byId.get("OilAndFireOnUse");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (inf, y2) -> this._level.addAreaAffectS(inf, y2, cast(inf2.props.aoeDuration, Float), 94, cast(inf2.props.aoeDuration, Float), 0.0, null));
            this._level.addTickAreaAffectS(this.cx, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy), 88, cast(inf2.props.duration, Float), Const.scaleHeroValueToTier(inf2.props.dps, super.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus()));
        }
        if (i.hasAffix("LightningAoe")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("LightningAoe");
            this.setAffectS(114, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps * cast(inf.props.coolDown, Float), super.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus()), null);
        }
        if (i.hasAffix("AmmoBackOnUse")) {
            for (ammo in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                ammo.fallFromEntity(false);
            }
        }
    }

    public function triggerOnStopAffixes(i: tool.InventItem): Void {
        var pickFlag0: Bool = false;
        var pickFlag1: Bool = false;
        var pickLimit: Null<Int> = null;
        var inf: Rows.AffixRow;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        if (i.hasAffix("IceOnStop")) {
            inf = Data.affix.byId.get("IceOnStop");
            this._level.fx.frostNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0, null);
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e1 == null) {
                        value2 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = this.cx;
                        var cx3: Float;
                        cx3 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var value3: Float;
                        value3 = cx3 + this.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var value4: Float;
                        value4 = value3 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var value5: Float;
                        value5 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * this.hei;
                        var e1Cy2: Int;
                        e1Cy2 = e1.cy;
                        var e1Cy3: Float;
                        e1Cy3 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var value7: Float;
                        value7 = e1Cy3 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var value8: Float;
                        value8 = value7 - 0.020833333333333332 * e1.hei;
                        value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    value = Math.sqrt(value2);
                }
                var infProps: Rows.AffixRowProps;
                infProps = inf.props;
                var flag: Bool;
                if (cast(inf.props.radius, Float) >= value) {
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var flag2: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        flag2 = false;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var e1Cx3: Int;
                        e1Cx3 = e1.cx;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy >= 0 && e1Cy < levelMap.hei) {
                            var wid2: Int;
                            wid2 = levelMap.wid;
                            flag2 = levelMap.collisions[e1Cx3 + e1Cy * levelMap.wid] & 1 != 0;
                        } else {
                            flag2 = true;
                        }
                    }
                    if (flag2) {
                        var e1Cx4: Int;
                        e1Cx4 = e1.cx;
                        var n: Int;
                        n = e1.cx - 1;
                        var e1Cy4: Int;
                        e1Cy4 = e1.cy;
                        flag = super.sightCheckCase(n, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var n2: Int;
                        n2 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var value9: Float;
                        value9 = (cy5 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var n3: Int;
                        n3 = Std.int((value9 - this.hei * 0.5) / 24.0);
                        var e1Cx5: Int;
                        e1Cx5 = e1.cx;
                        var e1Cx6: Float;
                        e1Cx6 = e1.cx;
                        var e1Xr2: Float;
                        e1Xr2 = e1.xr;
                        var n4: Int;
                        n4 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                        var e1Cy5: Int;
                        e1Cy5 = e1.cy;
                        var e1Cy6: Float;
                        e1Cy6 = e1.cy;
                        var e1Yr2: Float;
                        e1Yr2 = e1.yr;
                        var value10: Float;
                        value10 = (e1Cy6 + e1.yr) * 24.0;
                        var e1Hei2: Float;
                        e1Hei2 = e1.hei;
                        var n5: Int;
                        n5 = Std.int((value10 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n6: Int;
                            n6 = n2;
                            var n7: Int;
                            n7 = n3;
                            var n8: Int;
                            n8 = n4;
                            var n9: Int;
                            n9 = n5;
                            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap3: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n10: Int;
                            var collision: Int;
                            var flag3: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                var flag4: Bool;
                                if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                    var wid3: Int;
                                    wid3 = levelMap2.wid;
                                    flag4 = levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0;
                                } else {
                                    flag4 = true;
                                }
                                if (flag4) {
                                    var wid5: Int;
                                    wid5 = levelMap2.wid;
                                    if (levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = this._level.map;
                                            }
                                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                                collisions = cast levelMap3.collisions;
                                                wid = levelMap3.wid;
                                                n10 = n2 + n3 * wid;
                                                collision = collisions[n10];
                                                if (collision & 8 != 0) {
                                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                                        flag3 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                                    } else {
                                                        flag3 = true;
                                                    }
                                                } else {
                                                    flag3 = false;
                                                }
                                            } else {
                                                flag3 = false;
                                            }
                                        } else {
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = this._level.map;
                                    }
                                    if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                        collisions = cast levelMap3.collisions;
                                        wid = levelMap3.wid;
                                        n10 = n2 + n3 * wid;
                                        collision = collisions[n10];
                                        if (collision & 8 != 0) {
                                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                                flag3 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag3 = true;
                                            }
                                        } else {
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            }
                            var flag5: Bool;
                            if (!flag3) {
                                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                wid6 = levelMap4.wid;
                                var n11: Int;
                                n11 = n2 + n3 * levelMap4.wid;
                                if (n11 >= levelMap4.fastSpots.length) {
                                    flag5 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap4.fastSpots;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap4.fastSpots[n11];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                                }
                            } else {
                                flag5 = true;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                                var levelMap6: LevelMap;
                                var collisions2: Array<Int>;
                                var wid28: Int;
                                var n12: Int;
                                var collision2: Int;
                                var flag7: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                    var flag8: Bool;
                                    if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                        var wid7: Int;
                                        wid7 = levelMap5.wid;
                                        flag8 = levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                    if (flag8) {
                                        var wid8: Int;
                                        wid8 = levelMap5.wid;
                                        if (levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap6 = null;
                                                } else {
                                                    levelMap6 = this._level.map;
                                                }
                                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                                    collisions2 = cast levelMap6.collisions;
                                                    wid28 = levelMap6.wid;
                                                    n12 = n4 + n5 * wid28;
                                                    collision2 = collisions2[n12];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                                            flag7 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                        } else {
                                                            flag7 = true;
                                                        }
                                                    } else {
                                                        flag7 = false;
                                                    }
                                                } else {
                                                    flag7 = false;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            levelMap6 = null;
                                        } else {
                                            levelMap6 = this._level.map;
                                        }
                                        if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                            collisions2 = cast levelMap6.collisions;
                                            wid28 = levelMap6.wid;
                                            n12 = n4 + n5 * wid28;
                                            collision2 = collisions2[n12];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                                    flag7 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag7 = true;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                }
                                var flag9: Bool;
                                if (!flag7) {
                                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    wid9 = levelMap7.wid;
                                    var n13: Int;
                                    n13 = n4 + n5 * levelMap7.wid;
                                    if (n13 >= levelMap7.fastSpots.length) {
                                        flag9 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[n13];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                    }
                                } else {
                                    flag9 = true;
                                }
                                flag6 = !flag9;
                            } else {
                                flag6 = true;
                            }
                            if (flag6) {
                                flag = false;
                            } else {
                                var n14: Int;
                                n14 = n5 - n3;
                                var n15: Int;
                                n15 = n4 - n2;
                                var n16: Int;
                                n16 = (n14 < 0 ? -n14 : n14);
                                var n17: Int;
                                n17 = (n15 < 0 ? -n15 : n15);
                                var flag10: Bool;
                                flag10 = n16 > n17;
                                if (flag10) {
                                    n6 = n3;
                                    n7 = n2;
                                    n8 = n5;
                                    n9 = n4;
                                }
                                if (n8 < n6) {
                                    var n18: Int;
                                    n18 = n6;
                                    n6 = n8;
                                    n8 = n18;
                                    var n19: Int;
                                    n19 = n7;
                                    n7 = n9;
                                    n9 = n19;
                                }
                                var n20: Int;
                                n20 = n8 - n6;
                                var n21: Int;
                                n21 = n9 - n7;
                                var n22: Int;
                                var n23: Int = (n21 < 0 ? -n21 : n21);
                                n22 = Math.floor(n23);
                                var n24: Int;
                                n24 = Math.floor(n20 / 2.0);
                                var n25: Int;
                                n25 = n7;
                                var n26: Int;
                                n26 = (n7 < n9 ? 1 : -1);
                                var flag11: Bool;
                                flag11 = true;
                                if (flag10) {
                                    var n27: Int;
                                    n27 = n8 + 1;
                                    for (i2 in n6...n27) {
                                        var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap9: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid29: Int;
                                        var n28: Int;
                                        var collision3: Int;
                                        var flag12: Bool;
                                        if (n25 >= 0 && n25 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei) {
                                            var flag13: Bool;
                                            if (n25 >= 0 && n25 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei) {
                                                var wid4: Int;
                                                wid4 = levelMap8.wid;
                                                flag13 = levelMap8.collisions[n25 + i2 * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag13 = true;
                                            }
                                            if (flag13) {
                                                var wid10: Int;
                                                wid10 = levelMap8.wid;
                                                if (levelMap8.collisions[n25 + i2 * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (this._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = this._level.map;
                                                        }
                                                        if (n25 >= 0 && n25 < levelMap9.wid && i2 >= 0 && i2 < levelMap9.hei) {
                                                            collisions3 = cast levelMap9.collisions;
                                                            wid29 = levelMap9.wid;
                                                            n28 = n25 + i2 * wid29;
                                                            collision3 = collisions3[n28];
                                                            if (collision3 & 8 != 0) {
                                                                if (levelMap9.hasColl(n25, i2 + 1)) {
                                                                    flag12 = ({ var probeY: Int = i2 - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; });
                                                                } else {
                                                                    flag12 = true;
                                                                }
                                                            } else {
                                                                flag12 = false;
                                                            }
                                                        } else {
                                                            flag12 = false;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = this._level.map;
                                                }
                                                if (n25 >= 0 && n25 < levelMap9.wid && i2 >= 0 && i2 < levelMap9.hei) {
                                                    collisions3 = cast levelMap9.collisions;
                                                    wid29 = levelMap9.wid;
                                                    n28 = n25 + i2 * wid29;
                                                    collision3 = collisions3[n28];
                                                    if (collision3 & 8 != 0) {
                                                        if (levelMap9.hasColl(n25, i2 + 1)) {
                                                            flag12 = ({ var probeY: Int = i2 - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag12 = true;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        }
                                        var flag14: Bool;
                                        if (!flag12) {
                                            var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            wid11 = levelMap10.wid;
                                            var n29: Int;
                                            n29 = n25 + i2 * levelMap10.wid;
                                            if (n29 >= levelMap10.fastSpots.length) {
                                                flag14 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[n29];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag14 = true; } else { flag14 = false; }
                                            }
                                        } else {
                                            flag14 = true;
                                        }
                                        if (!flag14) {
                                            flag11 = false;
                                            break;
                                        }
                                        var n30: Int;
                                        n30 = n24 - n22;
                                        n24 = n30;
                                        if (n30 < 0) {
                                            n25 += n26;
                                            n24 += n20;
                                        }
                                    }
                                } else {
                                    var n31: Int;
                                    n31 = n8 + 1;
                                    for (i3 in n6...n31) {
                                        var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap12: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid30: Int;
                                        var n32: Int;
                                        var collision4: Int;
                                        var flag15: Bool;
                                        if (i3 >= 0 && i3 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                            var flag16: Bool;
                                            if (i3 >= 0 && i3 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                                var wid12: Int;
                                                wid12 = levelMap11.wid;
                                                flag16 = levelMap11.collisions[i3 + n25 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag16 = true;
                                            }
                                            if (flag16) {
                                                var wid13: Int;
                                                wid13 = levelMap11.wid;
                                                if (levelMap11.collisions[i3 + n25 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (this._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = this._level.map;
                                                        }
                                                        if (i3 >= 0 && i3 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                                            collisions4 = cast levelMap12.collisions;
                                                            wid30 = levelMap12.wid;
                                                            n32 = i3 + n25 * wid30;
                                                            collision4 = collisions4[n32];
                                                            if (collision4 & 8 != 0) {
                                                                if (levelMap12.hasColl(i3, n25 + 1)) {
                                                                    flag15 = ({ var probeY: Int = n25 - 1; i3 >= 0 && i3 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i3 + probeY * levelMap12.wid] & 512 != 0; });
                                                                } else {
                                                                    flag15 = true;
                                                                }
                                                            } else {
                                                                flag15 = false;
                                                            }
                                                        } else {
                                                            flag15 = false;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = true;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = this._level.map;
                                                }
                                                if (i3 >= 0 && i3 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                                    collisions4 = cast levelMap12.collisions;
                                                    wid30 = levelMap12.wid;
                                                    n32 = i3 + n25 * wid30;
                                                    collision4 = collisions4[n32];
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap12.hasColl(i3, n25 + 1)) {
                                                            flag15 = ({ var probeY: Int = n25 - 1; i3 >= 0 && i3 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i3 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag15 = true;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        }
                                        var flag17: Bool;
                                        if (!flag15) {
                                            var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            wid14 = levelMap13.wid;
                                            var n33: Int;
                                            n33 = i3 + n25 * levelMap13.wid;
                                            if (n33 >= levelMap13.fastSpots.length) {
                                                flag17 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[n33];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag17 = true; } else { flag17 = false; }
                                            }
                                        } else {
                                            flag17 = true;
                                        }
                                        if (!flag17) {
                                            flag11 = false;
                                            break;
                                        }
                                        var n34: Int;
                                        n34 = n24 - n22;
                                        n24 = n34;
                                        if (n34 < 0) {
                                            n25 += n26;
                                            n24 += n20;
                                        }
                                    }
                                }
                                flag = flag11;
                            }
                        } else {
                            var n35: Int;
                            n35 = n2;
                            var n36: Int;
                            n36 = n3;
                            var n37: Int;
                            n37 = n4;
                            var n38: Int;
                            n38 = n5;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5)) {
                                var n39: Int;
                                n39 = n5 - n3;
                                var n40: Int;
                                n40 = n4 - n2;
                                var n41: Int;
                                n41 = (n39 < 0 ? -n39 : n39);
                                var n42: Int;
                                n42 = (n40 < 0 ? -n40 : n40);
                                var flag18: Bool;
                                flag18 = n41 > n42;
                                if (flag18) {
                                    n35 = n3;
                                    n36 = n2;
                                    n37 = n5;
                                    n38 = n4;
                                }
                                if (n37 < n35) {
                                    var n43: Int;
                                    n43 = n35;
                                    n35 = n37;
                                    n37 = n43;
                                    var n44: Int;
                                    n44 = n36;
                                    n36 = n38;
                                    n38 = n44;
                                }
                                var n45: Int;
                                n45 = n37 - n35;
                                var n46: Int;
                                n46 = n38 - n36;
                                var n47: Int;
                                var n48: Int = (n46 < 0 ? -n46 : n46);
                                n47 = Math.floor(n48);
                                var n49: Int;
                                n49 = Math.floor(n45 / 2.0);
                                var n50: Int;
                                n50 = n36;
                                var n51: Int;
                                n51 = (n36 < n38 ? 1 : -1);
                                var flag19: Bool;
                                flag19 = true;
                                if (flag18) {
                                    var n52: Int;
                                    n52 = n37 + 1;
                                    for (i4 in n35...n52) {
                                        var flag20: Bool;
                                        flag20 = isPositionEmptyWithoutOneWay(n50, i4);
                                        if (!flag20) {
                                            flag19 = false;
                                            break;
                                        }
                                        var n53: Int;
                                        n53 = n49 - n47;
                                        n49 = n53;
                                        if (n53 < 0) {
                                            n50 += n51;
                                            n49 += n45;
                                        }
                                    }
                                } else {
                                    var n54: Int;
                                    n54 = n37 + 1;
                                    for (i5 in n35...n54) {
                                        var flag21: Bool;
                                        flag21 = isPositionEmptyWithoutOneWay(i5, n50);
                                        if (!flag21) {
                                            flag19 = false;
                                            break;
                                        }
                                        var n55: Int;
                                        n55 = n49 - n47;
                                        n49 = n55;
                                        if (n55 < 0) {
                                            n50 += n51;
                                            n49 += n45;
                                        }
                                    }
                                }
                                flag = flag19;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
                if (flag && e1.canBeHitBy(this)) {
                    var infProps2: Rows.AffixRowProps;
                    infProps2 = inf.props;
                    e1.setAffectS(23, cast(inf.props.duration, Float));
                }
            }
        }
        if (i.hasAffix("FireOnStop")) {
            inf = Data.affix.byId.get("FireOnStop");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.radius, Float)), function(x: Int, y: Int) {if (this.sightCheckCase(x, y, (null : Null<Int>))) {
    var dmg: Float = Const.scaleHeroValueToTier(inf.props.dps, this.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus());
    this._level.addAreaAffectS(x, y, cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), dmg, null);
}
});
        }
        if (i.hasAffix("BleedOnStop")) {
            var inf2: Rows.AffixRow = Data.affix.byId.get("BleedOnStop");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (x, inf) -> {
        if (this.sightCheckCase(x, inf, (null : Null<Int>))) {
            var dmg: Float = Const.scaleHeroValueToTier(inf2.props.dps, this.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus());
            this._level.addAreaAffectS(x, inf, cast(inf2.props.aoeDuration, Float), 89, cast(inf2.props.duration, Float), dmg, null);
        }
        return;
    });
        }
        if (i.hasAffix("PoisonOnStop")) {
            var inf2: Rows.AffixRow = Data.affix.byId.get("PoisonOnStop");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (x, inf) -> {
        if (this.sightCheckCase(x, inf, (null : Null<Int>))) {
            var dmg: Float = Const.scaleHeroValueToTier(inf2.props.dps, this.getRelevantTierFor(i)) * (1.0 + i.getDamageBonus());
            this._level.addAreaAffectS(x, inf, cast(inf2.props.aoeDuration, Float), 90, cast(inf2.props.duration, Float), dmg, null);
        }
        return;
    });
        }
        if (i.hasAffix("PushOnStop")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("PushOnStop");
            this._level.fx.customMask(5417449, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0, null, null);
            this._level.fx.shockwave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.radius, Float) * 24.0);
            if (this._team == null) {
                e = null;
            } else {
                var team2: tool.Team;
                team2 = this._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var value11: Float;
                if (e1 == null) {
                    value11 = 99999.0;
                } else {
                    var value12: Float;
                    if (e1 == null) {
                        value12 = 99999.0;
                    } else {
                        var cx6: Int;
                        cx6 = this.cx;
                        var cx7: Float;
                        cx7 = this.cx;
                        var xr4: Float;
                        xr4 = this.xr;
                        var value13: Float;
                        value13 = cx7 + this.xr;
                        var e1Cx7: Int;
                        e1Cx7 = e1.cx;
                        var e1Cx8: Float;
                        e1Cx8 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var value14: Float;
                        value14 = value13 - (e1Cx8 + e1.xr);
                        var cy6: Int;
                        cy6 = this.cy;
                        var cy7: Float;
                        cy7 = this.cy;
                        var yr4: Float;
                        yr4 = this.yr;
                        var value15: Float;
                        value15 = cy7 + this.yr;
                        var hei4: Float;
                        hei4 = this.hei;
                        var value16: Float;
                        value16 = value15 - 0.020833333333333332 * this.hei;
                        var e1Cy7: Int;
                        e1Cy7 = e1.cy;
                        var e1Cy8: Float;
                        e1Cy8 = e1.cy;
                        var e1Yr3: Float;
                        e1Yr3 = e1.yr;
                        var value17: Float;
                        value17 = e1Cy8 + e1.yr;
                        var e1Hei3: Float;
                        e1Hei3 = e1.hei;
                        var value18: Float;
                        value18 = value17 - 0.020833333333333332 * e1.hei;
                        value12 = value14 * value14 + (value16 - value18) * (value16 - value18);
                    }
                    value11 = Math.sqrt(value12);
                }
                var inf3Props: Rows.AffixRowProps;
                inf3Props = inf.props;
                var flag22: Bool;
                if (cast(inf.props.radius, Float) >= value11) {
                    var is3: Bool;
                    is3 = Std.is(e1, en.inter.Door);
                    var flag23: Bool;
                    if (!is3 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        flag23 = false;
                    } else {
                        var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                        var e1Cx9: Int;
                        e1Cx9 = e1.cx;
                        var e1Cy9: Int;
                        e1Cy9 = e1.cy;
                        if (e1Cx9 >= 0 && e1Cx9 < levelMap14.wid && e1Cy9 >= 0 && e1Cy9 < levelMap14.hei) {
                            var wid15: Int;
                            wid15 = levelMap14.wid;
                            flag23 = levelMap14.collisions[e1Cx9 + e1Cy9 * levelMap14.wid] & 1 != 0;
                        } else {
                            flag23 = true;
                        }
                    }
                    if (flag23) {
                        var e1Cx10: Int;
                        e1Cx10 = e1.cx;
                        var n56: Int;
                        n56 = e1.cx - 1;
                        var e1Cy10: Int;
                        e1Cy10 = e1.cy;
                        flag22 = super.sightCheckCase(n56, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var cx8: Int;
                        cx8 = this.cx;
                        var cx9: Float;
                        cx9 = this.cx;
                        var xr5: Float;
                        xr5 = this.xr;
                        var n57: Int;
                        n57 = Std.int((cx9 + this.xr) * 24.0 / 24.0);
                        var cy8: Int;
                        cy8 = this.cy;
                        var cy9: Float;
                        cy9 = this.cy;
                        var yr5: Float;
                        yr5 = this.yr;
                        var value19: Float;
                        value19 = (cy9 + this.yr) * 24.0;
                        var hei5: Float;
                        hei5 = this.hei;
                        var n58: Int;
                        n58 = Std.int((value19 - this.hei * 0.5) / 24.0);
                        var e1Cx11: Int;
                        e1Cx11 = e1.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e1.cx;
                        var e1Xr4: Float;
                        e1Xr4 = e1.xr;
                        var n59: Int;
                        n59 = Std.int((e1Cx12 + e1.xr) * 24.0 / 24.0);
                        var e1Cy11: Int;
                        e1Cy11 = e1.cy;
                        var e1Cy12: Float;
                        e1Cy12 = e1.cy;
                        var e1Yr4: Float;
                        e1Yr4 = e1.yr;
                        var value20: Float;
                        value20 = (e1Cy12 + e1.yr) * 24.0;
                        var e1Hei4: Float;
                        e1Hei4 = e1.hei;
                        var n60: Int;
                        n60 = Std.int((value20 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n61: Int;
                            n61 = n57;
                            var n62: Int;
                            n62 = n58;
                            var n63: Int;
                            n63 = n59;
                            var n64: Int;
                            n64 = n60;
                            var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap16: LevelMap;
                            var collisions5: Array<Int>;
                            var wid31: Int;
                            var n65: Int;
                            var collision5: Int;
                            var flag24: Bool;
                            if (n57 >= 0 && n57 < levelMap15.wid && n58 >= 0 && n58 < levelMap15.hei) {
                                var flag25: Bool;
                                if (n57 >= 0 && n57 < levelMap15.wid && n58 >= 0 && n58 < levelMap15.hei) {
                                    var wid16: Int;
                                    wid16 = levelMap15.wid;
                                    flag25 = levelMap15.collisions[n57 + n58 * levelMap15.wid] & 1 != 0;
                                } else {
                                    flag25 = true;
                                }
                                if (flag25) {
                                    var wid17: Int;
                                    wid17 = levelMap15.wid;
                                    if (levelMap15.collisions[n57 + n58 * levelMap15.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap16 = null;
                                            } else {
                                                levelMap16 = this._level.map;
                                            }
                                            if (n57 >= 0 && n57 < levelMap16.wid && n58 >= 0 && n58 < levelMap16.hei) {
                                                collisions5 = cast levelMap16.collisions;
                                                wid31 = levelMap16.wid;
                                                n65 = n57 + n58 * wid31;
                                                collision5 = collisions5[n65];
                                                if (collision5 & 8 != 0) {
                                                    if (levelMap16.hasColl(n57, n58 + 1)) {
                                                        flag24 = ({ var probeY: Int = n58 - 1; n57 >= 0 && n57 < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[n57 + probeY * levelMap16.wid] & 512 != 0; });
                                                    } else {
                                                        flag24 = true;
                                                    }
                                                } else {
                                                    flag24 = false;
                                                }
                                            } else {
                                                flag24 = false;
                                            }
                                        } else {
                                            flag24 = false;
                                        }
                                    } else {
                                        flag24 = true;
                                    }
                                } else {
                                    flag24 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        levelMap16 = null;
                                    } else {
                                        levelMap16 = this._level.map;
                                    }
                                    if (n57 >= 0 && n57 < levelMap16.wid && n58 >= 0 && n58 < levelMap16.hei) {
                                        collisions5 = cast levelMap16.collisions;
                                        wid31 = levelMap16.wid;
                                        n65 = n57 + n58 * wid31;
                                        collision5 = collisions5[n65];
                                        if (collision5 & 8 != 0) {
                                            if (levelMap16.hasColl(n57, n58 + 1)) {
                                                flag24 = ({ var probeY: Int = n58 - 1; n57 >= 0 && n57 < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[n57 + probeY * levelMap16.wid] & 512 != 0; });
                                            } else {
                                                flag24 = true;
                                            }
                                        } else {
                                            flag24 = false;
                                        }
                                    } else {
                                        flag24 = false;
                                    }
                                } else {
                                    flag24 = false;
                                }
                            }
                            var flag26: Bool;
                            if (!flag24) {
                                var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit6: Int;
                                pickLimit6 = cast(pickLimit, Int);
                                var wid18: Int;
                                wid18 = levelMap17.wid;
                                var n66: Int;
                                n66 = n57 + n58 * levelMap17.wid;
                                if (n66 >= levelMap17.fastSpots.length) {
                                    flag26 = false;
                                } else {
                                    var fastSpots6: Array<SpotFlags>;
                                    fastSpots6 = cast levelMap17.fastSpots;
                                    var fastSpot5: SpotFlags;
                                    fastSpot5 = levelMap17.fastSpots[n66];
                                    if (fastSpot5 != null && (pickLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << pickLimit6 != 0) { flag26 = true; } else { flag26 = false; }
                                }
                            } else {
                                flag26 = true;
                            }
                            var flag27: Bool;
                            if (flag26) {
                                var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                                var levelMap19: LevelMap;
                                var collisions6: Array<Int>;
                                var wid32: Int;
                                var n67: Int;
                                var collision6: Int;
                                var flag28: Bool;
                                if (n59 >= 0 && n59 < levelMap18.wid && n60 >= 0 && n60 < levelMap18.hei) {
                                    var flag29: Bool;
                                    if (n59 >= 0 && n59 < levelMap18.wid && n60 >= 0 && n60 < levelMap18.hei) {
                                        var wid19: Int;
                                        wid19 = levelMap18.wid;
                                        flag29 = levelMap18.collisions[n59 + n60 * levelMap18.wid] & 1 != 0;
                                    } else {
                                        flag29 = true;
                                    }
                                    if (flag29) {
                                        var wid20: Int;
                                        wid20 = levelMap18.wid;
                                        if (levelMap18.collisions[n59 + n60 * levelMap18.wid] & 4 == 0) {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap19 = null;
                                                } else {
                                                    levelMap19 = this._level.map;
                                                }
                                                if (n59 >= 0 && n59 < levelMap19.wid && n60 >= 0 && n60 < levelMap19.hei) {
                                                    collisions6 = cast levelMap19.collisions;
                                                    wid32 = levelMap19.wid;
                                                    n67 = n59 + n60 * wid32;
                                                    collision6 = collisions6[n67];
                                                    if (collision6 & 8 != 0) {
                                                        if (levelMap19.hasColl(n59, n60 + 1)) {
                                                            flag28 = ({ var probeY: Int = n60 - 1; n59 >= 0 && n59 < levelMap19.wid && probeY >= 0 && probeY < levelMap19.hei && levelMap19.collisions[n59 + probeY * levelMap19.wid] & 512 != 0; });
                                                        } else {
                                                            flag28 = true;
                                                        }
                                                    } else {
                                                        flag28 = false;
                                                    }
                                                } else {
                                                    flag28 = false;
                                                }
                                            } else {
                                                flag28 = false;
                                            }
                                        } else {
                                            flag28 = true;
                                        }
                                    } else {
                                        flag28 = true;
                                    }
                                } else {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            levelMap19 = null;
                                        } else {
                                            levelMap19 = this._level.map;
                                        }
                                        if (n59 >= 0 && n59 < levelMap19.wid && n60 >= 0 && n60 < levelMap19.hei) {
                                            collisions6 = cast levelMap19.collisions;
                                            wid32 = levelMap19.wid;
                                            n67 = n59 + n60 * wid32;
                                            collision6 = collisions6[n67];
                                            if (collision6 & 8 != 0) {
                                                if (levelMap19.hasColl(n59, n60 + 1)) {
                                                    flag28 = ({ var probeY: Int = n60 - 1; n59 >= 0 && n59 < levelMap19.wid && probeY >= 0 && probeY < levelMap19.hei && levelMap19.collisions[n59 + probeY * levelMap19.wid] & 512 != 0; });
                                                } else {
                                                    flag28 = true;
                                                }
                                            } else {
                                                flag28 = false;
                                            }
                                        } else {
                                            flag28 = false;
                                        }
                                    } else {
                                        flag28 = false;
                                    }
                                }
                                var flag30: Bool;
                                if (!flag28) {
                                    var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                                    var pickLimit7: Int;
                                    pickLimit7 = cast(pickLimit, Int);
                                    var wid21: Int;
                                    wid21 = levelMap20.wid;
                                    var n68: Int;
                                    n68 = n59 + n60 * levelMap20.wid;
                                    if (n68 >= levelMap20.fastSpots.length) {
                                        flag30 = false;
                                    } else {
                                        var fastSpots7: Array<SpotFlags>;
                                        fastSpots7 = cast levelMap20.fastSpots;
                                        var fastSpot6: SpotFlags;
                                        fastSpot6 = levelMap20.fastSpots[n68];
                                        if (fastSpot6 != null && (pickLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << pickLimit7 != 0) { flag30 = true; } else { flag30 = false; }
                                    }
                                } else {
                                    flag30 = true;
                                }
                                flag27 = !flag30;
                            } else {
                                flag27 = true;
                            }
                            if (flag27) {
                                flag22 = false;
                            } else {
                                var n69: Int;
                                n69 = n60 - n58;
                                var n70: Int;
                                n70 = n59 - n57;
                                var n71: Int;
                                n71 = (n69 < 0 ? -n69 : n69);
                                var n72: Int;
                                n72 = (n70 < 0 ? -n70 : n70);
                                var flag31: Bool;
                                flag31 = n71 > n72;
                                if (flag31) {
                                    n61 = n58;
                                    n62 = n57;
                                    n63 = n60;
                                    n64 = n59;
                                }
                                if (n63 < n61) {
                                    var n73: Int;
                                    n73 = n61;
                                    n61 = n63;
                                    n63 = n73;
                                    var n74: Int;
                                    n74 = n62;
                                    n62 = n64;
                                    n64 = n74;
                                }
                                var n75: Int;
                                n75 = n63 - n61;
                                var n76: Int;
                                n76 = n64 - n62;
                                var n77: Int;
                                var n78: Int = (n76 < 0 ? -n76 : n76);
                                n77 = Math.floor(n78);
                                var n79: Int;
                                n79 = Math.floor(n75 / 2.0);
                                var n80: Int;
                                n80 = n62;
                                var n81: Int;
                                n81 = (n62 < n64 ? 1 : -1);
                                var flag32: Bool;
                                flag32 = true;
                                if (flag31) {
                                    var n82: Int;
                                    n82 = n63 + 1;
                                    for (i6 in n61...n82) {
                                        var levelMap21: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap22: LevelMap;
                                        var collisions7: Array<Int>;
                                        var wid33: Int;
                                        var n83: Int;
                                        var collision7: Int;
                                        var flag33: Bool;
                                        if (n80 >= 0 && n80 < levelMap21.wid && i6 >= 0 && i6 < levelMap21.hei) {
                                            var flag34: Bool;
                                            if (n80 >= 0 && n80 < levelMap21.wid && i6 >= 0 && i6 < levelMap21.hei) {
                                                var wid22: Int;
                                                wid22 = levelMap21.wid;
                                                flag34 = levelMap21.collisions[n80 + i6 * levelMap21.wid] & 1 != 0;
                                            } else {
                                                flag34 = true;
                                            }
                                            if (flag34) {
                                                var wid23: Int;
                                                wid23 = levelMap21.wid;
                                                if (levelMap21.collisions[n80 + i6 * levelMap21.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (this._level == null) {
                                                            levelMap22 = null;
                                                        } else {
                                                            levelMap22 = this._level.map;
                                                        }
                                                        if (n80 >= 0 && n80 < levelMap22.wid && i6 >= 0 && i6 < levelMap22.hei) {
                                                            collisions7 = cast levelMap22.collisions;
                                                            wid33 = levelMap22.wid;
                                                            n83 = n80 + i6 * wid33;
                                                            collision7 = collisions7[n83];
                                                            if (collision7 & 8 != 0) {
                                                                if (levelMap22.hasColl(n80, i6 + 1)) {
                                                                    flag33 = ({ var probeY: Int = i6 - 1; n80 >= 0 && n80 < levelMap22.wid && probeY >= 0 && probeY < levelMap22.hei && levelMap22.collisions[n80 + probeY * levelMap22.wid] & 512 != 0; });
                                                                } else {
                                                                    flag33 = true;
                                                                }
                                                            } else {
                                                                flag33 = false;
                                                            }
                                                        } else {
                                                            flag33 = false;
                                                        }
                                                    } else {
                                                        flag33 = false;
                                                    }
                                                } else {
                                                    flag33 = true;
                                                }
                                            } else {
                                                flag33 = true;
                                            }
                                        } else {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap22 = null;
                                                } else {
                                                    levelMap22 = this._level.map;
                                                }
                                                if (n80 >= 0 && n80 < levelMap22.wid && i6 >= 0 && i6 < levelMap22.hei) {
                                                    collisions7 = cast levelMap22.collisions;
                                                    wid33 = levelMap22.wid;
                                                    n83 = n80 + i6 * wid33;
                                                    collision7 = collisions7[n83];
                                                    if (collision7 & 8 != 0) {
                                                        if (levelMap22.hasColl(n80, i6 + 1)) {
                                                            flag33 = ({ var probeY: Int = i6 - 1; n80 >= 0 && n80 < levelMap22.wid && probeY >= 0 && probeY < levelMap22.hei && levelMap22.collisions[n80 + probeY * levelMap22.wid] & 512 != 0; });
                                                        } else {
                                                            flag33 = true;
                                                        }
                                                    } else {
                                                        flag33 = false;
                                                    }
                                                } else {
                                                    flag33 = false;
                                                }
                                            } else {
                                                flag33 = false;
                                            }
                                        }
                                        var flag35: Bool;
                                        if (!flag33) {
                                            var levelMap23: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit8: Int;
                                            pickLimit8 = cast(pickLimit, Int);
                                            var wid24: Int;
                                            wid24 = levelMap23.wid;
                                            var n84: Int;
                                            n84 = n80 + i6 * levelMap23.wid;
                                            if (n84 >= levelMap23.fastSpots.length) {
                                                flag35 = false;
                                            } else {
                                                var fastSpots8: Array<SpotFlags>;
                                                fastSpots8 = cast levelMap23.fastSpots;
                                                var fastSpot7: SpotFlags;
                                                fastSpot7 = levelMap23.fastSpots[n84];
                                                if (fastSpot7 != null && (pickLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << pickLimit8 != 0) { flag35 = true; } else { flag35 = false; }
                                            }
                                        } else {
                                            flag35 = true;
                                        }
                                        if (!flag35) {
                                            flag32 = false;
                                            break;
                                        }
                                        var n85: Int;
                                        n85 = n79 - n77;
                                        n79 = n85;
                                        if (n85 < 0) {
                                            n80 += n81;
                                            n79 += n75;
                                        }
                                    }
                                } else {
                                    var n86: Int;
                                    n86 = n63 + 1;
                                    for (i7 in n61...n86) {
                                        var levelMap24: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap25: LevelMap;
                                        var collisions8: Array<Int>;
                                        var wid34: Int;
                                        var n87: Int;
                                        var collision8: Int;
                                        var flag36: Bool;
                                        if (i7 >= 0 && i7 < levelMap24.wid && n80 >= 0 && n80 < levelMap24.hei) {
                                            var flag37: Bool;
                                            if (i7 >= 0 && i7 < levelMap24.wid && n80 >= 0 && n80 < levelMap24.hei) {
                                                var wid25: Int;
                                                wid25 = levelMap24.wid;
                                                flag37 = levelMap24.collisions[i7 + n80 * levelMap24.wid] & 1 != 0;
                                            } else {
                                                flag37 = true;
                                            }
                                            if (flag37) {
                                                var wid26: Int;
                                                wid26 = levelMap24.wid;
                                                if (levelMap24.collisions[i7 + n80 * levelMap24.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (this._level == null) {
                                                            levelMap25 = null;
                                                        } else {
                                                            levelMap25 = this._level.map;
                                                        }
                                                        if (i7 >= 0 && i7 < levelMap25.wid && n80 >= 0 && n80 < levelMap25.hei) {
                                                            collisions8 = cast levelMap25.collisions;
                                                            wid34 = levelMap25.wid;
                                                            n87 = i7 + n80 * wid34;
                                                            collision8 = collisions8[n87];
                                                            if (collision8 & 8 != 0) {
                                                                if (levelMap25.hasColl(i7, n80 + 1)) {
                                                                    flag36 = ({ var probeY: Int = n80 - 1; i7 >= 0 && i7 < levelMap25.wid && probeY >= 0 && probeY < levelMap25.hei && levelMap25.collisions[i7 + probeY * levelMap25.wid] & 512 != 0; });
                                                                } else {
                                                                    flag36 = true;
                                                                }
                                                            } else {
                                                                flag36 = false;
                                                            }
                                                        } else {
                                                            flag36 = false;
                                                        }
                                                    } else {
                                                        flag36 = false;
                                                    }
                                                } else {
                                                    flag36 = true;
                                                }
                                            } else {
                                                flag36 = true;
                                            }
                                        } else {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap25 = null;
                                                } else {
                                                    levelMap25 = this._level.map;
                                                }
                                                if (i7 >= 0 && i7 < levelMap25.wid && n80 >= 0 && n80 < levelMap25.hei) {
                                                    collisions8 = cast levelMap25.collisions;
                                                    wid34 = levelMap25.wid;
                                                    n87 = i7 + n80 * wid34;
                                                    collision8 = collisions8[n87];
                                                    if (collision8 & 8 != 0) {
                                                        if (levelMap25.hasColl(i7, n80 + 1)) {
                                                            flag36 = ({ var probeY: Int = n80 - 1; i7 >= 0 && i7 < levelMap25.wid && probeY >= 0 && probeY < levelMap25.hei && levelMap25.collisions[i7 + probeY * levelMap25.wid] & 512 != 0; });
                                                        } else {
                                                            flag36 = true;
                                                        }
                                                    } else {
                                                        flag36 = false;
                                                    }
                                                } else {
                                                    flag36 = false;
                                                }
                                            } else {
                                                flag36 = false;
                                            }
                                        }
                                        var flag38: Bool;
                                        if (!flag36) {
                                            var levelMap26: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit9: Int;
                                            pickLimit9 = cast(pickLimit, Int);
                                            var wid27: Int;
                                            wid27 = levelMap26.wid;
                                            var n88: Int;
                                            n88 = i7 + n80 * levelMap26.wid;
                                            if (n88 >= levelMap26.fastSpots.length) {
                                                flag38 = false;
                                            } else {
                                                var fastSpots9: Array<SpotFlags>;
                                                fastSpots9 = cast levelMap26.fastSpots;
                                                var fastSpot8: SpotFlags;
                                                fastSpot8 = levelMap26.fastSpots[n88];
                                                if (fastSpot8 != null && (pickLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << pickLimit9 != 0) { flag38 = true; } else { flag38 = false; }
                                            }
                                        } else {
                                            flag38 = true;
                                        }
                                        if (!flag38) {
                                            flag32 = false;
                                            break;
                                        }
                                        var n89: Int;
                                        n89 = n79 - n77;
                                        n79 = n89;
                                        if (n89 < 0) {
                                            n80 += n81;
                                            n79 += n75;
                                        }
                                    }
                                }
                                flag22 = flag32;
                            }
                        } else {
                            var n90: Int;
                            n90 = n57;
                            var n91: Int;
                            n91 = n58;
                            var n92: Int;
                            n92 = n59;
                            var n93: Int;
                            n93 = n60;
                            var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (pickFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay2(n57, n58) && isPositionEmptyWithoutOneWay2(n59, n60)) {
                                var n94: Int;
                                n94 = n60 - n58;
                                var n95: Int;
                                n95 = n59 - n57;
                                var n96: Int;
                                n96 = (n94 < 0 ? -n94 : n94);
                                var n97: Int;
                                n97 = (n95 < 0 ? -n95 : n95);
                                var flag39: Bool;
                                flag39 = n96 > n97;
                                if (flag39) {
                                    n90 = n58;
                                    n91 = n57;
                                    n92 = n60;
                                    n93 = n59;
                                }
                                if (n92 < n90) {
                                    var n98: Int;
                                    n98 = n90;
                                    n90 = n92;
                                    n92 = n98;
                                    var n99: Int;
                                    n99 = n91;
                                    n91 = n93;
                                    n93 = n99;
                                }
                                var n100: Int;
                                n100 = n92 - n90;
                                var n101: Int;
                                n101 = n93 - n91;
                                var n102: Int;
                                var n103: Int = (n101 < 0 ? -n101 : n101);
                                n102 = Math.floor(n103);
                                var n104: Int;
                                n104 = Math.floor(n100 / 2.0);
                                var n105: Int;
                                n105 = n91;
                                var n106: Int;
                                n106 = (n91 < n93 ? 1 : -1);
                                var flag40: Bool;
                                flag40 = true;
                                if (flag39) {
                                    var n107: Int;
                                    n107 = n92 + 1;
                                    for (i8 in n90...n107) {
                                        var flag41: Bool;
                                        flag41 = isPositionEmptyWithoutOneWay2(n105, i8);
                                        if (!flag41) {
                                            flag40 = false;
                                            break;
                                        }
                                        var n108: Int;
                                        n108 = n104 - n102;
                                        n104 = n108;
                                        if (n108 < 0) {
                                            n105 += n106;
                                            n104 += n100;
                                        }
                                    }
                                } else {
                                    var n109: Int;
                                    n109 = n92 + 1;
                                    for (i9 in n90...n109) {
                                        var flag42: Bool;
                                        flag42 = isPositionEmptyWithoutOneWay2(i9, n105);
                                        if (!flag42) {
                                            flag40 = false;
                                            break;
                                        }
                                        var n110: Int;
                                        n110 = n104 - n102;
                                        n104 = n110;
                                        if (n110 < 0) {
                                            n105 += n106;
                                            n104 += n100;
                                        }
                                    }
                                }
                                flag22 = flag40;
                            } else {
                                flag22 = false;
                            }
                        }
                    }
                } else {
                    flag22 = false;
                }
                if (flag22) {
                    var cx: Int = e1.cx;
                    var dir: Int;
                    if (e1 == null) {
                        dir = this.dir;
                    } else {
                        var cx10: Int;
                        cx10 = this.cx;
                        var cx11: Float;
                        cx11 = this.cx;
                        var xr6: Float;
                        xr6 = this.xr;
                        var value21: Float;
                        value21 = cx11 + this.xr;
                        var e1Cx13: Int;
                        e1Cx13 = e1.cx;
                        var e1Cx14: Float;
                        e1Cx14 = e1.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e1.xr;
                        if ((e1Cx14 + e1.xr) * 24.0 < value21 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    var dir2: Float;
                    dir2 = dir;
                    var inf3Props2: Rows.AffixRowProps;
                    inf3Props2 = inf.props;
                    var propsPower: Float;
                    propsPower = cast(inf.props.power, Float);
                    var random: Float;
                    random = Math.random();
                    e1.bump(dir2 * propsPower, -(0.2 + random * 0.2), null);
                }
            }
        }
    }

    public function resetCooldownForItem(item: tool.InventItem): Void {
        this.activeSkillsManager.resetCooldownForItem(item);
    }

    public function startCooldownForItem(item: tool.InventItem, overrideTime: Null<Float>): Void {
        this.activeSkillsManager.startCooldownForItem(item, overrideTime);
    }

    public function reduceCooldownForItem(item: tool.InventItem, sec: Float): Void {
        this.activeSkillsManager.reduceCooldownForItem(item, sec);
    }

    public function transformInventoryItem(i: tool.InventItem, forItem: tool.InventItem): tool.InventItem {
        var replacer: tool.InventItem;
        if (!this.inventory.isEquiped(i) || this.life <= 0 || this.destroyed) {
            return null;
        }
        this.activeSkillsManager.saveItemCooldowns();
        if (forItem != null) {
            replacer = forItem;
            if (i.hasTag("MultiWeapon")) {
                forItem.altItem = i;
            }
        } else {
            replacer = i.clone(true, i.getItemData().commonProps.item);
        }
        this.inventory.replace(i, replacer);
        this.onEquipedItemsChange(true, false, true);
        this.activeSkillsManager.onItemTransformDone(i, replacer);
        return replacer;
    }

    public function restoreDepletedItems(): Void {
        var changed: Bool = false;
        for (i in this.inventory.items.copy()) {
            if (i.hasTag("Depleted")) {
                this.inventory.remove(i);
                var inventory: tool.Inventory;
                inventory = this.inventory;
                inventory.add(i.clone(true, i.getItemData().commonProps.item));
                changed = true;
            }
        }
        if (changed) {
            this.computeTiers();
        }
    }

    public function pushScarf(pow: Float, forRigid: Bool = false): Void {
        if (this.scarf == null) {
            return;
        }
        this.scarf.push(pow, forRigid);
    }

    public function cancelMainSkills(type: Class<Dynamic>): Void {
        this.mainSkillsManager.cancelMainSkills(type);
    }

    public function _setPerkCooldownS(item: tool.InventItem, s: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var n: Int = 239075328 | (item.permanentId & 2097151);
        cd2._setF(n, s * this.cd.baseFps, false);
    }

    public function setPerkCooldownS(item: tool.InventItem, perkKind: String, s: Float): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        if (item != null) {
            flag = item.getItemData().group == 12;
        } else {
            flag = false;
        }
        if (flag) {
            this._setPerkCooldownS(item, s);
        } else {
            for (i in this._level.game.hero.inventory.items) {
                if (this.cd != null) {
                    flag2 = i.getItemData().group == 12;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    flag3 = i.getKindId() == perkKind;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this._setPerkCooldownS(i, s);
                }
            }
        }
        this.hudUpdatePerkStock();
    }

    public function _hasPerkCooldownFor(item: tool.InventItem): Bool {
        return this.cd.fastCheck.exists(239075328 | (item.permanentId & 2097151));
    }

    public function hasPerkCooldownFor(item: tool.InventItem, perkKind: String): Bool {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        if (item != null) {
            flag = item.getItemData().group == 12;
        } else {
            flag = false;
        }
        if (flag) {
            return this._hasPerkCooldownFor(item);
        }
        for (i in this._level.game.hero.inventory.items) {
            if (this.cd != null) {
                flag2 = i.getItemData().group == 12;
            } else {
                flag2 = false;
            }
            if (flag2) {
                flag3 = i.getKindId() == perkKind;
            } else {
                flag3 = false;
            }
            if (flag3) {
                return this._hasPerkCooldownFor(i);
            }
        }
        return false;
    }

    public function _unsetPerkCooldown(item: tool.InventItem): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(239075328 | (item.permanentId & 2097151));
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public function unsetPerkCooldown(item: tool.InventItem, perkKind: String): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        if (item != null) {
            flag = item.getItemData().group == 12;
        } else {
            flag = false;
        }
        if (flag) {
            this._unsetPerkCooldown(item);
        } else {
            for (i in this._level.game.hero.inventory.items) {
                if (this.cd != null) {
                    flag2 = i.getItemData().group == 12;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    flag3 = i.getKindId() == perkKind;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this._unsetPerkCooldown(i);
                }
            }
        }
        this.hudUpdatePerkStock();
    }

    public function removeLevelPerkCd(sub: Bool): Void {
        if (this.hasPerkCooldownFor(null, "P_Disengage") && !sub) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 239075328 | (this.inventory.findItemKindOrTransformed("P_Disengage", null).permanentId & 2097151);
            cd2._unsetK(n);
            this.hudUpdatePerkStock();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "ViewportTrack":
                if (this._level.viewport.tracked != this) {
                    this._level.viewport.track(this, null);
                }
            case "damnedVigor":
                Audio.ME.fadeModalEffect(0.0);
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, 1, null);
                if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
                    if (!this.checkContinueMode(atk)) {
                        this.kill();
                    }
                } else {
                    this.deathRespawn();
                    return;
                }
            case "enableGravityBack":
                if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                    this.hasGravity = true;
                }
                super.removeAllAffects(4);
            case "fatalFallRepop":
                if (this.cd.fastCheck.exists(769654784)) {
                    return;
                }
                this.respawnOnLastStable(true, 2.5);
                Main.ME.fadeOut();
            case "headMode":
                this.heroHead.resetHeadMode();
            case "perkCooldown":
                this.hudUpdatePerkStock();
            default:
        }
            this.weaponsManager.onOwnerCooldownEnd(k, idx);
            this.activeSkillsManager.onOwnerCooldownEnd(k, idx);
            return;
    }

    public function canWallGrab(): Bool {
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        var flag: Bool;
        if (user.itemMeta.hasPermanentItem("WallJumpKey")) {
            if (this.affects[61].length <= 0) {
                if (this.affects[13].length <= 0 && !this.controlsLocked() && !this.cd.fastCheck.exists(264241152)) {
                    if (this.affects[11].length <= 0 && this.mainSkillsManager.canWallGrab() && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                        var flag2: Bool;
                        if (this._level != null) {
                            var levelMap: LevelMap;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            if (levelMap != null) {
                                var levelMap2: LevelMap;
                                if (this._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = this._level.map;
                                }
                                var cx2: Int;
                                cx2 = this.cx;
                                var n: Int;
                                n = this.cy + 1;
                                var levelMap3: LevelMap;
                                var cx: Int;
                                var cy: Int;
                                if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                                    flag2 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = this._level.map;
                                        }
                                        cx = this.cx;
                                        cy = this.cy;
                                        flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = false;
                                    }
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                        flag = !flag2;
                    } else {
                        flag = false;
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
        if (flag) {
            return !this.cd.fastCheck.exists(1256194048 | (this.dir & 2097151));
        }
        return false;
    }

    public function canJumpThroughUp(): Bool {
        return this.mainSkillsManager.canJumpThroughUp() && this.dy >= -0.15;
    }

    public function canBreakDoors(): Bool {
        return this.mainSkillsManager.canBreakDoors();
    }

    public function canBreakTiles(): Bool {
        return this.mainSkillsManager.canBreakTiles();
    }

    public function canUseInteractive(inter: en.Interactive): Bool {
        return this.mainSkillsManager.canUseInteractive(inter);
    }

    public function isItemUseful(item: tool.InventItem): Bool {
        if (item.isHealing() && this.life >= this.maxLife) {
            return false;
        }
        return this.mainSkillsManager.isItemUseful(item);
    }

    public function onUseInteractive(inter: en.Interactive): Void {
        this.mainSkillsManager.onUse(inter);
    }

    public function onUnlockItem(kind: String): Void {
        this.mainSkillsManager.onUnlockItem(kind);
    }

    public function isChargingSkill(): Bool {
        if (this.life > 0 && !this.destroyed) {
            if (!this.weaponsManager.hasChargingWeapon()) {
                return this.activeSkillsManager.hasChargingSkill();
            }
            return true;
        }
        return false;
    }

    public function chargingSkillAllowCrouch(): Bool {
        return this.weaponsManager.allowCrouch();
    }

    public function interruptHeroSkills(): Void {
        if (this.life > 0 && !this.destroyed) {
            this.weaponsManager.interrupt();
            this.activeSkillsManager.interrupt();
            return;
        }
    }

    public function reduceAllActiveCooldowns(sec: Float): Void {
        if (this.life > 0 && !this.destroyed) {
            this.activeSkillsManager.reduceAllActiveCooldowns(sec);
            return;
        }
    }

    public function unlockControls(): Void {
        if (this.life > 0 && !this.destroyed) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(255852544);
        }
    }

    public function airControl(): Void {
        var flag: Bool;
        if (this.cd.fastCheck.exists(1090519040) && !this.cd.fastCheck.exists(1092616192)) {
            var flag2: Bool;
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var levelMap4: LevelMap;
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4.getGroundY(this.cx, this.cy) - this.cy >= 1) {
                var f: Float;
                f = super.getDiminishingFactor(0, 5, 10, null);
                this.setAffectS(4, 0.25 * f);
                if (f > 0.5) {
                    this.fallStartY = (this.cy + this.yr) * 24.0;
                }
                if (this.dy > 0.0) {
                    this.dy *= 0.03;
                } else {
                    this.dy *= 0.2;
                }
            }
        }
    }

    public function inDanger(): Bool {
        if (this.inCombat()) {
            return true;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (Std.is(e, en.Mob)) {
                var e1_2: en.Mob = (cast e : en.Mob);
                flag = !(e1_2.cd != null && e1_2.cd.fastCheck.exists(46137344));
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var value: Float = this.cx - e.cx;
                var level2: pr.Level = this._level;
                var viewport2: Viewport = level2.viewport;
                var wid: Int = viewport2.wid;
                var value2: Float = wid / 24.0;
                var n: Int;
                if (value2 > 0.0) {
                    var n2: Int;
                    n2 = Std.int(value2 + 0.5);
                    n = (n2 < value2 ? n2 + 1 : n2);
                } else {
                    if (value2 < 0.0) {
                        var n3: Int;
                        n3 = Std.int(value2 - 0.5);
                        n = (n3 < value2 ? n3 + 1 : n3);
                    } else {
                        n = 0;
                    }
                }
                flag2 = (value < 0.0 ? -value : value) <= n * 0.5;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var value3: Float = this.cy - e.cy;
                var level3: pr.Level = this._level;
                var viewport3: Viewport = level3.viewport;
                var hei: Int = viewport3.hei;
                var value4: Float = hei / 24.0;
                var n4: Int;
                if (value4 > 0.0) {
                    var n5: Int;
                    n5 = Std.int(value4 + 0.5);
                    n4 = (n5 < value4 ? n5 + 1 : n5);
                } else {
                    if (value4 < 0.0) {
                        var n6: Int;
                        n6 = Std.int(value4 - 0.5);
                        n4 = (n6 < value4 ? n6 + 1 : n6);
                    } else {
                        n4 = 0;
                    }
                }
                flag3 = (value3 < 0.0 ? -value3 : value3) <= n4 * 0.5;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)) != null && (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != null) {
                    var n7: Int;
                    if (this._level == null) {
                        n7 = -1;
                    } else {
                        var levelMap: LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx2: Int;
                        cx2 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var cellToRoom: Int;
                        if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                            cellToRoom = levelMap.cellToRoom[cx2 + cy2 * levelMap.wid];
                        } else {
                            cellToRoom = -1;
                        }
                        n7 = cellToRoom;
                    }
                    var n8: Int;
                    if (e._level == null) {
                        n8 = -1;
                    } else {
                        var levelMap2: LevelMap;
                        if (e._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = e._level.map;
                        }
                        var e1Cx2: Int;
                        e1Cx2 = e.cx;
                        var e1Cy2: Int;
                        e1Cy2 = e.cy;
                        var cellToRoom2: Int;
                        if (e1Cx2 >= 0 && e1Cx2 < levelMap2.wid && e1Cy2 >= 0 && e1Cy2 < levelMap2.hei) {
                            cellToRoom2 = levelMap2.cellToRoom[e1Cx2 + e1Cy2 * levelMap2.wid];
                        } else {
                            cellToRoom2 = -1;
                        }
                        n8 = cellToRoom2;
                    }
                    flag4 = n7 == n8 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
            var tr0_var361_2: Bool;
            if (flag4) {
                if ((cast e : en.Mob).aTarget != this) {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    var cx3: Int;
                    cx3 = this.cx;
                    var cy3: Int;
                    cy3 = this.cy;
                    if (!(cx3 >= 0 && cx3 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei ? levelMap3.collisions[cx3 + cy3 * levelMap3.wid] & 1 != 0 : true)) {
                        var flag5: Bool;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var tr0_var13: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = this._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((this : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (this : Entity)._level.map;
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
                                    if ((this : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (this : Entity)._level.map;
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
                                        if ((this : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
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
                                    tr0_var361_2 = false;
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
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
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
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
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
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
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
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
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
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                } else {
                    tr0_var361_2 = true;
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                return true;
            }
        }
        return false;
    }

    public function onInvisibilityBreakingAction(): Void {
        this.invisibilityTimer = 0.0;
        if (this.affects[48].length > 0 && !this.cd.fastCheck.exists(218103808)) {
            this._level.fx.invisiblityEnd((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12175323);
            super.removeAllAffects(48);
            super.removeAllAffects(123);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(220200960, 1.0, false);
        }
    }

    public function onCombatAction(): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(44040192);
        if (get2 == null || !(frames < get2.frames)) {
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
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(44040192, frames);
                    cd2.fastCheck.set(44040192, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.invisibilityTimer = 0.0;
        this.cd._setS(1587544064, 5.0, false);
    }

    public function inCombat(): Bool {
        var frames: Float;
        var any: Bool;
        var e: tool.Team.TeamIterator;
        var team: tool.Team;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var flag: Bool;
        var flag2: Bool;
        var frames2: Float;
        var cdInst: tool.Cooldown.ToolCdInst;
        if ((this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) && this.cd.fastCheck.exists(44040192)) {
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(44040192);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
            cd3._setF(44040192, frames / this.cd.baseFps * 0.6 * cd2.baseFps, false);
        }
        if (this.cd.fastCheck.exists(44040192)) {
            any = false;
            if (this._team == null) {
                e = null;
            } else {
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
        } else {
            return false;
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (Std.is(e, en.Mob) && (cast e : en.Mob).aTarget == this) {
                if (e == null) {
                    value = 99999.0;
                } else {
                    value2 = this.cx + this.xr - (e.cx + e.xr);
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag = value <= 225.0;
            } else {
                flag = false;
            }
            if (flag) {
                var e1_2: en.Mob = (cast e : en.Mob);
                flag2 = !(e1_2.cd != null && e1_2.cd.fastCheck.exists(46137344));
            } else {
                flag2 = false;
            }
            if (flag2) {
                any = true;
                break;
            }
        }
        if (!any) {
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(44040192);
            if (get4 == null) {
                frames2 = 0.0;
            } else {
                frames2 = get4.frames;
            }
            cd4._setF(44040192, frames2 / this.cd.baseFps * 0.8 * cd5.baseFps, false);
        } else {
            var cd6: tool.Cooldown = this.cd;
            var frames3: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get6: tool.Cooldown.ToolCdInst = cd6.fastCheck.get(44040192);
            if (get6 == null || !(frames3 < get6.frames)) {
                if (frames3 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd6.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd6.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = frames3;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(44040192, frames3);
                        cd6.fastCheck.set(44040192, cdInst);
                        cd6.cdList.push(cdInst);
                    }
                }
            }
        }
        return true;
    }

    public function commonCliffGrabEffect(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(377487360);
        super.removeAllAffects(45);
        var cd3: tool.Cooldown = this.cd;
        var n: Int = 1256194048 | (this.dir & 2097151);
        cd3._setF(n, 0.3 * this.cd.baseFps, false);
        if (!this.cd.fastCheck.exists(-1824522240) && this.edgeClimbSounds.length > 0) {
            this._level.lAudio.playEvent(this.edgeClimbSounds[Std.random(this.edgeClimbSounds.length)], 0.25, null, null);
            var cd4: tool.Cooldown = this.cd;
            cd4._setF(-1824522240, 0.1 * this.cd.baseFps, false);
        }
    }

    public function cliffGrab(): Void {
        if (!this.isFallingTooFast() && this.ignoreGround == null) {
            if (this.affects[68].length <= 0) {
                var y: Int;
                y = this.cy;
                while (true) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var n: Int;
                    n = (this.dir == 1 ? 15 : 14);
                    var n2: Int;
                    n2 = this.cx + y * levelMap.wid;
                    var flag: Bool;
                    if (n2 >= levelMap.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap.fastSpots[n2];
                        if (fastSpot != null && (n > 31 ? fastSpot.high : fastSpot.low) & 1 << n != 0) { flag = true; } else { flag = false; }
                    }
                    if (!flag) {
                        break;
                    }
                    y--;
                }
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int;
                n3 = this.cx + this.dir + (y - 1) * levelMap2.wid;
                var flag2: Bool;
                if (n3 >= levelMap2.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot2: SpotFlags;
                    fastSpot2 = levelMap2.fastSpots[n3];
                    var spotK4: Int = 17;
                    if (fastSpot2 != null && (spotK4 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK4 != 0) { flag2 = true; } else { flag2 = false; }
                }
                if (flag2) {
                    return;
                }
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var n4: Int;
                n4 = this.cx + this.dir;
                var flag3: Bool;
                if (!(levelMap3.hasColl(n4, y))) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var n5: Int;
                    n5 = this.cx + this.dir;
                    flag3 = !(levelMap4.hasColl(n5, y - 1));
                } else {
                    flag3 = false;
                }
                var hasColl: Bool;
                if (flag3) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    var n6: Int;
                    n6 = this.cx + this.dir;
                    hasColl = levelMap5.hasColl(n6, y + 1);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    var flag4: Bool;
                    if (this.cy - y <= 1) {
                        var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int;
                        cx2 = this.cx;
                        var n7: Int;
                        n7 = this.cy + 1;
                        flag4 = !(levelMap6.hasColl(cx2, n7));
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
                        this.commonCliffGrabEffect();
                        if (this.dy > 0.0) {
                            var n8: Int;
                            n8 = this.cx + this.dir;
                            var value: Null<Float> = (this.dir == 1 ? 0.05 : 0.95);
                            this.setPosCase(n8, y, value, cast 1);
                            this.dx += this.dir * 0.2;
                            this.dy = this.bdy = 0.0;
                            this._level.fx.grabJump((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                            this.setAffectS(1, 0.24);
                            if (this.affects[3].length <= 0) {
                                this.spr.get_anim().stopWithStateAnims();
                                var play2: AnimManager;
                                play2 = this.spr.get_anim().play("rise", null, null);
                                if (!play2.destroyed && play2.stack.length > 0) {
                                    play2.stack[play2.stack.length - 1].speed = 1.5;
                                }
                            }
                            this.lockControlsS(0.1);
                            this.setAffectS(5, 0.08);
                            super.disableRepellingForS(0.8, null);
                        } else {
                            if (!this.cd._hasSetF(-1822425088, 0.3 * this.cd.baseFps, false)) {
                                this.dx = this.dir * 0.2;
                                this.dy = -0.4;
                                this._level.fx.grabJump((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                                this.setAffectS(1, 0.24);
                                if (this.affects[3].length <= 0) {
                                    this.spr.get_anim().stopWithStateAnims();
                                    var play3: AnimManager;
                                    play3 = this.spr.get_anim().play("rise", null, null);
                                    if (!play3.destroyed && play3.stack.length > 0) {
                                        play3.stack[play3.stack.length - 1].speed = 1.5;
                                    }
                                }
                                this.lockControlsS(0.1);
                                this.setAffectS(5, 0.08);
                                super.disableRepellingForS(0.8, null);
                            }
                        }
                    } else {
                        var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                        var n9: Int;
                        n9 = this.cx + this.cy * levelMap7.wid;
                        var flag5: Bool;
                        if (n9 >= levelMap7.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap7.fastSpots[n9];
                            var spotK5: Int = 21;
                            if (fastSpot3 != null && (spotK5 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK5 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                        if (!flag5) {
                            this.commonCliffGrabEffect();
                            this.cancelMainSkills(null);
                            this.interruptHeroSkills();
                            var n10: Int;
                            n10 = this.cx + this.dir;
                            var value2: Null<Float> = (this.dir == 1 ? 0.05 : 0.95);
                            this.setPosCase(n10, y, value2, cast 1);
                            this._level.fx.grabClimb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                            this.bdx = this.bdy = this.dx = this.dy = 0.0;
                            this.setAffectS(1, 0.4);
                            var play4: AnimManager;
                            play4 = this.spr.get_anim().play("endClimb", null, null);
                            if (!play4.destroyed && play4.stack.length > 0) {
                                play4.stack[play4.stack.length - 1].speed = 0.7;
                            }
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
                            cd3._setF(1373634560, 0.25 * this.cd.baseFps, false);
                            this.lockControlsS(0.25);
                            this.setAffectS(5, 0.23);
                            super.disableRepellingForS(0.8, null);
                        }
                    }
                }
                return;
            }
        }
    }

    public function playClimbSfx(): Void {
        var flag: Bool;
        var n: Int;
        var levelMap: LevelMap;
        var flag2: Bool;
        var fastSpot: SpotFlags;
        var n2: Int;
        var arr: Array<hxd.res.Sound>;
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        var n3: Int = this.cx + this.cy * levelMap2.wid;
        if (n3 >= levelMap2.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot2: SpotFlags = levelMap2.fastSpots[n3];
            var spotK6: Int = 18;
            if (fastSpot2 != null && (spotK6 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK6 != 0) { flag = true; } else { flag = false; }
        }
        if (!flag) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var n4: Int = this.cx + (this.cy + 1) * levelMap.wid;
            if (n4 >= levelMap.fastSpots.length) {
                flag2 = false;
            } else {
                fastSpot = levelMap.fastSpots[n4];
                var spotK7: Int = 18;
                if (fastSpot != null && (spotK7 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK7 != 0) { flag2 = true; } else { flag2 = false; }
            }
        } else {
            flag2 = true;
        }
        if (flag2) {
            arr = cast this.vineClimbSounds;
        } else {
            var biomeId: String = this._level.map.biome.id;
            arr = switch (biomeId) {
                case "Astrolab", "ClockTower", "Swamp": this.woodClimbSounds;
                case "Cliff", "Distillery", "GardenerStage", "Greenhouse", "Sewer", "SewerOld": this.pipeClimbSounds;
                case "LighthouseBottom", "LighthouseTop": this.ropeLadderClimbSounds;
                case "PurpleGarden": this.ropeLadderPurpleClimbSounds;
                default: this.chainClimbSounds;
            }
        }
        if (arr != null && arr.length > 0) {
            var volume: Float = (this._level.map.biome.id == "LighthouseBottom" ? 0.75 : 0.25);
            this._level.lAudio.playEvent(arr[Std.random(arr.length)], volume, null, null);
        }
    }

    public function startHoldPull(): Void {
        if (this.collisionMode == CollisionMode.Pully) {
            return;
        }
        this.interruptHeroSkills();
        this.heroSignals.startHoldPullSignal.dispatch();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(377487360);
        this.cancelMainSkills(null);
        super.cancelVelocities();
        this.ignoreGround = null;
        this.setAffectS(5, 0.5);
        super.disableRepellingForS(0.3, true);
        this.climbPushDir = 0;
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(538968064, 0.5 * this.cd.baseFps, false);
        this.collisionMode = CollisionMode.Pully;
        this.setAffectS(80, 2.5);
        this.lockControlsS(0.5);
        this.spr.get_anim().stopWithStateAnims();
    }

    public function startClimbing(onLadder: Bool): Void {
        if (this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) {
            return;
        }
        this.heroSignals.startClimbingSignal.dispatch(onLadder);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(377487360);
        this.cancelMainSkills(null);
        if (onLadder) {
            super.cancelVelocities();
        } else {
            this.bdx = this.dx = 0.0;
            var bdy: Float = this.bdy;
            this.bdy = (bdy > -0.4 ? bdy : -0.4);
        }
        this.ignoreGround = null;
        super.disableRepellingForS(0.3, true);
        this.climbPushDir = 0;
        if (onLadder) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(538968064, 0.1 * this.cd.baseFps, false);
        }
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var climbCooldown: tool.Cooldown = this.cd;
            climbCooldown._setF(-1843396608, 0.3 * this.cd.baseFps, false);
        }
        var ladder: CollisionMode = (onLadder ? CollisionMode.Ladder : CollisionMode.WallGrab);
        this.collisionMode = ladder;
        this.hasGravity = false;
        this.lockControlsS(0.1);
        this.spr.get_anim().stopWithStateAnims();
        if (onLadder) {
            this.playClimbSfx();
        }
    }

    public function stopClimbing(): Void {
        if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return;
        }
        this.climbPushDir = 0;
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(734003200);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(736100352, 0.25 * this.cd.baseFps, false);
        this.heroSignals.stopClimbingSignal.dispatch();
    }

    public function exitLadderTop(tcy: Int): Void {
        this.stopClimbing();
        super.cancelVelocities();
        this.setPosCase(this.cx, tcy, this.xr, cast 1);
        if (!this.isChargingSkill()) {
            var play: AnimManager = this.spr.get_anim().play("endClimb", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 1.0;
            }
        }
        this.setAffectS(1, 0.55);
        this.lockControlsS(0.22);
        super.disableRepellingForS(1.0, true);
    }

    public function getDoTValue(item: tool.InventItem, baseValue: Dynamic, target: Entity, weapon: tool.Cooldown.Weapon): Float {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item, 0);
        atk.addTag(12);
        atk.addTag(4);
        atk.addTag(5);
        atk.addTag(8);
        atk.addTag(7);
        atk.addTag(14);
        atk.removeTag(1);
        tool.atk.AttackUtils.hit(atk, target);
        var relevantTier: Int = super.getRelevantTierFor(item);
        var weaponMult: Float = (weapon == null ? 1.0 : this.weaponsManager.getWeaponDamageMultiplier(weapon));
        var ret: Float = Const.scaleHeroValueToTier(baseValue, relevantTier) * (1.0 + item.getDamageBonus()) * weaponMult * atk.dmgBonusMul;
        return ret;
    }

    public function toxinLoverAspect(forcePoison: Bool = false): Void {
        var isInPoison: Bool = forcePoison;
        if (this.affects[90].length > 0) {
            super.removeAllAffects(90);
            isInPoison = true;
        }
        if (this.cd.fastCheck.exists(-1809842176)) {
            return;
        }
        if (!isInPoison) {
            var aoe: tool.LevelAreaAffect = null;
            var level2: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var owner590 = level2.map;
            if (((cx2 >= 0 && cx2 < owner590.wid && cy2 >= 0 && cy2 < owner590.hei ? level2.fastAoeAccess[cx2 + cy2 * level2.map.wid] : null)) != null) {
                var level3: pr.Level;
                level3 = this._level;
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var owner947 = level3.map;
                aoe = ((cx3 >= 0 && cx3 < owner947.wid && cy3 >= 0 && cy3 < owner947.hei ? level3.fastAoeAccess[cx3 + cy3 * level3.map.wid] : null));
            } else {
                var level4: pr.Level;
                level4 = this._level;
                var cx4: Int;
                cx4 = this.cx;
                var n: Int;
                n = this.cy - 1;
                var owner1364 = level4.map;
                if (((cx4 >= 0 && cx4 < owner1364.wid && n >= 0 && n < owner1364.hei ? level4.fastAoeAccess[cx4 + n * level4.map.wid] : null)) != null) {
                    var level5: pr.Level;
                    level5 = this._level;
                    var cx5: Int;
                    cx5 = this.cx;
                    var n2: Int;
                    n2 = this.cy - 1;
                    var owner5 = level5.map;
                    aoe = ((cx5 >= 0 && cx5 < owner5.wid && n2 >= 0 && n2 < owner5.hei ? level5.fastAoeAccess[cx5 + n2 * level5.map.wid] : null));
                }
            }
            if (aoe != null && (aoe.a == 90 || aoe.a == 119)) {
                isInPoison = true;
            }
        }
        if (isInPoison) {
            var rand: libs.Rand = null;
            var flag: Bool = false;
            var tick: Float;
            var rand2: libs.Rand = null;
            var flag2: Bool = false;
            var prct: Float;
            var inf: Rows.ItemRow2 = Data.item.byId.get("ASP_ToxinLover");
            var propsDuration: Null<Float> = inf.props.duration;
            var rand3: libs.Rand = null;
            var flag3: Bool = false;
            var dur: Float;
            if (propsDuration == null) {
                dur = 0.0;
            } else {
                switch (Type.typeof(propsDuration)) {
                    case TInt, TFloat:
                        dur = cast(propsDuration, Float);
                    case TBool:
                        dur = (cast(propsDuration, Bool) == true ? 1.0 : 0.0);
                    case TClass(var44):
                        if (var44 != hl.types.ArrayBase) {
                            if (var44 != String) {
                                dur = 0.0;
                            } else {
                                dur = cast(Std.parseInt("0x" + ((propsDuration == null ? null : Std.string(propsDuration))).substr(1, 999)), Int);
                            }
                        } else {
                            var propsDuration2: Array<Float>;
                            propsDuration2 = cast cast propsDuration;
                            if (propsDuration2.length == 1) {
                                if (flag3 || Cdb.NO_RANDOM) {
                                    dur = propsDuration2[0];
                                } else {
                                    var base_var178: Float = propsDuration2[0];
                                    var value2: Float;
                                    if (rand3 == null) {
                                        value2 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value2 = 0.9 + rand3.rand() * 0.20000000000000007;
                                    }
                                    var value: Float;
                                    value = base_var178 * value2;
                                    dur = ((Type.typeof(propsDuration2[0]) == Type.ValueType.TInt ? Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))) : value));
                                }
                            } else {
                                if (flag3) {
                                    dur = (propsDuration2[0] + propsDuration2[1]) * 0.5;
                                } else {
                                    if (rand3 == null) {
                                        var propsDuration3: Float;
                                        propsDuration3 = propsDuration2[0];
                                        var propsDuration4: Float = propsDuration2[1];
                                        dur = propsDuration3 + Math.random() * (propsDuration4 - propsDuration3);
                                    } else {
                                        var propsDuration5: Float;
                                        propsDuration5 = propsDuration2[0];
                                        dur = propsDuration5 + rand3.rand() * (propsDuration2[1] - propsDuration5);
                                    }
                                }
                            }
                        }
                    default:
                        dur = 0.0;
                }
            }
            var propsTick: Null<Float> = inf.props.tick;
            if (propsTick == null) {
                tick = 0.0;
            } else {
                switch (Type.typeof(propsTick)) {
                    case TInt, TFloat:
                        tick = cast(propsTick, Float);
                    case TBool:
                        tick = (cast(propsTick, Bool) == true ? 1.0 : 0.0);
                    case TClass(var269):
                        if (var269 != hl.types.ArrayBase) {
                            if (var269 != String) {
                                tick = 0.0;
                            } else {
                                tick = cast(Std.parseInt("0x" + ((propsTick == null ? null : Std.string(propsTick))).substr(1, 999)), Int);
                            }
                        } else {
                            var propsTick2: Array<Float>;
                            propsTick2 = cast cast propsTick;
                            if (propsTick2.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    tick = propsTick2[0];
                                } else {
                                    var base_var312: Float = propsTick2[0];
                                    var value4: Float;
                                    if (rand == null) {
                                        value4 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value4 = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value3: Float;
                                    value3 = base_var312 * value4;
                                    tick = ((Type.typeof(propsTick2[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3));
                                }
                            } else {
                                if (flag) {
                                    tick = (propsTick2[0] + propsTick2[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsTick3: Float;
                                        propsTick3 = propsTick2[0];
                                        var propsTick4: Float = propsTick2[1];
                                        tick = propsTick3 + Math.random() * (propsTick4 - propsTick3);
                                    } else {
                                        var propsTick5: Float;
                                        propsTick5 = propsTick2[0];
                                        tick = propsTick5 + rand.rand() * (propsTick2[1] - propsTick5);
                                    }
                                }
                            }
                        }
                    default:
                        tick = 0.0;
                }
            }
            var propsPrct: Null<Float> = inf.props.prct;
            if (propsPrct == null) {
                prct = 0.0;
            } else {
                switch (Type.typeof(propsPrct)) {
                    case TInt, TFloat:
                        prct = cast(propsPrct, Float);
                    case TBool:
                        prct = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(var407):
                        if (var407 != hl.types.ArrayBase) {
                            if (var407 != String) {
                                prct = 0.0;
                            } else {
                                prct = cast(Std.parseInt("0x" + ((propsPrct == null ? null : Std.string(propsPrct))).substr(1, 999)), Int);
                            }
                        } else {
                            var propsPrct2: Array<Float>;
                            propsPrct2 = cast cast propsPrct;
                            if (propsPrct2.length == 1) {
                                if (flag2 || Cdb.NO_RANDOM) {
                                    prct = propsPrct2[0];
                                } else {
                                    var base_var450: Float = propsPrct2[0];
                                    var value6: Float;
                                    if (rand2 == null) {
                                        value6 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value6 = 0.9 + rand2.rand() * 0.20000000000000007;
                                    }
                                    var value5: Float;
                                    value5 = base_var450 * value6;
                                    prct = ((Type.typeof(propsPrct2[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5));
                                }
                            } else {
                                if (flag2) {
                                    prct = (propsPrct2[0] + propsPrct2[1]) * 0.5;
                                } else {
                                    if (rand2 == null) {
                                        var propsPrct3: Float;
                                        propsPrct3 = propsPrct2[0];
                                        var propsPrct4: Float = propsPrct2[1];
                                        prct = propsPrct3 + Math.random() * (propsPrct4 - propsPrct3);
                                    } else {
                                        var propsPrct5: Float;
                                        propsPrct5 = propsPrct2[0];
                                        prct = propsPrct5 + rand2.rand() * (propsPrct2[1] - propsPrct5);
                                    }
                                }
                            }
                        }
                    default:
                        prct = 0.0;
                }
            }
            var value7: Float = this.maxLife * (prct * (dur / tick));
            var n3: Int;
            if (value7 > 0.0) {
                var n4: Int;
                n4 = Std.int(value7 + 0.5);
                n3 = (n4 < value7 ? n4 + 1 : n4);
            } else {
                if (value7 < 0.0) {
                    var n5: Int;
                    n5 = Std.int(value7 - 0.5);
                    n3 = (n5 < value7 ? n5 + 1 : n5);
                } else {
                    n3 = 0;
                }
            }
            new pow.Heal(this, n3, dur, tick);
            this.cd._setF(-1809842176, dur * this.cd.baseFps, false);
        }
    }

    public override function preUpdate(): Void {
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var fn: ((Int, Int) -> Bool);
        if (!this.awake) {
            return;
        }
        super.preUpdate();
        if (!super.isUnconscious()) {
            this.updateInteraction();
        }
        this.frameWalkSpd = 0.0;
        var controller2: tool.Controller.ControllerAccess;
        if (!this.controlsLocked()) {
            if (this.affects[3].length <= 0 && !super.moveBlocked() && !this.moveControlled()) {
                controller2 = this.controller;
                var n32: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int> = controller2.getMovementSticks(null);
                var value3: Float = ({var neg=11;var pos=13;var zone=controller2.leftDeadZone;if(controller2.isInputLocked()){0.;}else if(controller2.parent.isHeld(neg)){-1.*n32;}else if(controller2.parent.isHeld(pos)){1.*n32;}else if(controller2.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks){var gp=controller2.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n32;}});
                if (value3 < 0.0 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                    if (this.dir != -1 && this.dx != 0.0) {
                        this.accelFactor = 0.0;
                        var flag: Bool;
                        flag =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        if (flag) {
                            if (this.affects[0].length <= 0 && !this.cd.fastCheck.exists(1264582656)) {
                                this.spr.get_anim().play("volte", null, null);
                            }
                        }
                    }
                    {var face=-1;                if (this.onDirChange != null && this.dir != face) {
                            this.onDirChange(face);
                        }
                        @:bypassAccessor this.dir = face;}
                    var controller3: tool.Controller.ControllerAccess = this.controller;
                    var n33: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                    var value4=({var neg=11;var pos=13;var zone=controller3.leftDeadZone;if(controller3.isInputLocked()){0.;}else if(controller3.parent.isHeld(neg)){-1.*n33;}else if(controller3.parent.isHeld(pos)){1.*n33;}else if(controller3.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks2){var gp=controller3.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n33;}});
                    {var speed=value4;                this.frameWalkSpd = (speed < 0.0 ? -speed : speed);}
                    var frameWalkSpd = this.frameWalkSpd;
                    if (frameWalkSpd < 0.7) {
                        var cd2: tool.Cooldown = this.cd;
                        cd2._setF(222298112, 3.0, false);
                    }
                }
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var n34: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller6.getMovementSticks(null);
                var value5=({var neg=11;var pos=13;var zone=controller6.leftDeadZone;if(controller6.isInputLocked()){0.;}else if(controller6.parent.isHeld(neg)){-1.*n34;}else if(controller6.parent.isHeld(pos)){1.*n34;}else if(controller6.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks3){var gp=controller6.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n34;}});
                if (value5 > 0.0 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                    if (this.dir != 1 && this.dx != 0.0) {
                        this.accelFactor = 0.0;
                        var flag2: Bool;
                        flag2 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        if (flag2) {
                            if (this.affects[0].length <= 0 && !this.cd.fastCheck.exists(1264582656)) {
                                this.spr.get_anim().play("volte", null, null);
                            }
                        }
                    }
                    {var face=1;                if (this.onDirChange != null && this.dir != face) {
                            this.onDirChange(face);
                        }
                        @:bypassAccessor this.dir = face;}
                    var controller4: tool.Controller.ControllerAccess = this.controller;
                    var n35: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks4: Array<Int> = controller4.getMovementSticks(null);
                    var value2 = ({var neg=11;var pos=13;var zone=controller4.leftDeadZone;if(controller4.isInputLocked()){0.;}else if(controller4.parent.isHeld(neg)){-1.*n35;}else if(controller4.parent.isHeld(pos)){1.*n35;}else if(controller4.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks4){var gp=controller4.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n35;}});
                    {var speed=value2;                this.frameWalkSpd = (speed < 0.0 ? -speed : speed);}
                    var frameWalkSpd2 = this.frameWalkSpd;
                    if (frameWalkSpd2 < 0.7) {
                        this.cd._setF(222298112,2.,false);
                    }
                }
            }
        }
        var controller7: tool.Controller.ControllerAccess = this.controller;
        var n36: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks5: Array<Int> = controller7.getMovementSticks(null);
        var value6: Float = ({var neg=11;var pos=13;var zone=controller7.leftDeadZone;if(controller7.isInputLocked()){0.;}else if(controller7.parent.isHeld(neg)){-1.*n36;}else if(controller7.parent.isHeld(pos)){1.*n36;}else if(controller7.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks5){var gp=controller7.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n36;}});
        var flag4: Bool;
        if (!(value6 < 0.0)) {
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var n37: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks6: Array<Int> = controller8.getMovementSticks(null);
            var value7: Float = ({var neg=11;var pos=13;var zone=controller8.leftDeadZone;if(controller8.isInputLocked()){0.;}else if(controller8.parent.isHeld(neg)){-1.*n37;}else if(controller8.parent.isHeld(pos)){1.*n37;}else if(controller8.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks6){var gp=controller8.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n37;}});
            flag4 = !(value7 > 0.0);
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.accelFactor = 1.0;
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "volte") {
                    this.spr.get_anim().stopWithStateAnims();
                }
            }
        }
        this.weaponsManager.preUpdate();
        this.mainSkillsManager.preUpdate();
        this.activeSkillsManager.preUpdate();
        if (!this.isChargingSkill() || this.chargingSkillAllowCrouch()) {
            var flag5: Bool;
            if (!this.controlsLocked()) {
                flag5 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag5 = false;
            }
            var flag6: Bool;
            if (flag5) {
                var controller9: tool.Controller.ControllerAccess = this.controller;
                var n38: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                controller9.getMovementSticks(true);
                var frameWalkSpd2=({var neg=12;var pos=10;var zone=controller9.leftDeadZone;if(controller9.isInputLocked()){0.;}else if(controller9.parent.isHeld(neg)){-1.*n38;}else if(controller9.parent.isHeld(pos)){1.*n38;}else 0.;});
                flag6 = frameWalkSpd2 < 0.0;
            } else {
                flag6 = false;
            }
            if (flag6) {
                this.setAffectS(0, 0.05);
            }
            var flag7: Bool;
            if (this.controlsLocked() && this._level != null) {
                flag7 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag7 = false;
            }
            if (flag7) {
                if (this.affects[0].length > 0) {
                    this.setAffectS(0, 0.06);
                }
            }
        }
        var flag8: Bool;
        flag8 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag8) {
            {var cd=this.cd; var fps=this.cd; cd._setF(734003200,this.get_infos().props.coyoteTime*fps.baseFps,false);}
        }
        var flag9: Bool;
        if (!super.moveBlocked()) {
            flag9 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag9 = false;
        }
        var flag10: Bool;
        if (flag9 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && !this.controlsLocked() && !this.cd.fastCheck.exists(736100352) && !this.cd.fastCheck.exists(-1845493760)) {
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var n39: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller10.getMovementSticks(true);
            var value8=({var neg=12;var pos=10;var zone=controller10.leftDeadZone;if(controller10.isInputLocked()){0.;}else if(controller10.parent.isHeld(neg)){-1.*n39;}else if(controller10.parent.isHeld(pos)){1.*n39;}else 0.;});
            flag10 = value8 > 0.0;
        } else {
            flag10 = false;
        }
        var flag11: Bool;
        if (flag10) {
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var n41: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks7: Array<Int> = controller11.getMovementSticks(null);
            var value9: Float = ({var neg=11;var pos=13;var zone=controller11.leftDeadZone;if(controller11.isInputLocked()){0.;}else if(controller11.parent.isHeld(neg)){-1.*n41;}else if(controller11.parent.isHeld(pos)){1.*n41;}else if(controller11.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks7){var gp=controller11.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n41;}});
            var speed=value9;        flag11 = (speed < 0.0 ? -speed : speed) <= 0.67;
        } else {
            flag11 = false;
        }
        var flag12: Bool;
        if(flag11 && this.affects[13].length<=0){
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var n42: Int = this.cx + this.cy * levelMap2.wid;
            if (n42 >= levelMap2.fastSpots.length) {
                flag12 = false;
            } else {
                var fastSpot: SpotFlags = levelMap2.fastSpots[n42];
                var spotK8: Int = 0;
                if (fastSpot != null && (spotK8 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK8 != 0) { flag12 = true; } else { flag12 = false; }
            }
        } else {
            flag12 = false;
        }
        if (flag12) {
            this.startClimbing(true);
        }
        var flag14: Bool;
        if (!super.moveBlocked()) {
            var flag15: Bool;
            flag15=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag14 = !flag15;
        } else {
            flag14 = false;
        }
        var flag16: Bool;
        if (flag14 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && !this.controlsLocked() && !this.cd.fastCheck.exists(736100352) && !this.cd.fastCheck.exists(-1845493760) && this.affects[11].length<=0 && this.affects[13].length<=0){
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var n43: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller12.getMovementSticks(true);
            var value10:Float=({var neg=12;var pos=10;var zone=controller12.leftDeadZone;if(controller12.isInputLocked()){0.;}else if(controller12.parent.isHeld(neg)){-1.*n43;}else if(controller12.parent.isHeld(pos)){1.*n43;}else 0.;});
            if(!(value10>0.0)){
                var controller13: tool.Controller.ControllerAccess = this.controller;
                var n44: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                controller13.getMovementSticks(true);
                var value11=({var neg=12;var pos=10;var zone=controller13.leftDeadZone;if(controller13.isInputLocked()){0.;}else if(controller13.parent.isHeld(neg)){-1.*n44;}else if(controller13.parent.isHeld(pos)){1.*n44;}else 0.;});
                flag16 = value11 < 0.0;
            } else {
                flag16 = true;
            }
        } else {
            flag16 = false;
        }
        if (flag16) {
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var n45: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller14.getMovementSticks(true);
            var value10:Float=({var neg=12;var pos=10;var zone=controller14.leftDeadZone;if(controller14.isInputLocked()){0.;}else if(controller14.parent.isHeld(neg)){-1.*n45;}else if(controller14.parent.isHeld(pos)){1.*n45;}else 0.;});
            var flag17: Bool;
            if (value10 > 0.0) {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                var n46: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks8: Array<Int> = controller15.getMovementSticks(null);
                var value10:Float= ({var neg=11;var pos=13;var zone=controller15.leftDeadZone;if(controller15.isInputLocked()){0.;}else if(controller15.parent.isHeld(neg)){-1.*n46;}else if(controller15.parent.isHeld(pos)){1.*n46;}else if(controller15.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks8){var gp=controller15.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n46;}});
                var speed=value10;            flag17 = (speed < 0.0 ? -speed : speed) <= 0.67;
            } else {
                flag17 = false;
            }
            if (flag17) {
                var levelMap3: LevelMap;
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var n47: Int = this.cx + this.cy * levelMap3.wid;
                var flag18: Bool;
                if (n47 >= levelMap3.fastSpots.length) {
                    flag18 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap3.fastSpots[n47];
                    var spotK9: Int = 0;
                    if (fastSpot2 != null && (spotK9 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK9 != 0) { flag18 = true; } else { flag18 = false; }
                }
                if (flag18) {
                    this.startClimbing(true);
                } else {
                    var levelMap4: LevelMap;
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    var n48: Int = this.cx + 1 + this.cy * levelMap4.wid;
                    var flag19: Bool;
                    if (n48 >= levelMap4.fastSpots.length) {
                        flag19 = false;
                    } else {
                        var fastSpot3: SpotFlags = levelMap4.fastSpots[n48];
                        var spotK10: Int = 0;
                        if (fastSpot3 != null && (spotK10 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK10 != 0) { flag19 = true; } else { flag19 = false; }
                    }
                    var n49: Bool;
                    if (flag19) {
                        var levelMap5: LevelMap;
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        var n50: Int = this.cx + 1;
                        var cy2: Int = this.cy;
                        n49 = !(levelMap5.hasColl(n50, cy2));
                    } else {
                        n49 = false;
                    }
                    if (n49) {
                        var n51: Int = this.cx + 1;
                        this.setPosCase(n51, this.cy, 0.25, this.yr);
                        this.startClimbing(true);
                    } else {
                        var n52: LevelMap;
                        if (this._level == null) {
                            n52 = null;
                        } else {
                            n52 = this._level.map;
                        }
                        var n53: Int = this.cx - 1 + this.cy * n52.wid;
                        var flag3: Bool;
                        if (n53 >= n52.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot4: SpotFlags = n52.fastSpots[n53];
                            var spotK11: Int = 0;
                            if (fastSpot4 != null && (spotK11 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK11 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                        var flag20: Bool;
                        if (flag3) {
                            var levelMap6: LevelMap;
                            if (this._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = this._level.map;
                            }
                            var n54: Int = this.cx - 1;
                            var cy3: Int = this.cy;
                            flag20 = !(levelMap6.hasColl(n54, cy3));
                        } else {
                            flag20 = false;
                        }
                        if (flag20) {
                            var n55: Int = this.cx - 1;
                            this.setPosCase(n55, this.cy, 0.75, this.yr);
                            this.startClimbing(true);
                        } else {
                            var levelMap7: LevelMap;
                            if (this._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = this._level.map;
                            }
                            var n56: Int = this.cx + (this.cy - 1) * levelMap7.wid;
                            var flag21: Bool;
                            if (n56 >= levelMap7.fastSpots.length) {
                                flag21 = false;
                            } else {
                                var fastSpot5: SpotFlags = levelMap7.fastSpots[n56];
                                var spotK12: Int = 0;
                                if (fastSpot5 != null && (spotK12 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK12 != 0) { flag21 = true; } else { flag21 = false; }
                            }
                            if (flag21) {
                                this.startClimbing(true);
                            } else {
                                var levelMap8: LevelMap;
                                if (this._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = this._level.map;
                                }
                                var n57: Int = this.cx + 1 + (this.cy - 1) * levelMap8.wid;
                                var flag22: Bool;
                                if (n57 >= levelMap8.fastSpots.length) {
                                    flag22 = false;
                                } else {
                                    var fastSpot6: SpotFlags = levelMap8.fastSpots[n57];
                                    var spotK13: Int = 0;
                                    if (fastSpot6 != null && (spotK13 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK13 != 0) { flag22 = true; } else { flag22 = false; }
                                }
                                var flag23: Bool;
                                if (flag22) {
                                    var levelMap9: LevelMap;
                                    if (this._level == null) {
                                        levelMap9 = null;
                                    } else {
                                        levelMap9 = this._level.map;
                                    }
                                    var n58: Int = this.cx + 1;
                                    var n59: Int = this.cy - 1;
                                    flag23 = !(levelMap9.hasColl(n58, n59));
                                } else {
                                    flag23 = false;
                                }
                                var ladderFeetHasColl: Bool;
                                if (flag23) {
                                    var levelMap10: LevelMap;
                                    if (this._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = this._level.map;
                                    }
                                    var n60: Int = this.cx + 1;
                                    var cy4: Int = this.cy;
                                    ladderFeetHasColl = levelMap10.hasColl(n60, cy4);
                                    var n61: Int = this.cx + 1;
                                    var cy: Int;
                                    if (ladderFeetHasColl) {
                                        cy = this.cy - 1;
                                    } else {
                                        cy = this.cy;
                                    }
                                    var value12: Null<Float> = 0.25;
                                    var value13: Null<Float>;
                                    if (ladderFeetHasColl) {
                                        var value10:Float= cast 1;
                                        value13 = value10;
                                    } else {
                                        var value10:Float= this.yr;
                                        value13 = value10;
                                    }
                                    this.setPosCase(n61, cy, value12, value13);
                                    this.startClimbing(true);
                                } else {
                                    var levelMap11: LevelMap;
                                    if (this._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = this._level.map;
                                    }
                                    var n62: Int = this.cx - 1 + (this.cy - 1) * levelMap11.wid;
                                    var flag24: Bool;
                                    if (n62 >= levelMap11.fastSpots.length) {
                                        flag24 = false;
                                    } else {
                                        var fastSpot7: SpotFlags = levelMap11.fastSpots[n62];
                                        var spotK14: Int = 0;
                                        if (fastSpot7 != null && (spotK14 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK14 != 0) { flag24 = true; } else { flag24 = false; }
                                    }
                                    var flag25: Bool;
                                    if (flag24) {
                                        var n63: LevelMap;
                                        if (this._level == null) {
                                            n63 = null;
                                        } else {
                                            n63 = this._level.map;
                                        }
                                        var n64: Int = this.cx - 1;
                                        var n65: Int = this.cy - 1;
                                        flag25 = !(n63.hasColl(n64, n65));
                                    } else {
                                        flag25 = false;
                                    }
                                    if (flag25) {
                                        var levelMap12: LevelMap;
                                        if (this._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = this._level.map;
                                        }
                                        var n66: Int = this.cx - 1;
                                        var cy5: Int = this.cy;
                                        ladderFeetHasColl = levelMap12.hasColl(n66, cy5);
                                        var n67: Int = this.cx - 1;
                                        var cy6: Int;
                                        if (ladderFeetHasColl) {
                                            cy6 = this.cy - 1;
                                        } else {
                                            cy6 = this.cy;
                                        }
                                        var value14: Null<Float> = 0.75;
                                        var value15: Null<Float>;
                                        if (ladderFeetHasColl) {
                                            var value10:Float= cast 1;
                                            value15 = value10;
                                        } else {
                                            var value10:Float= this.yr;
                                            value15 = value10;
                                        }
                                        this.setPosCase(n67, cy6, value14, value15);
                                        this.startClimbing(true);
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                var controller16: tool.Controller.ControllerAccess = this.controller;
                var n68: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                controller16.getMovementSticks(true);
                var value16=({var neg=12;var pos=10;var zone=controller16.leftDeadZone;if(controller16.isInputLocked()){0.;}else if(controller16.parent.isHeld(neg)){-1.*n68;}else if(controller16.parent.isHeld(pos)){1.*n68;}else 0.;});
                var flag26: Bool;
                if (value16 < 0.0) {
                    var controller5: tool.Controller.ControllerAccess = this.controller;
                    var n69: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks9: Array<Int> = controller5.getMovementSticks(null);
                    var value17: Float = ({var neg=11;var pos=13;var zone=controller5.leftDeadZone;if(controller5.isInputLocked()){0.;}else if(controller5.parent.isHeld(neg)){-1.*n69;}else if(controller5.parent.isHeld(pos)){1.*n69;}else if(controller5.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks9){var gp=controller5.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n69;}});
                    var speed=value17;                flag26 = (speed < 0.0 ? -speed : speed) <= 0.67;
                } else {
                    flag26 = false;
                }
                if (flag26) {
                    var levelMap13: LevelMap;
                    if (this._level == null) {
                        levelMap13 = null;
                    } else {
                        levelMap13 = this._level.map;
                    }
                    var n70: Int = this.cx + this.cy * levelMap13.wid;
                    var flag27: Bool;
                    if (n70 >= levelMap13.fastSpots.length) {
                        flag27 = false;
                    } else {
                        var fastSpot8: SpotFlags = levelMap13.fastSpots[n70];
                        var spotK15: Int = 0;
                        if (fastSpot8 != null && (spotK15 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK15 != 0) { flag27 = true; } else { flag27 = false; }
                    }
                    var flag28: Bool;
                    if (flag27) {
                        var levelMap14: LevelMap;
                        if (this._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = this._level.map;
                        }
                        var n71: Int = this.cx + (this.cy - 2) * levelMap14.wid;
                        if (n71 >= levelMap14.fastSpots.length) {
                            flag28 = false;
                        } else {
                            var fastSpot9: SpotFlags = levelMap14.fastSpots[n71];
                            var spotK16: Int = 0;
                            if (fastSpot9 != null && (spotK16 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << spotK16 != 0) { flag28 = true; } else { flag28 = false; }
                        }
                    } else {
                        flag28 = false;
                    }
                    var flag29: Bool;
                    if (flag28) {
                        var levelMap15: LevelMap;
                        if (this._level == null) {
                            levelMap15 = null;
                        } else {
                            levelMap15 = this._level.map;
                        }
                        var n72: Int = this.cx + (this.cy + 2) * levelMap15.wid;
                        if (n72 >= levelMap15.fastSpots.length) {
                            flag29 = false;
                        } else {
                            var fastSpot10: SpotFlags = levelMap15.fastSpots[n72];
                            var spotK17: Int = 0;
                            if (fastSpot10 != null && (spotK17 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spotK17 != 0) { flag29 = true; } else { flag29 = false; }
                        }
                    } else {
                        flag29 = false;
                    }
                    if (flag29) {
                        this.startClimbing(true);
                    } else {
                        var levelMap16: LevelMap;
                        if (this._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = this._level.map;
                        }
                        var n73: Int = this.cx + 1 + this.cy * levelMap16.wid;
                        var flag30: Bool;
                        if (n73 >= levelMap16.fastSpots.length) {
                            flag30 = false;
                        } else {
                            var fastSpot11: SpotFlags = levelMap16.fastSpots[n73];
                            var spotK18: Int = 0;
                            if (fastSpot11 != null && (spotK18 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << spotK18 != 0) { flag30 = true; } else { flag30 = false; }
                        }
                        var flag31: Bool;
                        if (flag30) {
                            var levelMap17: LevelMap;
                            if (this._level == null) {
                                levelMap17 = null;
                            } else {
                                levelMap17 = this._level.map;
                            }
                            var n74: Int = this.cx + 1 + (this.cy - 2) * levelMap17.wid;
                            if (n74 >= levelMap17.fastSpots.length) {
                                flag31 = false;
                            } else {
                                var fastSpot12: SpotFlags = levelMap17.fastSpots[n74];
                                var spotK19: Int = 0;
                                if (fastSpot12 != null && (spotK19 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << spotK19 != 0) { flag31 = true; } else { flag31 = false; }
                            }
                        } else {
                            flag31 = false;
                        }
                        var flag32: Bool;
                        if (flag31) {
                            var levelMap18: LevelMap;
                            if (this._level == null) {
                                levelMap18 = null;
                            } else {
                                levelMap18 = this._level.map;
                            }
                            var n75: Int = this.cx + 1 + (this.cy + 2) * levelMap18.wid;
                            if (n75 >= levelMap18.fastSpots.length) {
                                flag32 = false;
                            } else {
                                var fastSpot13: SpotFlags = levelMap18.fastSpots[n75];
                                var spotK20: Int = 0;
                                if (fastSpot13 != null && (spotK20 > 31 ? fastSpot13.high : fastSpot13.low) & 1 << spotK20 != 0) { flag32 = true; } else { flag32 = false; }
                            }
                        } else {
                            flag32 = false;
                        }
                        var flag33: Bool;
                        if (flag32) {
                            var levelMap19: LevelMap;
                            if (this._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = this._level.map;
                            }
                            var n76: Int = this.cx + 1;
                            var n77: Int = this.cy + 2;
                            flag33 = !(levelMap19.hasColl(n76, n77));
                        } else {
                            flag33 = false;
                        }
                        if (flag33) {
                            this.setPosCase(this.cx + 1, this.cy, 0.25, this.yr);
                            this.startClimbing(true);
                        } else {
                            var levelMap20: LevelMap;
                            if (this._level == null) {
                                levelMap20 = null;
                            } else {
                                levelMap20 = this._level.map;
                            }
                            var n78: Int = this.cx - 1 + this.cy * levelMap20.wid;
                            var flag34: Bool;
                            if (n78 >= levelMap20.fastSpots.length) {
                                flag34 = false;
                            } else {
                                var fastSpot14: SpotFlags = levelMap20.fastSpots[n78];
                                var spotK21: Int = 0;
                                if (fastSpot14 != null && (spotK21 > 31 ? fastSpot14.high : fastSpot14.low) & 1 << spotK21 != 0) { flag34 = true; } else { flag34 = false; }
                            }
                            var flag35: Bool;
                            if (flag34) {
                                var levelMap21: LevelMap;
                                if (this._level == null) {
                                    levelMap21 = null;
                                } else {
                                    levelMap21 = this._level.map;
                                }
                                var n79: Int = this.cx - 1 + (this.cy - 2) * levelMap21.wid;
                                if (n79 >= levelMap21.fastSpots.length) {
                                    flag35 = false;
                                } else {
                                    var fastSpot15: SpotFlags = levelMap21.fastSpots[n79];
                                    var spotK22: Int = 0;
                                    if (fastSpot15 != null && (spotK22 > 31 ? fastSpot15.high : fastSpot15.low) & 1 << spotK22 != 0) { flag35 = true; } else { flag35 = false; }
                                }
                            } else {
                                flag35 = false;
                            }
                            var flag36: Bool;
                            if (flag35) {
                                var levelMap22: LevelMap;
                                if (this._level == null) {
                                    levelMap22 = null;
                                } else {
                                    levelMap22 = this._level.map;
                                }
                                var n80: Int = this.cx - 1 + (this.cy + 2) * levelMap22.wid;
                                if (n80 >= levelMap22.fastSpots.length) {
                                    flag36 = false;
                                } else {
                                    var fastSpot16: SpotFlags = levelMap22.fastSpots[n80];
                                    var spotK23: Int = 0;
                                    if (fastSpot16 != null && (spotK23 > 31 ? fastSpot16.high : fastSpot16.low) & 1 << spotK23 != 0) { flag36 = true; } else { flag36 = false; }
                                }
                            } else {
                                flag36 = false;
                            }
                            var flag37: Bool;
                            if (flag36) {
                                var levelMap23: LevelMap;
                                if (this._level == null) {
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = this._level.map;
                                }
                                var n81: Int = this.cx - 1;
                                var n82: Int = this.cy + 2;
                                flag37 = !(levelMap23.hasColl(n81, n82));
                            } else {
                                flag37 = false;
                            }
                            if (flag37) {
                                this.setPosCase(this.cx - 1, this.cy, 0.75, this.yr);
                                this.startClimbing(true);
                            }
                        }
                    }
                }
            }
            var flag38: Bool;
            if(this.collisionMode==CollisionMode.Ladder || this.collisionMode==CollisionMode.WallGrab){
                var controller17: tool.Controller.ControllerAccess = this.controller;
                var n83: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                controller17.getMovementSticks(true);
                var value18=({var neg=12;var pos=10;var zone=controller17.leftDeadZone;if(controller17.isInputLocked()){0.;}else if(controller17.parent.isHeld(neg)){-1.*n83;}else if(controller17.parent.isHeld(pos)){1.*n83;}else 0.;});
                flag38 = value18 > 0.0;
            }else flag38=false;
            if (flag38) {
                var levelMap24: LevelMap;
                if (this._level == null) {
                    levelMap24 = null;
                } else {
                    levelMap24 = this._level.map;
                }
                var n84: Int = this.cx + (this.cy - 1) * levelMap24.wid;
                var flag39: Bool;
                if (n84 >= levelMap24.fastSpots.length) {
                    flag39 = false;
                } else {
                    var fastSpot17: SpotFlags = levelMap24.fastSpots[n84];
                    var spotK24: Int = 0;
                    if (fastSpot17 != null && (spotK24 > 31 ? fastSpot17.high : fastSpot17.low) & 1 << spotK24 != 0) { flag39 = true; } else { flag39 = false; }
                }
                if (!flag39) {
                    this.exitLadderTop(this.cy - 1);
                } else {
                    var levelMap25: LevelMap;
                    if (this._level == null) {
                        levelMap25 = null;
                    } else {
                        levelMap25 = this._level.map;
                    }
                    var n85: Int = this.cx + (this.cy - 2) * levelMap25.wid;
                    var flag40: Bool;
                    if (n85 >= levelMap25.fastSpots.length) {
                        flag40 = false;
                    } else {
                        var fastSpot18: SpotFlags = levelMap25.fastSpots[n85];
                        var spotK25: Int = 0;
                        if (fastSpot18 != null && (spotK25 > 31 ? fastSpot18.high : fastSpot18.low) & 1 << spotK25 != 0) { flag40 = true; } else { flag40 = false; }
                    }
                    if (!flag40) {
                        this.exitLadderTop(this.cy - 2);
                    }
                }
            }
        }
        if (!super.moveBlocked() && !this.controlsLocked() && !this.cd.fastCheck.exists(-1841299456) && this.collisionMode == CollisionMode.Ladder) {
            var controller18: tool.Controller.ControllerAccess = this.controller;
            var n86: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller18.getMovementSticks(true);
            var value10:Float=({var neg=12;var pos=10;var zone=controller18.leftDeadZone;if(controller18.isInputLocked()){0.;}else if(controller18.parent.isHeld(neg)){-1.*n86;}else if(controller18.parent.isHeld(pos)){1.*n86;}else 0.;});
            if (value10 > 0.0) {
                this.climbPushDir = -1;
            }
            var controller19: tool.Controller.ControllerAccess = this.controller;
            var n87: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller19.getMovementSticks(true);
            var value19=({var neg=12;var pos=10;var zone=controller19.leftDeadZone;if(controller19.isInputLocked()){0.;}else if(controller19.parent.isHeld(neg)){-1.*n87;}else if(controller19.parent.isHeld(pos)){1.*n87;}else 0.;});
            if (value19 < 0.0) {
                this.climbPushDir = 1;
            }
        }
        var flag41: Bool;
        if (!super.moveBlocked() && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && !this.controlsLocked()) {
            flag41 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag41 = false;
        }
        var flag42: Bool;
        if (flag41 && !this.cd.fastCheck.exists(736100352) && !this.cd.fastCheck.exists(-1845493760)) {
            var controller20: tool.Controller.ControllerAccess = this.controller;
            var n88: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller20.getMovementSticks(true);
            var value20=({var neg=12;var pos=10;var zone=controller20.leftDeadZone;if(controller20.isInputLocked()){0.;}else if(controller20.parent.isHeld(neg)){-1.*n88;}else if(controller20.parent.isHeld(pos)){1.*n88;}else 0.;});
            flag42 = value20 < 0.0;
        } else {
            flag42 = false;
        }
        var flag43: Bool;
        if (flag42) {
            var controller21: tool.Controller.ControllerAccess = this.controller;
            var n89: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks10: Array<Int> = controller21.getMovementSticks(null);
            var value21: Float = ({var neg=11;var pos=13;var zone=controller21.leftDeadZone;if(controller21.isInputLocked()){0.;}else if(controller21.parent.isHeld(neg)){-1.*n89;}else if(controller21.parent.isHeld(pos)){1.*n89;}else if(controller21.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks10){var gp=controller21.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n89;}});
            var speed=value21;        flag43 = (speed < 0.0 ? -speed : speed) <= 0.67;
        } else {
            flag43 = false;
        }
        if (flag43) {
            if (this.affects[13].length <= 0) {
                var levelMap26: LevelMap;
                if (this._level == null) {
                    levelMap26 = null;
                } else {
                    levelMap26 = this._level.map;
                }
                var n90: Int = this.cx - 1 + this.cy * levelMap26.wid;
                var flag44: Bool;
                if (n90 >= levelMap26.fastSpots.length) {
                    flag44 = false;
                } else {
                    var fastSpot19: SpotFlags = levelMap26.fastSpots[n90];
                    var spotK26: Int = 1;
                    if (fastSpot19 != null && (spotK26 > 31 ? fastSpot19.high : fastSpot19.low) & 1 << spotK26 != 0) { flag44 = true; } else { flag44 = false; }
                }
                if (flag44) {
                    this.setPosCase(this.cx - 1, this.cy, cast 1, this.yr);
                }
                var levelMap27: LevelMap;
                if (this._level == null) {
                    levelMap27 = null;
                } else {
                    levelMap27 = this._level.map;
                }
                var n91: Int = this.cx + 1 + this.cy * levelMap27.wid;
                var flag45: Bool;
                if (n91 >= levelMap27.fastSpots.length) {
                    flag45 = false;
                } else {
                    var fastSpot20: SpotFlags = levelMap27.fastSpots[n91];
                    var spotK27: Int = 1;
                    if (fastSpot20 != null && (spotK27 > 31 ? fastSpot20.high : fastSpot20.low) & 1 << spotK27 != 0) { flag45 = true; } else { flag45 = false; }
                }
                if (flag45) {
                    this.setPosCase(this.cx + 1, this.cy, cast 0, this.yr);
                }
                var levelMap28: LevelMap;
                if (this._level == null) {
                    levelMap28 = null;
                } else {
                    levelMap28 = this._level.map;
                }
                var n92: Int = this.cx + this.cy * levelMap28.wid;
                var flag46: Bool;
                if (n92 >= levelMap28.fastSpots.length) {
                    flag46 = false;
                } else {
                    var fastSpot21: SpotFlags = levelMap28.fastSpots[n92];
                    var spotK28: Int = 1;
                    if (fastSpot21 != null && (spotK28 > 31 ? fastSpot21.high : fastSpot21.low) & 1 << spotK28 != 0) { flag46 = true; } else { flag46 = false; }
                }
                if (flag46) {
                    var play: AnimManager = this.spr.get_anim().play("endClimb", null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = 1.5;
                    }
                    play.reverse();
                    this.cancelMainSkills(null);
                    super.cancelVelocities();
                    this.setAffectS(1, 0.25);
                    var d: Float = this.spr.get_anim().getDurationF();
                    this.lockControlsF(d + 3.0);
                    this.xr = 0.5 - this.dir * 0.2;
                    this.dx = 0.0;
                    var cd5: tool.Cooldown = this.cd;
                    cd5._setF(-1839202304, d, false);
                    super.disableRepellingForS(0.6, true);
                    this.spr.get_anim().onEnd(function() {
                        var controller2: SpotFlags;
                        var n93: Int;
                        var flag47: Bool;
                        if (!this.isUnconscious()) {
                            var levelMap: LevelMap;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            var n40: Int = this.cx + this.cy * levelMap.wid;
                            var flag13: Bool;
                            if (n40 >= levelMap.fastSpots.length) {
                                flag13 = false;
                            } else {
                                controller2 = levelMap.fastSpots[n40];
                                var spotK29: Int = 1;
                                if (controller2 != null && (spotK29 > 31 ? controller2.high : controller2.low) & 1 << spotK29 != 0) { flag13 = true; } else { flag13 = false; }
                            }
                            flag47 = !flag13;
                        } else {
                            flag47 = true;
                        }
                        if (flag47) {
                            return;
                        }
                        this.removeAllAffects(0);
                        this.removeAllAffects(1);
                        this.startClimbing(true);
                        this.setPosCase(this.cx, this.cy + 3, this.xr, 0.5);
                        this.unlockControls();
                    });
                }
            }
        }
        if (this.collisionMode == CollisionMode.Ladder && !this.controlsLocked()) {
            var controller22: tool.Controller.ControllerAccess = this.controller;
            var n94: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks11: Array<Int> = controller22.getMovementSticks(null);
            var value22: Float = ({var neg=11;var pos=13;var zone=controller22.leftDeadZone;if(controller22.isInputLocked()){0.;}else if(controller22.parent.isHeld(neg)){-1.*n94;}else if(controller22.parent.isHeld(pos)){1.*n94;}else if(controller22.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks11){var gp=controller22.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n94;}});
            if (value22 < 0.0) {
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                @:bypassAccessor this.dir = -1;
            }
            var controller23: tool.Controller.ControllerAccess = this.controller;
            var n95: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks12: Array<Int> = controller23.getMovementSticks(null);
            var value23: Float = ({var neg=11;var pos=13;var zone=controller23.leftDeadZone;if(controller23.isInputLocked()){0.;}else if(controller23.parent.isHeld(neg)){-1.*n95;}else if(controller23.parent.isHeld(pos)){1.*n95;}else if(controller23.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks12){var gp=controller23.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n95;}});
            if (value23 > 0.0) {
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                @:bypassAccessor this.dir = 1;
            }
            var levelMap29: LevelMap;
            if (this._level == null) {
                levelMap29 = null;
            } else {
                levelMap29 = this._level.map;
            }
            var n96: Int = this.cx + (this.cy - 2) * levelMap29.wid;
            var flag48: Bool;
            if (n96 >= levelMap29.fastSpots.length) {
                flag48 = false;
            } else {
                var fastSpot22: SpotFlags = levelMap29.fastSpots[n96];
                var spotK30: Int = 1;
                if (fastSpot22 != null && (spotK30 > 31 ? fastSpot22.high : fastSpot22.low) & 1 << spotK30 != 0) { flag48 = true; } else { flag48 = false; }
            }
            var flag49: Bool;
            if (flag48) {
                var levelMap30: LevelMap;
                if (this._level == null) {
                    levelMap30 = null;
                } else {
                    levelMap30 = this._level.map;
                }
                var n97: Int = this.cx + (this.cy - 2) * levelMap30.wid;
                var flag50: Bool;
                if (n97 >= levelMap30.fastSpots.length) {
                    flag50 = false;
                } else {
                    var fastSpot23: SpotFlags = levelMap30.fastSpots[n97];
                    var spotK31: Int = 0;
                    if (fastSpot23 != null && (spotK31 > 31 ? fastSpot23.high : fastSpot23.low) & 1 << spotK31 != 0) { flag50 = true; } else { flag50 = false; }
                }
                flag49 = !flag50;
            } else {
                flag49 = false;
            }
            var flag51: Bool;
            if (flag49) {
                var controller24: tool.Controller.ControllerAccess = this.controller;
                var n98: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                controller24.getMovementSticks(true);
                var value24=({var neg=12;var pos=10;var zone=controller24.leftDeadZone;if(controller24.isInputLocked()){0.;}else if(controller24.parent.isHeld(neg)){-1.*n98;}else if(controller24.parent.isHeld(pos)){1.*n98;}else 0.;});
                flag51 = value24 > 0.0 || this.dy < 0.0 || this.bdy < 0.0 || this.climbPushDir < 0;
            } else {
                flag51 = false;
            }
            if (flag51) {
                this.exitLadderTop(this.cy - 2);
            }
            var levelMap31: LevelMap;
            if (this._level == null) {
                levelMap31 = null;
            } else {
                levelMap31 = this._level.map;
            }
            var n99: Int = this.cx + this.cy * levelMap31.wid;
            var flag52: Bool;
            if (n99 >= levelMap31.fastSpots.length) {
                flag52 = false;
            } else {
                var fastSpot24: SpotFlags = levelMap31.fastSpots[n99];
                var spotK32: Int = 2;
                if (fastSpot24 != null && (spotK32 > 31 ? fastSpot24.high : fastSpot24.low) & 1 << spotK32 != 0) { flag52 = true; } else { flag52 = false; }
            }
            var flag53: Bool;
            if (!flag52) {
                var levelMap32: LevelMap;
                if (this._level == null) {
                    levelMap32 = null;
                } else {
                    levelMap32 = this._level.map;
                }
                var n100: Int = this.cx + (this.cy + 1) * levelMap32.wid;
                var flag54: Bool;
                if (n100 >= levelMap32.fastSpots.length) {
                    flag54 = false;
                } else {
                    var fastSpot25: SpotFlags = levelMap32.fastSpots[n100];
                    var spotK33: Int = 2;
                    if (fastSpot25 != null && (spotK33 > 31 ? fastSpot25.high : fastSpot25.low) & 1 << spotK33 != 0) { flag54 = true; } else { flag54 = false; }
                }
                flag53 = flag54 && this.yr > 0.5;
            } else {
                flag53 = true;
            }
            var flag55: Bool;
            if (flag53) {
                var controller25: tool.Controller.ControllerAccess = this.controller;
                var n101: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                controller25.getMovementSticks(true);
                var value25=({var neg=12;var pos=10;var zone=controller25.leftDeadZone;if(controller25.isInputLocked()){0.;}else if(controller25.parent.isHeld(neg)){-1.*n101;}else if(controller25.parent.isHeld(pos)){1.*n101;}else 0.;});
                flag55 = value25 < 0.0 || this.dy > 0.0 || this.bdy > 0.0 || this.climbPushDir > 0;
            } else {
                flag55 = false;
            }
            if (flag55) {
                this.stopClimbing();
                this.cd._setF(736100352,0.7*this.cd.baseFps,false);
                this.dy = 0.2;
            }
        }
        var flag56: Bool;
        if (this.collisionMode == CollisionMode.Ladder) {
            var levelMap33: LevelMap;
            if (this._level == null) {
                levelMap33 = null;
            } else {
                levelMap33 = this._level.map;
            }
            var n102: Int = this.cx + this.cy * levelMap33.wid;
            var flag57: Bool;
            if (n102 >= levelMap33.fastSpots.length) {
                flag57 = false;
            } else {
                var fastSpot26: SpotFlags = levelMap33.fastSpots[n102];
                var spotK34: Int = 0;
                if (fastSpot26 != null && (spotK34 > 31 ? fastSpot26.high : fastSpot26.low) & 1 << spotK34 != 0) { flag57 = true; } else { flag57 = false; }
            }
            flag56 = !flag57;
        } else {
            flag56 = false;
        }
        var flag58: Bool;
        if (flag56) {
            var levelMap34: LevelMap;
            if (this._level == null) {
                levelMap34 = null;
            } else {
                levelMap34 = this._level.map;
            }
            var n103: Int = this.cx + (this.cy - 1) * levelMap34.wid;
            var flag59: Bool;
            if (n103 >= levelMap34.fastSpots.length) {
                flag59 = false;
            } else {
                var fastSpot27: SpotFlags = levelMap34.fastSpots[n103];
                var spotK35: Int = 0;
                if (fastSpot27 != null && (spotK35 > 31 ? fastSpot27.high : fastSpot27.low) & 1 << spotK35 != 0) { flag59 = true; } else { flag59 = false; }
            }
            flag58 = !flag59;
        } else {
            flag58 = false;
        }
        if (flag58) {
            this.stopClimbing();
        }
        if (this.nearbyMobCounts == null) {
            this.nearbyMobCounts = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        }
        var n104: Int = en.Hero.MAX_NEARBY_DIST + 1;
        for (d in 0...n104) {
            this.nearbyMobCounts[d] = 0;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var is2: Bool = Std.is(e, en.Mob);
            var sightCheckCase: Bool;
            if (is2 && e.life > 0 && !e.destroyed && e.canUpdate()) {
                if (!e.cd.fastCheck.exists(-1837105152)) {
                    var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;
                    var hasColl:Bool;if(Std.is(e,en.inter.Door)||Std.is(e,en.active.EtheralDoorSocle)){var map=(this._level==null?null:this._level.map);hasColl=map.hasColl(e.cx,e.cy);}else hasColl=false;
                    if (hasColl) {
                        sightCheckCase = this.sightCheckCase(e.cx-1,e.cy,(null:Null<Int>))||this.sightCheckCase(e.cx+1,e.cy,(null:Null<Int>));
                    } else {
                        var cx17: Int = this.cx;
                        var cx18: Float = cx17;
                        var xr4: Float = this.xr;
                        var n105: Int = Std.int((cx18 + xr4) * 24.0 / 24.0);
                        var cy11: Int = this.cy;
                        var cy12: Float = cy11;
                        var yr9: Float = this.yr;
                        var value26: Float = (cy12 + yr9) * 24.0;
                        var hei4: Float = this.hei;
                        var n106: Int = Std.int((value26 - hei4 * 0.5) / 24.0);
                        var cx19: Int = e.cx;
                        var cx20: Float = cx19;
                        var xr5: Float = e.xr;
                        var n107: Int = Std.int((cx20 + xr5) * 24.0 / 24.0);
                        var cy13: Int = e.cy;
                        var cy14: Float = cy13;
                        var yr10: Float = e.yr;
                        var value27: Float = (cy14 + yr10) * 24.0;
                        var hei5: Float = e.hei;
                        var n108: Int = Std.int((value27 - hei5 * 0.5) / 24.0);
                        if(spot!=null){
                            var n109: Int = n105;
                            var n110: Int = n106;
                            var n111: Int = n107;
                            var n112: Int = n108;
                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value28 = (n105 >= 0 && n105 < cellMap.wid && n106 >= 0 && n106 < cellMap.hei) && (!(cellMap.hasColl(n105, n106) && cellMap.collisions[n105 + n106 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n105 >= 0 && n105 < extraMap.wid && n106 >= 0 && n106 < extraMap.hei && (extraMap.collisions[n105 + n106 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n105, n106 + 1)) || ({ var probeY: Int = n106 - 1; n105 >= 0 && n105 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n105 + probeY * extraMap.wid] & 512 != 0; }))); }));
                            var flag60: Bool;
                            if (!value28) {
                                var levelMap35: LevelMap = (host._level == null ? null : host._level.map);
                                var spot2: Int = cast(spot, Int);
                                var wid12: Int = levelMap35.wid;
                                var n113: Int = n105 + n106 * wid12;
                                if (n113 >= levelMap35.fastSpots.length) {
                                    flag60 = false;
                                } else {
                                    var fastSpot28: SpotFlags = levelMap35.fastSpots[n113];
                                    if (fastSpot28 != null && (spot2 > 31 ? fastSpot28.high : fastSpot28.low) & 1 << spot2 != 0) { flag60 = true; } else { flag60 = false; }
                                }
                            } else {
                                flag60 = true;
                            }
                            var n46: Bool;
                            if (flag60) {
                                var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value29 = (n107 >= 0 && n107 < cellMap.wid && n108 >= 0 && n108 < cellMap.hei) && (!(cellMap.hasColl(n107, n108) && cellMap.collisions[n107 + n108 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n107 >= 0 && n107 < extraMap.wid && n108 >= 0 && n108 < extraMap.hei && (extraMap.collisions[n107 + n108 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n107, n108 + 1)) || ({ var probeY: Int = n108 - 1; n107 >= 0 && n107 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n107 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                var flag61: Bool;
                                if (!value29) {
                                    var levelMap36: LevelMap = (host._level == null ? null : host._level.map);
                                    var spot3: Int = cast(spot, Int);
                                    var wid15: Int = levelMap36.wid;
                                    var n114: Int = n107 + n108 * wid15;
                                    if (n114 >= levelMap36.fastSpots.length) {
                                        flag61 = false;
                                    } else {
                                        var fastSpot29: SpotFlags = levelMap36.fastSpots[n114];
                                        if (fastSpot29 != null && (spot3 > 31 ? fastSpot29.high : fastSpot29.low) & 1 << spot3 != 0) { flag61 = true; } else { flag61 = false; }
                                    }
                                } else {
                                    flag61 = true;
                                }
                                n46 = !flag61;
                            } else {
                                n46 = true;
                            }
                            if (n46) {
                                sightCheckCase = false;
                            } else {
                                var n115: Int = n108 - n106;
                                var n116: Int = n107 - n105;
                                var n117: Int = (n115 < 0 ? -n115 : n115);
                                var n118: Int = (n116 < 0 ? -n116 : n116);
                                var flag62: Bool = n117 > n118;
                                if(flag62){
                                    n109 = n106;
                                    n110 = n105;
                                    n111 = n108;
                                    n112 = n107;
                                }
                                if (n111 < n109) {
                                    var n119: Int = n109;
                                    n109 = n111;
                                    n111 = n119;
                                    var n120: Int = n110;
                                    n110 = n112;
                                    n112 = n120;
                                }
                                var n121: Int = n111 - n109;
                                var n122: Int = n112 - n110;
                                var n123: Int = (n122 < 0 ? -n122 : n122);
                                var n124: Int = Math.floor(n123);
                                var n125: Int = Math.floor(n121 / 2.0);
                                var n63: Int = n110;
                                var n126: Int = (n110 < n112 ? 1 : -1);
                                var flag63: Bool = true;
                                if (flag62) {
                                    var value30=n111+1;
                                    for (i in n109...value30) {
                                        var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value31 = (n63 >= 0 && n63 < cellMap.wid && i >= 0 && i < cellMap.hei) && (!(cellMap.hasColl(n63, i) && cellMap.collisions[n63 + i * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n63 >= 0 && n63 < extraMap.wid && i >= 0 && i < extraMap.hei && (extraMap.collisions[n63 + i * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n63, i + 1)) || ({ var probeY: Int = i - 1; n63 >= 0 && n63 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n63 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                        var flag64: Bool;
                                        if (!value31) {
                                            var levelMap37: LevelMap = (host._level == null ? null : host._level.map);
                                            var spot4: Int = cast(spot, Int);
                                            var wid17: Int = levelMap37.wid;
                                            var n127: Int = n63 + i * wid17;
                                            if (n127 >= levelMap37.fastSpots.length) {
                                                flag64 = false;
                                            } else {
                                                var fastSpot30: SpotFlags = levelMap37.fastSpots[n127];
                                                if (fastSpot30 != null && (spot4 > 31 ? fastSpot30.high : fastSpot30.low) & 1 << spot4 != 0) { flag64 = true; } else { flag64 = false; }
                                            }
                                        } else {
                                            flag64 = true;
                                        }
                                        if (!flag64) {
                                            flag63 = false;
                                            break;
                                        }
                                        var n128: Int = n125 - n124;
                                        n125 = n128;
                                        if (n128 < 0) {
                                            n63 += n126;
                                            n125 += n121;
                                        }
                                    }
                                } else {
                                    var n129: Int = n111 + 1;
                                    for (i2 in n109...n129) {
                                        var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value32 = (i2 >= 0 && i2 < cellMap.wid && n63 >= 0 && n63 < cellMap.hei) && (!(cellMap.hasColl(i2, n63) && cellMap.collisions[i2 + n63 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); i2 >= 0 && i2 < extraMap.wid && n63 >= 0 && n63 < extraMap.hei && (extraMap.collisions[i2 + n63 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(i2, n63 + 1)) || ({ var probeY: Int = n63 - 1; i2 >= 0 && i2 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[i2 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                        var flag65: Bool;
                                        if (!value32) {
                                            var levelMap38: LevelMap = (host._level == null ? null : host._level.map);
                                            var spot5: Int = cast(spot, Int);
                                            var wid20: Int = levelMap38.wid;
                                            var n130: Int = i2 + n63 * wid20;
                                            if (n130 >= levelMap38.fastSpots.length) {
                                                flag65 = false;
                                            } else {
                                                var fastSpot31: SpotFlags = levelMap38.fastSpots[n130];
                                                if (fastSpot31 != null && (spot5 > 31 ? fastSpot31.high : fastSpot31.low) & 1 << spot5 != 0) { flag65 = true; } else { flag65 = false; }
                                            }
                                        } else {
                                            flag65 = true;
                                        }
                                        if (!flag65) {
                                            flag63 = false;
                                            break;
                                        }
                                        var n131: Int = n125 - n124;
                                        n125 = n131;
                                        if (n131 < 0) {
                                            n63 += n126;
                                            n125 += n121;
                                        }
                                    }
                                }
                                sightCheckCase = flag63;
                            }
                        } else {
                            var n132: Int = n105;
                            var n133: Int = n106;
                            var n134: Int = n107;
                            var n135: Int = n108;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                            if(checkPlatforms){
                                isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                            } else {
                                isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                            }
                            if (!(isPositionEmptyWithoutOneWay(n105, n106) && isPositionEmptyWithoutOneWay(n107, n108))) {sightCheckCase=false;}else{
                                var n136: Int = n108 - n106;
                                var n137: Int = n107 - n105;
                                var n138: Int = (n136 < 0 ? -n136 : n136);
                                var n139: Int = (n137 < 0 ? -n137 : n137);
                                var flag66: Bool = n138 > n139;
                                if(flag66){
                                    n132 = n106;
                                    n133 = n105;
                                    n134 = n108;
                                    n135 = n107;
                                }
                                if (n134 < n132) {
                                    var n140: Int = n132;
                                    n132 = n134;
                                    n134 = n140;
                                    var n141: Int = n133;
                                    n133 = n135;
                                    n135 = n141;
                                }
                                var n142: Int = n134 - n132;
                                var n49: Int = n135 - n133;
                                var n143: Int = (n49 < 0 ? -n49 : n49);
                                var n144: Int = Math.floor(n143);
                                var n52: Int = Math.floor(n142 / 2.0);
                                var n145: Int = n133;
                                var n146: Int = (n133 < n135 ? 1 : -1);
                                var flag67: Bool = true;
                                if (flag66) {
                                    var n147: Int = n134 + 1;
                                    for (i3 in n132...n147) {
                                        if (!((isPositionEmptyWithoutOneWay(n145, i3)) : Bool)) {
                                            flag67 = false;
                                            break;
                                        }
                                        var n148: Int = n52 - n144;
                                        n52 = n148;
                                        if (n148 < 0) {
                                            n145 += n146;
                                            n52 += n142;
                                        }
                                    }
                                } else {
                                    var n149: Int = n134 + 1;
                                    for (i4 in n132...n149) {
                                        if (!((isPositionEmptyWithoutOneWay(i4, n145)) : Bool)) {
                                            flag67 = false;
                                            break;
                                        }
                                        var n150: Int = n52 - n144;
                                        n52 = n150;
                                        if (n150 < 0) {
                                            n145 += n146;
                                            n52 += n142;
                                        }
                                    }
                                }
                                sightCheckCase = flag67;
                            }
                        }
                    }
                } else {
                    sightCheckCase = true;
                }
            } else {
                sightCheckCase = false;
            }
            if (sightCheckCase) {
                var value33: Float;
                if (e == null) {
                    value33 = 99999.0;
                } else {
                    var value34: Float;
                    if (e == null) {
                        value34 = 99999.0;
                    } else {
                        var hh=0.020833333333333332;var x=(this.cx+this.xr)-(e.cx+e.xr);var y=(this.cy+this.yr-hh*this.hei)-(e.cy+e.yr-hh*e.hei);value34=x*x+y*y;
                    }
                    value33 = Math.sqrt(value34);
                }
                for(d in Std.int(value33)...(en.Hero.MAX_NEARBY_DIST+1)){
                    this.nearbyMobCounts[d]++;
                }
                e.cd._setF(-1837105152,0.7*e.cd.baseFps,false);
            }
        }
    }

    public override function beforeRender(): Void {
        super.beforeRender();
        if (this.affects[124].length > 0) {
            super.initIceClones();
            for (c in this.iceClones) {
                c.e.pivot.copyFrom(this.spr.pivot);
                c.e.set(null, this.spr.groupName, this.spr.frame);
                var cE2: HSprite;
                cE2 = c.e;
                var sprScaleX2: Float;
                sprScaleX2 = this.spr.scaleX;
                var sprScaleX: Float;
                sprScaleX = this.spr.scaleX;
                cE2.scaleX = (sprScaleX2 > 0.0 ? 1 : (sprScaleX2 < 0.0 ? -1 : 0)) * ((sprScaleX < 0.0 ? -sprScaleX : sprScaleX) + 0.07);
                var cE3: HSprite;
                cE3 = c.e;
                var sprScaleY: Float;
                sprScaleY = this.spr.scaleY;
                var sprScaleY2: Float;
                sprScaleY2 = this.spr.scaleY;
                cE3.scaleY = (sprScaleY > 0.0 ? 1 : (sprScaleY < 0.0 ? -1 : 0)) * ((sprScaleY2 < 0.0 ? -sprScaleY2 : sprScaleY2) + 0.07);
                var cE4: HSprite;
                cE4 = c.e;
                cE4.x = this.spr.x + c.offX;
                var cE5: HSprite;
                cE5 = c.e;
                cE5.y = this.spr.y + c.offY;
            }
        }
        if (this.awake) {
            this.heroHead.updateHeadFx(pr.Game.ME.ftime);
        }
    }

    public function isPlayingRunAnim(): Bool {
        for (id in this.runAnims) {
            var anim: AnimManager;
            anim = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == id) {
                    return true;
                }
            }
        }
        return false;
    }

    public function playStepSound(): Void {
        var deck: Array<hxd.res.Sound> = cast this.footStepStoneSounds;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var n: Int = this.cy + 1;
        var flag: Bool;
        if (cx2 >= 0 && cx2 < levelMap.wid && n >= 0 && n < levelMap.hei) {
            if (levelMap.collisions[cx2 + n * levelMap.wid] & 8 != 0) {
                if (levelMap.hasColl(cx2, n + 1)) {
                    var belowY: Int = n - 1;
                    flag = cx2 >= 0 && cx2 < levelMap.wid && belowY >= 0 && belowY < levelMap.hei && levelMap.collisions[cx2 + belowY * levelMap.wid] & 512 != 0;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var biomeId: String = this._level.map.biome.id;
            deck = switch (biomeId) {
                case "Cliff", "Greenhouse", "Sewer", "SewerOld": this.footStepPipeSounds;
                default: this.footStepWoodSounds;
            }
        } else {
            if (this.cd.fastCheck.exists(10485760)) {
                deck = cast this.footStepWaterSounds;
            }
        }
        var wetGround: Bool;
        if (!this.cd.fastCheck.exists(10485760)) {
            var level2: pr.Level = this._level;
            var map1: LevelMap = level2.map;
            var fastAoeAcces: tool.LevelAreaAffect = (this.cx >= 0 && this.cx < map1.wid && this.cy >= 0 && this.cy < map1.hei ? level2.fastAoeAccess[this.cx + this.cy * level2.map.wid] : null);
            var flag2: Bool;
            if (fastAoeAcces != null && fastAoeAcces.a == 137) {
                flag2 = true;
            } else {
                var level3: pr.Level;
                level3 = this._level;
                var map2: LevelMap = level3.map;
                var fastAoeAcces2: tool.LevelAreaAffect = (this.cx >= 0 && this.cx < map2.wid && this.cy >= 0 && this.cy < map2.hei ? level3.fastAoeAccess[this.cx + this.cy * level3.map.wid] : null);
                flag2 = fastAoeAcces2 != null && fastAoeAcces2.a == 94;
            }
            wetGround = flag2 || this._level.map.biome.id == "Cliff";
        } else {
            wetGround = false;
        }
        if (deck == this.footStepStoneSounds && wetGround) {
            deck = cast this.footStepWetStoneSounds;
        } else {
            if (deck == this.footStepPipeSounds && wetGround) {
                deck = cast this.footStepWetPipeSounds;
            } else {
                if (deck == this.footStepWoodSounds && wetGround) {
                    deck = cast this.footStepWetWoodSounds;
                }
            }
        }
        this._level.lAudio.playEvent(deck[Std.random(deck.length)], 0.33, null, null);
        if (this.footStepAdd.length > 0) {
            this._level.lAudio.playEvent(this.footStepAdd[Std.random(this.footStepAdd.length)], 0.33, null, null);
        }
    }

    public function get_fxRunSmoke(): ((Float, Float, Int, Int) -> Void) {
        if (this._level.lDisp.customFxRunSmoke != null) {
            return this._level.lDisp.customFxRunSmoke;
        }
        return this._level.fx.runSmoke;
    }

    public override function postUpdate(): Void {
        if (!this._level.game.hasCinematic()) {
            this.heroHead.cineHeadMode = null;
        }
        if (!this.awake) {
            return;
        }
        for (id in this.runAnims) {
            this.spr.get_anim().setStateAnimSpeed(id, 1.0+this.speedComboRun*
            (this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0))+
            (this.affects[116].length>0 ? super.getHighestAffectValue(116):0.0)+(this.affects[72].length>0?this.runSpeedOnTrap:0.0)+
            (this.affects[69].length>0?0.4:0.0)+(this.affects[71].length>0?0.2:0.0)+(this.affects[70].length>0?0.2:0.0)+this.activeSkillsManager.getRunSpeedMul());
        }
        super.postUpdate();
        var flag: Bool;
        if (this.cd.fastCheck.exists(270532608)) {
            if (!this.isPlayingRunAnim()) {
                var anim4: AnimManager = this.spr.get_anim();
                flag = !anim4.destroyed && anim4.stack.length > 0 && anim4.stack[0].group == "walk";
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var anim5: AnimManager = this.spr.get_anim();
            if (!anim5.destroyed && anim5.stack.length > 0) {
                anim5.stack[anim5.stack.length - 1].speed = 0.6;
            }
        }
        var anim6: AnimManager = this.spr.get_anim();
        if (!anim6.destroyed && anim6.stack.length > 0) {
            if (anim6.stack[0].group == "wallRun") {
                var spr: HSprite = this.spr;
                spr.x += this.dir * 3;
            }
        }
        var maxAlpha: Float = 1.0;
        maxAlpha*=this.sprAlpha;
        if (this.affects[48].length > 0) {
            maxAlpha*=0.5;
        }
        if (this.cd.fastCheck.exists(1514143744)) {
            if (!this.cd._hasSetF(1568669696, 2.0, false)) {
                this.spr.alpha = (this.spr.alpha == maxAlpha ? maxAlpha * 0.3 : maxAlpha);
            }
        } else {
            this.spr.alpha = maxAlpha;
        }
        var isInvisible: Bool = this.affects[48].length > 0;
        if (isInvisible && this.spr.blendMode != h2d.BlendMode.Add) {
            this.spr.blendMode = h2d.BlendMode.Add;
        } else {
            if (!isInvisible && this.spr.blendMode == h2d.BlendMode.Add) {
                this.spr.blendMode = h2d.BlendMode.None;
            }
        }
        if (isInvisible) {
            this.scarf.overrideBlendMode(h2d.BlendMode.Add);
        } else {
            this.scarf.restoreBlendMode();
        }
        var flag2: Bool;
        if (!this.controlsLocked()) {
            var anim2: AnimManager = this.spr.get_anim();
            flag2 = !(!anim2.destroyed && anim2.stack.length > 0);
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (this.affects[23].length <= 0) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        if (this.cd.fastCheck.exists(805306368) && !this.cd._hasSetF(1570766848, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var homonculusMainColor: Int = this.homonculusMainColor;
            var cr=homonculusMainColor>>16&255;var cg=homonculusMainColor>>8&255;var cb=homonculusMainColor&255;var value2=cr/255.;var value3=cg/255.;var value4=cb/255.;
            var value5: Float;
            if (value3 >= value2 && value4 >= value2) {
                value5 = value2;
            } else {
                if (value4 >= value3) {
                    value5 = value3;
                } else {
                    value5 = value4;
                }
            }
            var realWid:Float;        if (value2 >= value3 && value2 >= value4) {
                realWid = value2;
            } else {
                if (value3 >= value4) {
                    realWid = value3;
                } else {
                    realWid = value4;
                }
            }
            var value6: Float = realWid - value5;
            var value7: Float = 0.0;
            var value8=0.0; var value=0.0;
            if (value6 != 0.0) {
                value8 = value6 / realWid;
                var value9: Float = ((realWid - value2) / 6.0 + value6 / 2.0) / value6;
                var value10: Float = ((realWid - value3) / 6.0 + value6 / 2.0) / value6;
                var value11: Float = ((realWid - value4) / 6.0 + value6 / 2.0) / value6;
                if (value2 == realWid) {
                    value7 = value11 - value10;
                } else {
                    if (value3 == realWid) {
                        value7 = 0.3333333333333333 + value9 - value11;
                    } else {
                        if (value4 == realWid) {
                            value7 = 0.6666666666666666 + value10 - value9;
                        }
                    }
                }
                if (value7 < 0.0) {
                    value7 += 1.0;
                }
                if (value7 > 1.0) {
                    value7 -= 1.0;
                }
            }
            value=0.4;
            var red=0; var green=0; var blue=0;
            var fr=0.0; var fg=0.0; var fb=0.0;
            if(value8==0.0) {
                var n = Math.round(value*255.);
                blue=n; green=n; red=n;
            } else {
                var d=value7*6.;
                var n=Math.floor(d);
                var p=value*(1.0-value8);
                var q=value*(1.0-value8*(d-n));
                var t=value*(1.0-value8*(1.0-(d-n)));
                if(n==0||n==6){fr=value;fg=t;fb=p;}
                else if(n==1){fr=q;fg=value;fb=p;}
                else if(n==2){fr=p;fg=value;fb=t;}
                else if(n==3){fr=p;fg=q;fb=value;}
                else if(n==4){fr=t;fg=p;fb=value;}
                else {fr=value;fg=p;fb=q;}
                red=Math.round(fr*255.);
                green=Math.round(fg*255.);
                blue=Math.round(fb*255.);
            }
            fx2.homunculusHeadDrip(this, red << 16 | green << 8 | blue, this.cd._getRatio(805306368));
        }
        if (this.tailUpdate != null) {
            this.tailUpdate();
        }
        this.heroHead.postUpdate();
        if (this.affects[44].length > 0 && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.superPower(this, 6607075, 3);
        }
        this.updateLifeBar();
        this.mainSkillsManager.postUpdate();
        this.activeSkillsManager.postUpdate();
        this.weaponsManager.postUpdate();
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var rpGen2: Null<Int> = null;
        var rpLoot2: Null<Int> = null;
        var n2: Null<Int> = 3;
        var rpMeta2: Null<Int> = null;
        var rpVisual2: Null<Int> = null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag3: Bool;
        if (rpGen2 != null) {
            flag3 = infosFlagsProps.genFlags & 1 << cast(rpGen2, Int) != 0;
        } else {
            if (rpLoot2 != null) {
                flag3 = infosFlagsProps.lootFlags & 1 << cast(rpLoot2, Int) != 0;
            } else {
                if (n2 != null) {
                    flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                } else {
                    if (rpMeta2 != null) {
                        flag3 = infosFlagsProps.metaFlags & 1 << cast(rpMeta2, Int) != 0;
                    } else {
                        if (rpVisual2 != null) {
                            flag3 = infosFlagsProps.visualFlags & 1 << cast(rpVisual2, Int) != 0;
                        } else {
                            flag3 = true;
                        }
                    }
                }
            }
        }
        if ((flag3 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) && this.darknessDeferred == null) {
            this.darknessDeferred = new DarknessRemover(null);
            this._level.scroller.addChildAt(this.darknessDeferred, Const.DP_FOREGROUND);
            var darknessDeferred2: DarknessRemover = this.darknessDeferred;
            var headX: Float = this.get_headX();
            var headY: Float = this.get_headY();
            darknessDeferred2.x = headX;
            darknessDeferred2.y = headY;
            this.darknessHoles = new Array();
            {var smooth:Null<Bool> = null;         var darknessDeferred3: h2d.Object = this.darknessDeferred;
                var s: HSprite = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
                if (darknessDeferred3 != null) {
                    darknessDeferred3.addChild(s);
                }
                var sPivot: SpritePivot = s.pivot;
                sPivot.centerFactorX = 0.0;
                sPivot.centerFactorY = 0.0;
                sPivot.usingFactor = true;
                sPivot.isUndefined = false;
                if (smooth != null) {
                    s.smooth = smooth;
                }
                var sPivot2: SpritePivot = s.pivot;
                sPivot2.centerFactorX = 0.5;
                sPivot2.centerFactorY = 0.5;
                sPivot2.usingFactor = true;
                sPivot2.isUndefined = false;
                var rotation: Float = Math.random() * 6.28;
                s.rotation = rotation;
                this.darknessHoles.push({s:s, dr:(0.0005 + Math.random() * 0.0005) * (0 % 2 == 0 ? -1 : 1), scale:1.0});}
            {var smooth:Null<Bool> = null;         var darknessDeferred4: h2d.Object = this.darknessDeferred;
                var s: HSprite = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
                if (darknessDeferred4 != null) {
                    darknessDeferred4.addChild(s);
                }
                var s1Pivot: SpritePivot = s.pivot;
                s1Pivot.centerFactorX = 0.0;
                s1Pivot.centerFactorY = 0.0;
                s1Pivot.usingFactor = true;
                s1Pivot.isUndefined = false;
                if (smooth != null) {
                    s.smooth = smooth;
                }
                var s1Pivot2: SpritePivot = s.pivot;
                s1Pivot2.centerFactorX = 0.5;
                s1Pivot2.centerFactorY = 0.5;
                s1Pivot2.usingFactor = true;
                s1Pivot2.isUndefined = false;
                var rotation2: Float = Math.random() * 6.28;
                s.rotation = rotation2;
                this.darknessHoles.push({s:s, dr:(0.0005 + Math.random() * 0.0005) * 2.0 * (1 % 2 == 0 ? -1 : 1), scale:0.8});}
            {var smooth:Null<Bool> = null;         var darknessDeferred5: h2d.Object = this.darknessDeferred;
                var s: HSprite = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
                if (darknessDeferred5 != null) {
                    darknessDeferred5.addChild(s);
                }
                var s11Pivot: SpritePivot = s.pivot;
                s11Pivot.centerFactorX = 0.0;
                s11Pivot.centerFactorY = 0.0;
                s11Pivot.usingFactor = true;
                s11Pivot.isUndefined = false;
                if (smooth != null) {
                    s.smooth = smooth;
                }
                var s11Pivot2: SpritePivot = s.pivot;
                s11Pivot2.centerFactorX = 0.5;
                s11Pivot2.centerFactorY = 0.5;
                s11Pivot2.usingFactor = true;
                s11Pivot2.isUndefined = false;
                var rotation3: Float = Math.random() * 6.28;
                s.rotation = rotation3;
                this.darknessHoles.push({s:s, dr:(0.0005 + Math.random() * 0.0005) * 3.0 * (2 % 2 == 0 ? -1 : 1), scale:0.6});}
            {var smooth:Null<Bool> = null;         var darknessDeferred6: h2d.Object = this.darknessDeferred;
                var s = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
                if (darknessDeferred6 != null) {
                    darknessDeferred6.addChild(s);
                }
                var sPivot3: SpritePivot = s.pivot;
                sPivot3.centerFactorX = 0.0;
                sPivot3.centerFactorY = 0.0;
                sPivot3.usingFactor = true;
                sPivot3.isUndefined = false;
                if (smooth != null) {
                    s.smooth = smooth;
                }
                var sPivot4: SpritePivot = s.pivot;
                sPivot4.centerFactorX = 0.5;
                sPivot4.centerFactorY = 0.5;
                sPivot4.usingFactor = true;
                sPivot4.isUndefined = false;
                var rotation4: Float = Math.random() * 6.28;
                s.rotation = rotation4;
                this.darknessHoles.push({s:s, dr:(0.0005 + Math.random() * 0.0005) * 4.0 * (3 % 2 == 0 ? -1 : 1), scale:0.3999999999999999});}
        }
        var levelMap2: LevelMap;
        if (this._level == null) {
            levelMap2 = null;
        } else {
            levelMap2 = this._level.map;
        }
        var rpGen: Null<Int> = null;
        var rpLoot: Null<Int> = null;
        var n3: Null<Int> = 3;
        var rpMeta: Null<Int> = null;
        var rpVisual: Null<Int> = null;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap2.infos.flagsProps;
        var flag4: Bool;
        if (rpGen != null) {
            flag4 = infosFlagsProps2.genFlags & 1 << cast(rpGen, Int) != 0;
        } else {
            if (rpLoot != null) {
                flag4 = infosFlagsProps2.lootFlags & 1 << cast(rpLoot, Int) != 0;
            } else {
                if (n3 != null) {
                    flag4 = infosFlagsProps2.gameplayFlags & 1 << cast(n3, Int) != 0;
                } else {
                    if (rpMeta != null) {
                        flag4 = infosFlagsProps2.metaFlags & 1 << cast(rpMeta, Int) != 0;
                    } else {
                        if (rpVisual != null) {
                            flag4 = infosFlagsProps2.visualFlags & 1 << cast(rpVisual, Int) != 0;
                        } else {
                            flag4 = true;
                        }
                    }
                }
            }
        }
        if (!flag4 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || levelMap2.infos.group == 3 || levelMap2.infos.group == 1) && this.darknessDeferred != null) {
            var darknessDeferred7: DarknessRemover = this.darknessDeferred;
            if (darknessDeferred7 != null && darknessDeferred7.parent != null) {
                darknessDeferred7.parent.removeChild(darknessDeferred7);
            }
            this.darknessDeferred = null;
            this.darknessHoles = null;
        }
        if (this.darknessDeferred != null) {
            {        var darknessDeferred8: DarknessRemover = this.darknessDeferred;
                var x: Float = darknessDeferred8.x + (this.get_headX() - this.darknessDeferred.x) * 0.18;
                darknessDeferred8.x = x;}
            {        var darknessDeferred9: DarknessRemover = this.darknessDeferred;
                var y: Float = darknessDeferred9.y + (this.get_headY() - this.darknessDeferred.y) * 0.18;
                darknessDeferred9.y = y;}
            var value12: Float = this.darknessCounter / this.get_darknessCounterMax();
            var r: Float = 1.0 - (value12 < 0.0 ? 0.0 : (value12 > 1.0 ? 1.0 : value12));
            var i: Int = 0;
            for (e in this.darknessHoles) {
                {            var eS: HSprite = e.s;
                    var x2: Float = Math.cos(((pr.Game.ME).ftime) * 0.02 + i * 1.5) * 8.0;
                    eS.x = x2;}
                {            var eS2: HSprite = e.s;
                    var y2: Float = Math.sin(((pr.Game.ME).ftime) * 0.011 + i * 1.5) * 7.0;
                    eS2.y = y2;}
                {            var eS3: HSprite = e.s;
                    var rot=e.dr*super.get_tmod();
                    eS3.rotation+=rot;}
                if (r <= 0.0) {
                    e.s.set_visible(false);
                } else {
                    (e.s).set_visible(true);
                    (e.s).alpha = 0.1 + 0.5 * r;
                    var eS6: HSprite = e.s;
                    var eS7=e.s;
                    var iPoint: h2d.col.IPoint;
                    if (!eS7.destroyed && eS7.lib != null && eS7.groupName != null && eS7.frameData != null) {
                        var frameData: FrameData = eS7.frameData;
                        eS7.rawTile.setPosition(frameData.x, (frameData.y));
                        eS7.rawTile.setSize(frameData.wid, (frameData.hei));
                        var realX3: Float = (frameData.realX);
                        var realY3: Float = (frameData.realY);
                        var realWid:Float = (frameData.realWid);
                        var realHei: Float = (frameData.realHei);
                        iPoint = new h2d.col.IPoint();
                        var rpPivot = eS7.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            iPoint.x = -Std.int((eS7.pivot).coordX + realX3);
                            iPoint.y = -Std.int((eS7.pivot).coordY + realY3);
                        } else {
                            var rpPivot2 = eS7.pivot;
                            if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                iPoint.x = -Std.int(realWid * (eS7.pivot).centerFactorX + realX3);
                                iPoint.y = -Std.int(realHei * (eS7.pivot).centerFactorY + realY3);
                            }
                        }
                    } else {
                        var rawTile2: h2d.Tile = eS7.rawTile;
                        var rawTileWidth: Float = rawTile2.width;
                        var rawTile3: h2d.Tile = eS7.rawTile;
                        var rawTileHeight: Float = rawTile3.height;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot3 = eS7.pivot;
                        if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                            var realWid = (eS7.pivot).coordX;
                            iPoint.x = -Std.int(realWid);
                            iPoint.y = -Std.int((eS7.pivot).coordY);
                        } else {
                            var rpPivot4 = eS7.pivot;
                            if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                iPoint.x = -Std.int(rawTileWidth * (eS7.pivot).centerFactorX);
                                iPoint.y = -Std.int(rawTileHeight * (eS7.pivot).centerFactorY);
                            }
                        }
                    }
                    var rawTile4: h2d.Tile = eS7.rawTile;
                    rawTile4.dx = (iPoint.x);
                    var rawTile5: h2d.Tile = eS7.rawTile;
                    rawTile5.dy = (iPoint.y);
                    var value13: Float = 312.0 / eS7.rawTile.width * (0.15 + 0.85 * r);
                    var scaleX: Float = value13 * (e.scale);
                    eS6.scaleX = scaleX;
                    eS6.scaleY = scaleX;
                }
                i++;
            }
        }
        var anim7: AnimManager = this.spr.get_anim();
        var group: String;
        if (!anim7.destroyed && anim7.stack.length > 0) {
            group = anim7.stack[0].group;
        } else {
            group = null;
        }
        var stepFrames: Array<Int>;
        if (group == null) {
            stepFrames = null;
        } else {
            stepFrames = switch (group) {
                case "run": this.footStepFramesRun;
                case "runB": this.footStepFramesRunFast;
                case "runBInjured": this.footStepFramesRunFastInjured;
                case "runDance": this.footStepFramesRunDance;
                case "runInjured": this.footStepFramesRunInjured;
                case "walk": this.footStepFramesWalk;
                default: null;
            }
        }
        if (stepFrames != null) {
            var anim3: AnimManager = this.spr.get_anim();
            var frame= (anim3.destroyed || anim3.stack.length <= 0) && anim3.spr.frame == anim3.spr.totalFrames()-1 ? anim3.spr.totalFrames()-1:(!anim3.destroyed && anim3.stack.length>0?anim3.stack[0].animCursor:0);
            if (frame != this.lastFootStepFrame) {
                if (stepFrames.indexOf(frame, null) >= 0 || this.lastFootStepFrame == -1) {
                    this.playStepSound();
                    this.get_fxRunSmoke()((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir, 12629667);
                }
                this.lastFootStepFrame = frame;
            }
        } else {
            this.lastFootStepFrame = -1;
        }
        if (this.scarf != null) {
            this.scarf.postUpdate();
        }
        if (this.cd.fastCheck.exists(826277888)) {
            if (!this.cd.fastCheck.exists(1572864000)) {
                var fx3: Fx = this._level.fx;
                var value14: Float = (this.cx + this.xr) * 24.0;
                var value15: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var random: Float = Math.random();
                var value16: Null<Float> = 0.4 + Math.random() * 0.19999999999999996;
                var value17: Null<Float> = 1.0;
                if (value17 == null) {
                    value17 = 1.0;
                }
                if (value16 == null) {
                    value16 = 1.0;
                }
                var info: { var h: Float; var l: Float; var s: Float; };
                info = cast { h: random, s: value16, l: value17 };
                var red=0; var green=0; var blue=0;
                var fr=0.0; var fg=0.0; var fb=0.0;
                if(info.s==0.0) {
                    var n = Math.round(info.l*255.);
                    blue=n; green=n; red=n;
                } else {
                    var d=info.h*6.;
                    var n=Math.floor(d);
                    var p=info.l*(1.0-info.s);
                    var q=info.l*(1.0-info.s*(d-n));
                    var t=info.l*(1.0-info.s*(1.0-(d-n)));
                    if(n==0||n==6){fr=info.l;fg=t;fb=p;}
                    else if(n==1){fr=q;fg=info.l;fb=p;}
                    else if(n==2){fr=p;fg=info.l;fb=t;}
                    else if(n==3){fr=p;fg=q;fb=info.l;}
                    else if(n==4){fr=t;fg=p;fb=info.l;}
                    else {fr=info.l;fg=p;fb=q;}
                    red=Math.round(fr*255.);
                    green=Math.round(fg*255.);
                    blue=Math.round(fb*255.);
                }
                fx3.firework(value14,value15,red<<16|green<<8|blue,Std.random(100)<15?2+Std.random(2):1);
                var cdRef=this.cd;var cdRef2=this.cd;cdRef._setF(1572864000, (0.4 + Math.random() * 0.19999999999999996) * cdRef2.baseFps, false);
            }
            var value18: Float = this.dx + this.bdx;
            var flag5: Bool;
            if (!((value18 < 0.0 ? -value18 : value18) >= 0.1)) {
                var value19: Float = this.dy + this.bdy;
                flag5 = (value19 < 0.0 ? -value19 : value19) >= 0.1;
            } else {
                flag5 = true;
            }
            if (flag5 && !this.cd._hasSetF(1574961152, 0.06 * this.cd.baseFps, false)) {
                var value20: Null<Float> = cast 1;
                var value21: Null<Float> = cast 1;
                if (value21 == null) {
                    value21 = 1.0;
                }
                if (value20 == null) {
                    value20 = 1.0;
                }
                var info2: { var h: Float; var l: Float; var s: Float; };
                info2 = cast { h: (this._level.game.ftime * 0.01) % 1.0, s: value20, l: value21 };
                var red=0; var green=0; var blue=0;
                var fr=0.0; var fg=0.0; var fb=0.0;
                if(info2.s==0.0) {
                    var n = Math.round(info2.l*255.);
                    blue=n; green=n; red=n;
                } else {
                    var d=info2.h*6.;
                    var n=Math.floor(d);
                    var p=info2.l*(1.0-info2.s);
                    var q=info2.l*(1.0-info2.s*(d-n));
                    var t=info2.l*(1.0-info2.s*(1.0-(d-n)));
                    if(n==0||n==6){fr=info2.l;fg=t;fb=p;}
                    else if(n==1){fr=q;fg=info2.l;fb=p;}
                    else if(n==2){fr=p;fg=info2.l;fb=t;}
                    else if(n==3){fr=p;fg=q;fb=info2.l;}
                    else if(n==4){fr=t;fg=p;fb=info2.l;}
                    else {fr=info2.l;fg=p;fb=q;}
                    red=Math.round(fr*255.);
                    green=Math.round(fg*255.);
                    blue=Math.round(fb*255.);
                }
                tool.OnionSkin.fromEntity(this,null,red<<16|green<<8|blue,0.4);
            }
        }
        if (this.curseLabel != null) {
            this.curseLabel.offY = -20.0 * this._level.scroller.scaleY;
        }
        if (!this.assistMapRevealed && Main.ME.options.assistMode.revealMap) {
            HUD.ME.minimap.revealAll();
            this.assistMapRevealed = true;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.curseLabel != null) {
            if (!this.isOutOfGame && this.visible) {
                this.curseLabel.show();
            } else {
                this.curseLabel.hide();
            }
        }
    }

    public override function onEnterWater(): Void {
        super.onEnterWater();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/hero/step_water_splash.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        this.heroSignals.touchSignal.dispatch(e);
        if (Std.is(e, en.Mob) && super.isOpponent(e) && e._targetable) {
            var flag: Bool;
            if (this.inventory.hasEquipedAffix("MarioJump") && this.dy + this.bdy >= -0.1) {
                var flag2: Bool;
                if (this._level != null) {
                    var levelMap: LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    if (levelMap != null) {
                        var levelMap2: LevelMap;
                        if (this._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = this._level.map;
                        }
                        if (levelMap2.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag2 = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap3: LevelMap;
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            var cx: Int;
                            cx = this.cx;
                            var cy: Int;
                            cy = this.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            var flag3: Bool;
            if (flag) {
                var value: Float;
                value = (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0;
                flag3 = (value < 0.0 ? -value : value) <= this.radius * 0.75 + e.radius;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var value2: Float;
                value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (e.get_headY() + 5.0 >= value2) {
                    var eCd: tool.Cooldown;
                    eCd = e.cd;
                    var value3: Float;
                    value3 = 0.3 * e.cd.baseFps;
                    var flag5: Bool;
                    if (eCd.fastCheck.exists(-1751121920)) {
                        flag5 = true;
                    } else {
                        eCd._setF(-1751121920, value3, false);
                        flag5 = false;
                    }
                    flag4 = !flag5;
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                var inf: Rows.AffixRow;
                inf = Data.affix.byId.get("MarioJump");
                this.dx += (0.3 + Math.random() * 0.3) * this.dir;
                this.dy = -0.4;
                var brutalityTier: Int;
                brutalityTier = this.brutalityTier;
                var survivalTier: Int;
                survivalTier = this.survivalTier;
                var tacticTier: Int;
                tacticTier = this.tacticTier;
                var survivalTier3: Int;
                if (tacticTier < survivalTier) {
                    survivalTier3 = survivalTier;
                } else {
                    survivalTier3 = tacticTier;
                }
                var propsPower: Dynamic;
                propsPower = inf.props.power;
                var brutalityTier3: Int;
                if (survivalTier3 < brutalityTier) {
                    brutalityTier3 = brutalityTier;
                } else {
                    brutalityTier3 = survivalTier3;
                }
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromHero(this, propsPower, brutalityTier3);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var value4: Float;
                    value4 = cast(inf.props.duration, Float) * e.getDiminishingFactor(7, 1, 10, null);
                    e.setAffectS(8, value4);
                }
            }
        }
    }

    public function updateTutorials(): Void {
    }

    public function createTutoTip(): LightTip {
        if (this.tutoTip == null) {
            this.tutoTip = new LightTip(this, Direction.Up);
        }
        this.tutoTip.clear();
        this.tutoTip.show();
        var tutoTip: LightTip = this.tutoTip;
        tutoTip.f.set_isVertical(false);
        tutoTip.f.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        return this.tutoTip;
    }

    public function createTutoControlTip(c: Int, str: String): LightTip {
        this.createTutoTip();
        this.tutoTip.addControl(c);
        this.tutoTip.addText(str, null);
        return this.tutoTip;
    }

    public function cancelTuto(): Void {
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        var flag: Bool;
        if (user != null) {
            var user2: User;
            if (this._level == null) {
                user2 = null;
            } else {
                user2 = this._level.game.user;
            }
            if (user2.tutorial != null) {
                var user3: User;
                if (this._level == null) {
                    user3 = null;
                } else {
                    user3 = this._level.game.user;
                }
                var tutorial: tool.Tutorial;
                tutorial = user3.tutorial;
                var only: String = null;
                flag = !(only == null && tutorial.current != null || only != null && tutorial.current == only);
            } else {
                flag = true;
            }
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (this.tutoTip != null) {
            this.tutoTip.hide();
        }
        var user4: User;
        if (this._level == null) {
            user4 = null;
        } else {
            user4 = this._level.game.user;
        }
        user4.tutorial.cancel(null);
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        if (this.affects[3].length <= 0) {
            return false;
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei && levelMap.collisions[x + y * levelMap.wid] & 64 != 0) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei) {
                if (levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 64 != 0) {
                    return true;
                }
            }
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            var cx3: Int = this.cx;
            var n: Int = this.cy - 1;
            return !(levelMap3.hasColl(cx3, n));
        }
        return false;
    }

    public function onTeleportation(): Void {
        if (this._level == null) {
            return;
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
            if (e.life > 0 && !e.destroyed) {
                e.onHeroTeleport();
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
            if (e.life > 0 && !e.destroyed) {
                e.onHeroTeleport();
            }
        }
    }

    public function resetTpItems(): Void {
        this.weaponsManager.resetTpItems();
    }

    public function resetChargeDashItems(): Void {
        this.weaponsManager.resetChargeDashItems();
    }

    public function transformInventoryPerk(i: tool.InventItem, forperk: tool.InventItem): Void {
        this.inventory.remove(i);
        this.inventory.add(forperk);
        this.onEquipedItemsChange(true);
    }

    public override function fixedUpdate(): Void {
        var inf2: Rows.ItemRow2;
        var n2: Int;
        var n3: Int;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var inf: Rows.AffixRow;
        var inf1Props: Rows.ItemRowProps;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var fn: ((Int, Int) -> Bool);
        var infProps: Rows.AffixRowProps;
        var n31: Int;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var fn2: ((Int, Int) -> Bool);
        var atk: tool.atk.AttackData;
        var infProps2: Rows.AffixRowProps;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; };
        var props3: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; };
        var dps: Float;
        if (!this.awake || this.cd.fastCheck.exists(771751936)) {
            return;
        }
        if (this.lastHitTimer > 0.0) {
            this.lastHitTimer -= 2.0;
        }
        if (this._level.game.hasCinematic()) {
            this.weaponsManager.cancelWeaponsAnticipation();
        }
        this.updateBodyHeight();
        var scarfLock: Null<Float> = (cast this.getSkinInfo() : Data.Skin).item.props.lock;
        var scarfForcedDir:Float=scarfLock!=null?cast(scarfLock,Float):0.0;
        var value2: Float;
        if (scarfForcedDir == 0.0) {
            this.pushScarf(0.16 * (0.6 + 0.4 * Math.cos(pr.Game.ME.ftime * 0.015))*cast((this._level==null?null:this._level.map).infos.props.wind!=null?(this._level==null?null:this._level.map).infos.props.wind:cast 1,Float));
        } else {
            this.pushScarf(0.16 * (0.6 + 0.4 * Math.cos(pr.Game.ME.ftime * 0.015)) * this.dir * scarfForcedDir, true);
        }
        var value3: Float;
        if (!this.cd.fastCheck.exists(-1832910848) && this.curRally > this.life) {
            this.curRally-=this.maxLife*this.get_infos().props.rallyLossPct/30.0*(this.inventory.hasItem("P_Rally")?1.0/cast((cast Data.item.byId.get("P_Rally") : Rows.ItemRow2).props.count, Int):1.0);
            if (this.curRally <= this.life) {
                if (ui.Console.ME.flags.exists("rally")) {
                    ui.Console.ME.log("Rally ended", 16711680);
                }
                this.curRally = this.life;
            }
        }
        this.updateTutorials();
        var flag3: Bool;
        if (this.inventory.hasItem("P_NoMobAround")) {
            var propsRange: Float = cast((cast Data.item.byId.get("P_NoMobAround") : Rows.ItemRow2).props.range, Float);
            if (Std.int(propsRange) > en.Hero.MAX_NEARBY_DIST) {
                throw 'Cannot count nearby mobs at dist $propsRange (max=${en.Hero.MAX_NEARBY_DIST})';
            }
            flag3 = this.nearbyMobCounts[Std.int(propsRange)] == 0;
        } else {
            flag3 = false;
        }
        if (flag3) {
            inf2 = Data.item.byId.get("P_NoMobAround");
            this._level.game.hero.setAffectS(54, cast(inf2.props.duration, Float));
        }
        this.updateInfection();
        this.invisibilityTimer++;
        if (!this._level.game.hasCinematic() && this.inventory.hasEquipedAffix("Invisibility") && this.invisibilityTimer >= cast((cast Data.affix.byId.get("Invisibility") : Rows.AffixRow).props.duration, Float) * 30.0) {
            if (this.affects[48].length <= 0) {
                this._level.fx.invisiblityStart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12175323);
            }
            this.setAffectS(48, 1.5);
            this.setAffectS(123, 1.5, (cast Data.affix.byId.get("Invisibility") : Rows.AffixRow).props.prct, null);
        }
        var n32: Int;
        var n36: Int;
        var n4: Int;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        if (this.canWallGrab()) {
            var flag4: Bool;
            if (this.dir == -1) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var invert = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int> = controller2.getMovementSticks(null);
                var value7: Float;
                var neg=11;var pos=13;var dz=controller2.leftDeadZone;     if(controller2.isInputLocked())value7=0.0;     else if(controller2.parent.isHeld(neg))value7=-1.0*invert;     else if(controller2.parent.isHeld(pos))value7=1.0*invert;     else if(controller2.parent.gc==null)value7=0.0;     else{var total:Float=0.0;for(stick in movementSticks){var pad=controller2.parent.gc;total+={     var requested:Float;     if(dz==null)requested=-1.0;else{var x:Float=cast(dz,Float);requested=x<0.0?0.0:(x>1.0?1.0:x);}     if(pad.device!=null){     var index:Int=libs.heaps.GamePad.MAPPING[stick];     var value:Float=index> -1 && index<pad.device.values.length?pad.device.values[index]:0.0;     var dead:Float=requested<0.0?pad.deadZone:requested;     value> -dead && value<dead?0.0:value;     }else 0.0;};}value7=total*invert;}
                flag4 = value7 < 0.0;
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if(!(flag4 && this.xr<0.5)){
                var flag6: Bool;
                if (this.dir == 1) {
                    var controller5: tool.Controller.ControllerAccess = this.controller;
                    var invert = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int> = controller5.getMovementSticks(null);
                    var value8: Float;
                    var neg=11;var pos=13;var dz=controller5.leftDeadZone;     if(controller5.isInputLocked())value8=0.0;     else if(controller5.parent.isHeld(neg))value8=-1.0*invert;     else if(controller5.parent.isHeld(pos))value8=1.0*invert;     else if(controller5.parent.gc==null)value8=0.0;     else{var total:Float=0.0;for(stick in movementSticks2){var pad=controller5.parent.gc;total+={     var requested:Float;     if(dz==null)requested=-1.0;else{var x:Float=cast(dz,Float);requested=x<0.0?0.0:(x>1.0?1.0:x);}     if(pad.device!=null){     var index:Int=libs.heaps.GamePad.MAPPING[stick];     var value:Float=index> -1 && index<pad.device.values.length?pad.device.values[index]:0.0;     var dead:Float=requested<0.0?pad.deadZone:requested;     value> -dead && value<dead?0.0:value;     }else 0.0;};}value8=total*invert;}
                    flag6 = value8 > 0.0;
                } else {
                    flag6 = false;
                }
                flag5 = flag6 && this.xr > 0.5;
            }else flag5=true;
            if (flag5) {
                var flag7: Bool;
                if (this.dir == -1) {
                    var levelMap: LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var probeX = this.cx - 1;
                    var cy2: Int = this.cy;
                    flag7 = !(levelMap.hasColl(probeX, cy2));
                } else {
                    flag7 = false;
                }
                var flag8: Bool;
                if (flag7) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var spotK36: Int = 19;                var n37: Int = this.cx + this.cy * levelMap2.wid;
                    var flag9: Bool;
                    if (n37 >= levelMap2.fastSpots.length) {
                        flag9 = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap2.fastSpots[n37];
                        if (fastSpot != null && (spotK36 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK36 != 0) { flag9 = true; } else { flag9 = false; }
                    }
                    flag8 = !flag9;
                } else {
                    flag8 = false;
                }
                var flag10: Bool;
                if (flag8) {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    var spotK37: Int = 19;                var n38: Int = this.cx + (this.cy - 1) * levelMap3.wid;
                    if (n38 >= levelMap3.fastSpots.length) {
                        flag10 = false;
                    } else {
                        var fastSpot2: SpotFlags = levelMap3.fastSpots[n38];
                        if (fastSpot2 != null && (spotK37 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK37 != 0) { flag10 = true; } else { flag10 = false; }
                    }
                } else {
                    flag10 = false;
                }
                var flag11: Bool;
                if (flag10) {
                    var levelMap4: LevelMap;
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    var spotK38: Int = 21;                var n39: Int = this.cx + (this.cy - 1) * levelMap4.wid;
                    var flag: Bool;
                    if (n39 >= levelMap4.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot3: SpotFlags = levelMap4.fastSpots[n39];
                        if (fastSpot3 != null && (spotK38 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK38 != 0) { flag = true; } else { flag = false; }
                    }
                    flag11 = !flag;
                } else {
                    flag11 = false;
                }
                if (flag11) {
                    this.setPosCase(this.cx, this.cy - 1, 0.4, 0.8);
                }
                var flag12: Bool;
                if (this.dir == 1) {
                    var levelMap5: LevelMap;
                    if (this._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = this._level.map;
                    }
                    var probeX = this.cx + 1;
                    var cy3: Int = this.cy;
                    flag12 = !(levelMap5.hasColl(probeX, cy3));
                } else {
                    flag12 = false;
                }
                var flag13: Bool;
                if (flag12) {
                    var levelMap6: LevelMap;
                    if (this._level == null) {
                        levelMap6 = null;
                    } else {
                        levelMap6 = this._level.map;
                    }
                    var spotK39: Int = 20;                var n40: Int = this.cx + this.cy * levelMap6.wid;
                    var flag2: Bool;
                    if (n40 >= levelMap6.fastSpots.length) {
                        flag2 = false;
                    } else {
                        var fastSpot4: SpotFlags = levelMap6.fastSpots[n40];
                        if (fastSpot4 != null && (spotK39 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK39 != 0) { flag2 = true; } else { flag2 = false; }
                    }
                    flag13 = !flag2;
                } else {
                    flag13 = false;
                }
                var flag14: Bool;
                if (flag13) {
                    var levelMap7: LevelMap;
                    if (this._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = this._level.map;
                    }
                    var spotK40: Int = 20;                var n41: Int = this.cx + (this.cy - 1) * levelMap7.wid;
                    if (n41 >= levelMap7.fastSpots.length) {
                        flag14 = false;
                    } else {
                        var fastSpot5: SpotFlags = levelMap7.fastSpots[n41];
                        if (fastSpot5 != null && (spotK40 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK40 != 0) { flag14 = true; } else { flag14 = false; }
                    }
                } else {
                    flag14 = false;
                }
                var flag15: Bool;
                if (flag14) {
                    var levelMap8: LevelMap;
                    if (this._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = this._level.map;
                    }
                    var spotK41: Int = 21;                var n42: Int = this.cx + (this.cy - 1) * levelMap8.wid;
                    var flag16: Bool;
                    if (n42 >= levelMap8.fastSpots.length) {
                        flag16 = false;
                    } else {
                        var fastSpot6: SpotFlags = levelMap8.fastSpots[n42];
                        if (fastSpot6 != null && (spotK41 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK41 != 0) { flag16 = true; } else { flag16 = false; }
                    }
                    flag15 = !flag16;
                } else {
                    flag15 = false;
                }
                if (flag15) {
                    this.setPosCase(this.cx, this.cy - 1, 0.6, 0.8);
                }
                var levelMap9: LevelMap;
                if (this._level == null) {
                    levelMap9 = null;
                } else {
                    levelMap9 = this._level.map;
                }
                var spotK42: Int = 21;            var n43: Int = this.cx + this.cy * levelMap9.wid;
                var flag17: Bool;
                if (n43 >= levelMap9.fastSpots.length) {
                    flag17 = false;
                } else {
                    var fastSpot7: SpotFlags = levelMap9.fastSpots[n43];
                    if (fastSpot7 != null && (spotK42 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK42 != 0) { flag17 = true; } else { flag17 = false; }
                }
                var flag18: Bool;
                if (!flag17) {
                    var flag19: Bool;
                    if (this.dir == -1) {
                        var levelMap10: LevelMap;
                        if (this._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = this._level.map;
                        }
                        var spotK43: Int = 19;                    var n44: Int = this.cx + this.cy * levelMap10.wid;
                        if (n44 >= levelMap10.fastSpots.length) {
                            flag19 = false;
                        } else {
                            var fastSpot8: SpotFlags = levelMap10.fastSpots[n44];
                            if (fastSpot8 != null && (spotK43 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK43 != 0) { flag19 = true; } else { flag19 = false; }
                        }
                    } else {
                        flag19 = false;
                    }
                    if (!flag19) {
                        if (this.dir == 1) {
                            var levelMap11: LevelMap;
                            if (this._level == null) {
                                levelMap11 = null;
                            } else {
                                levelMap11 = this._level.map;
                            }
                            var spotK44: Int = 20;                        var n45: Int = this.cx + this.cy * levelMap11.wid;
                            if (n45 >= levelMap11.fastSpots.length) {
                                flag18 = false;
                            } else {
                                var fastSpot9: SpotFlags = levelMap11.fastSpots[n45];
                                var flag20: Bool;
                                if (fastSpot9 != null && (spotK44 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << spotK44 != 0) { flag20 = true; } else { flag20 = false; }
                                flag18 = flag20;
                            }
                        } else {
                            flag18 = false;
                        }
                    } else {
                        flag18 = true;
                    }
                } else {
                    flag18 = false;
                }
                if (flag18) {
                    this.startClimbing(false);
                    var cd3: tool.Cooldown = this.cd;
                    cd3._setF(-1830813696,3.0 * this.cd.baseFps,false);
                    var cd4: tool.Cooldown = this.cd;
                    var cd5: tool.Cooldown = this.cd;
                    var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(-1830813696);
                    cd4._setF(-1828716544,((get3==null?0.0:get3.frames)/this.cd.baseFps-0.9)*cd5.baseFps,false);
                    var controller6: tool.Controller.ControllerAccess = this.controller;
                    var n46: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks3=                controller6.getMovementSticks(true);
                    var verticalAxis:Float;var neg=12;var pos=10;var dz=controller6.leftDeadZone;     if(controller6.isInputLocked())verticalAxis=0.0;     else if(controller6.parent.isHeld(neg))verticalAxis=-1.0*n46;     else if(controller6.parent.isHeld(pos))verticalAxis=1.0*n46;     else verticalAxis=0.0;
                    var flag21: Bool;
                    if (!(verticalAxis < 0.0) && this.dy + this.bdy < 0.25 && super.distToCeilCase(true) > 4.0) {
                        var levelMap12: LevelMap;
                        if (this._level == null) {
                            levelMap12 = null;
                        } else {
                            levelMap12 = this._level.map;
                        }
                        var spotBit=19; var index=this.cx+(this.cy-1)*levelMap12.wid; var flag22:Bool;if(index>=levelMap12.fastSpots.length)flag22=false;else{var spot=levelMap12.fastSpots[index];if(spot!=null&&(spotBit>31?spot.high:spot.low)&1<<spotBit!=0)flag22=true;else flag22=false;}
                        if (!flag22) {
                            var levelMap13: LevelMap;
                            if (this._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = this._level.map;
                            }
                            var spotK45: Int = 20;                        var n47: Int = this.cx + (this.cy - 1) * levelMap13.wid;
                            if (n47 >= levelMap13.fastSpots.length) {
                                flag21 = false;
                            } else {
                                var fastSpot10: SpotFlags = levelMap13.fastSpots[n47];
                                var flag23: Bool;
                                if (fastSpot10 != null && (spotK45 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spotK45 != 0) { flag23 = true; } else { flag23 = false; }
                                flag21 = flag23;
                            }
                        } else {
                            flag21 = true;
                        }
                    } else {
                        flag21 = false;
                    }
                    if (flag21) {
                        var cd6: tool.Cooldown = this.cd;
                        cd6._setF(1258291200,0.4 * this.cd.baseFps,false);
                        this.bump(0.0, -0.2, null);
                        this._level.fx.wallGrabPush(this, null);
                        var audioRecv1 = this._level.lAudio;
                        var loader1: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv1.playEvent((cast loader1.loadCache("sfx/hero/climb1.wav", hxd.res.Sound) : hxd.res.Sound), 0.4, null, null);
                        var cd7: tool.Cooldown = this.cd;
                        cd7._setF(1260388352,0.2 * this.cd.baseFps,false);
                    } else {
                        if (this.dy + this.bdy > 0.4) {
                            this.bump(0.0, 0.1, null);
                        }
                    }
                }
            }
        }
        if (this.collisionMode == CollisionMode.WallGrab) {
            this.xr = 0.5 + this.dir * 0.1;
        }
        if (!this.controlsLocked() && this.collisionMode == CollisionMode.WallGrab && this.cd.fastCheck.exists(1258291200) && !this.cd.fastCheck.exists(-1826619392) && super.distToCeilCase(true) > 4.0) {
            this.bump(0.0, -0.09 - 0.05 * this.cd._getRatio(1258291200), null);
            this._level.fx.wallGrabPush(this, tool.Cooldown.inlineL243(0.4, 0.6, this.cd, 1258291200));
            var cd8: tool.Cooldown = this.cd;
            cd8._setF(-1826619392,0.2 * this.cd.baseFps,false);
            var climbPhase2: Bool = this.climbPhase;
            this.climbPhase = !climbPhase2;
            if (this.collisionMode != CollisionMode.WallGrab) {
                var play2: AnimManager = this.spr.get_anim().play("climb" + (this.climbPhase ? "A" : "B"), null, null);
                var speed: Float = 1.25 * (this.cd.fastCheck.exists(-1843396608) ? 1.5 : 1.0)*(1.0+this.get_infos().props.speedComboClimb*(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0))+0.33*((this.affects[116].length>0?super.getHighestAffectValue(116):0.0)+(this.affects[72].length>0?this.runSpeedOnTrap:0.0)+(this.affects[69].length>0?0.4:0.0)+(this.affects[71].length>0?0.2:0.0)+(this.affects[70].length>0?0.2:0.0)+this.activeSkillsManager.getClimbSpeedMul()));
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = speed;
                }
            }
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/hero/climb2.wav", hxd.res.Sound) : hxd.res.Sound), 0.4, null, null);
        }
        if (this.collisionMode == CollisionMode.WallGrab && !this.cd.fastCheck.exists(1258291200) && this.bdy < 0.0) {
            this.bdy *= 0.7;
        }
        var flag24: Bool;
        if (this.collisionMode == CollisionMode.WallGrab && this.dir == -1) {
            var levelMap14: LevelMap;
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var spotK46: Int = 14;        var n48: Int = this.cx + this.cy * levelMap14.wid;
            if (n48 >= levelMap14.fastSpots.length) {
                flag24 = false;
            } else {
                var fastSpot11: SpotFlags = levelMap14.fastSpots[n48];
                if (fastSpot11 != null && (spotK46 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << spotK46 != 0) { flag24 = true; } else { flag24 = false; }
            }
        } else {
            flag24 = false;
        }
        var flag25: Bool;
        if (flag24) {
            var levelMap15: LevelMap;
            if (this._level == null) {
                levelMap15 = null;
            } else {
                levelMap15 = this._level.map;
            }
            var spotK47: Int = 21;        var n49: Int = this.cx + this.cy * levelMap15.wid;
            var flag26: Bool;
            if (n49 >= levelMap15.fastSpots.length) {
                flag26 = false;
            } else {
                var fastSpot12: SpotFlags = levelMap15.fastSpots[n49];
                if (fastSpot12 != null && (spotK47 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << spotK47 != 0) { flag26 = true; } else { flag26 = false; }
            }
            flag25 = !flag26;
        } else {
            flag25 = false;
        }
        if (flag25) {
            this.stopClimbing();
            this.cliffGrab();
        }
        var flag27: Bool;
        if (this.collisionMode == CollisionMode.WallGrab && this.dir == 1) {
            var levelMap16: LevelMap;
            if (this._level == null) {
                levelMap16 = null;
            } else {
                levelMap16 = this._level.map;
            }
            var spotK48: Int = 15;        var n50: Int = this.cx + this.cy * levelMap16.wid;
            if (n50 >= levelMap16.fastSpots.length) {
                flag27 = false;
            } else {
                var fastSpot13: SpotFlags = levelMap16.fastSpots[n50];
                if (fastSpot13 != null && (spotK48 > 31 ? fastSpot13.high : fastSpot13.low) & 1 << spotK48 != 0) { flag27 = true; } else { flag27 = false; }
            }
        } else {
            flag27 = false;
        }
        var flag28: Bool;
        if (flag27) {
            var levelMap17: LevelMap;
            if (this._level == null) {
                levelMap17 = null;
            } else {
                levelMap17 = this._level.map;
            }
            var spotK49: Int = 21;        var n51: Int = this.cx + this.cy * levelMap17.wid;
            var flag29: Bool;
            if (n51 >= levelMap17.fastSpots.length) {
                flag29 = false;
            } else {
                var fastSpot14: SpotFlags = levelMap17.fastSpots[n51];
                if (fastSpot14 != null && (spotK49 > 31 ? fastSpot14.high : fastSpot14.low) & 1 << spotK49 != 0) { flag29 = true; } else { flag29 = false; }
            }
            flag28 = !flag29;
        } else {
            flag28 = false;
        }
        if (flag28) {
            this.stopClimbing();
            this.cliffGrab();
        }
        var flag30: Bool;
        if (this.collisionMode == CollisionMode.WallGrab) {
            var levelMap18: LevelMap;
            if (this._level == null) {
                levelMap18 = null;
            } else {
                levelMap18 = this._level.map;
            }
            var probeCX = this.cx;
            var n52: Int = this.cy - 2;
            if (probeCX >= 0 && probeCX < levelMap18.wid && n52 >= 0 && n52 < levelMap18.hei) {
                if (levelMap18.collisions[probeCX + n52 * levelMap18.wid] & 8 != 0) {
                    if (levelMap18.hasColl(probeCX, n52 + 1)) {
                        var probeCY=n52-1;                    flag30=probeCX >= 0 && probeCX < levelMap18.wid && probeCY >= 0 && probeCY < levelMap18.hei && levelMap18.collisions[probeCX + probeCY * levelMap18.wid] & 512 != 0;
                    } else {
                        flag30 = true;
                    }
                } else {
                    flag30 = false;
                }
            } else {
                flag30 = false;
            }
        } else {
            flag30 = false;
        }
        if (flag30) {
            this.stopClimbing();
            this.exitLadderTop(this.cy - 3);
        }
        var flag31: Bool;
        if (this.collisionMode == CollisionMode.WallGrab) {
            var levelMap19: LevelMap;
            if (this._level == null) {
                levelMap19 = null;
            } else {
                levelMap19 = this._level.map;
            }
            var spotK50: Int = 19;        var n53: Int = this.cx + this.cy * levelMap19.wid;
            var flag32: Bool;
            if (n53 >= levelMap19.fastSpots.length) {
                flag32 = false;
            } else {
                var fastSpot15: SpotFlags = levelMap19.fastSpots[n53];
                if (fastSpot15 != null && (spotK50 > 31 ? fastSpot15.high : fastSpot15.low) & 1 << spotK50 != 0) { flag32 = true; } else { flag32 = false; }
            }
            flag31 = !flag32;
        } else {
            flag31 = false;
        }
        var flag33: Bool;
        if (flag31) {
            var levelMap20: LevelMap;
            if (this._level == null) {
                levelMap20 = null;
            } else {
                levelMap20 = this._level.map;
            }
            var spotK51: Int = 20;        var n54: Int = this.cx + this.cy * levelMap20.wid;
            var flag34: Bool;
            if (n54 >= levelMap20.fastSpots.length) {
                flag34 = false;
            } else {
                var fastSpot16: SpotFlags = levelMap20.fastSpots[n54];
                if (fastSpot16 != null && (spotK51 > 31 ? fastSpot16.high : fastSpot16.low) & 1 << spotK51 != 0) { flag34 = true; } else { flag34 = false; }
            }
            flag33 = !flag34;
        } else {
            flag33 = false;
        }
        if (flag33) {
            var cd9: tool.Cooldown = this.cd;
            var newKey1158 = 1256194048 | (this.dir & 2097151);
            cd9._setF(newKey1158,0.4 * this.cd.baseFps,false);
            this.stopClimbing();
        }
        if (this.collisionMode == CollisionMode.WallGrab && this.cd.fastCheck.exists(264241152)) {
            this.stopClimbing();
            this.lockControlsS(1.0);
        }
        if (this.collisionMode == CollisionMode.WallGrab) {
            if (!this.cd.fastCheck.exists(-1830813696)) {
                this.stopClimbing();
                var cd10: tool.Cooldown = this.cd;
                var newKey1189 = 1256194048 | (this.dir & 2097151);
                cd10._setF(newKey1189,0.65 * this.cd.baseFps,false);
            } else {
                if (!this.cd.fastCheck.exists(-1828716544)) {
                    this.dy += 0.07 + Math.random() * 0.039999999999999994;
                    var cd11: tool.Cooldown = this.cd;
                    var cooldown=this.cd;cd11._setF(-1828716544,(0.1 + Math.random() * 0.04999999999999999) * cooldown.baseFps,false);
                }
            }
        }
        var flag35: Bool;
        if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag35=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag35=false;       }else flag35=true;     }else flag35=false;
        if (flag35) {
            var cd12: tool.Cooldown = this.cd;
            cd12._setF(1090519040,1.1 * this.cd.baseFps,false);
        }
        if (this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) {
            var cd13: tool.Cooldown = this.cd;
            cd13._setF(1090519040,0.8 * this.cd.baseFps,false);
        }
        super.fixedUpdate();
        var value9: Float;
        var value10: Float;
        if(this.frameWalkSpd>0.0 && this.affects[11].length<=0 && this.affects[3].length<=0 && !this.cd.fastCheck.exists(1233125376)){
            this.accelFactor+=(1.0-this.accelFactor)*0.15;
            this.walkCycle++;
            if (this.weaponsManager.isPlayingAttackAnim()) {
                this.spr.get_anim().stopWithStateAnims();
            }
            this.dx+=this.runSpd*this.accelFactor*this.dir*this.frameWalkSpd*(1.0+this.speedComboRun*(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0))+(this.affects[116].length>0?super.getHighestAffectValue(116):0.0)+(this.affects[72].length>0?this.runSpeedOnTrap:0.0)+(this.affects[69].length>0?0.4:0.0)+(this.affects[71].length>0?0.2:0.0)+(this.affects[70].length>0?0.2:0.0)+this.activeSkillsManager.getRunSpeedMul())*(this.affects[0].length>0?0:1)*(this.cd.fastCheck.exists(222298112)?0.75+0.25*Math.sin(this.walkCycle*0.55):1.0)*(this.cd.fastCheck.exists(270532608)?0.6:(this.cd.fastCheck.exists(10485760)?0.8:1.0));
            if (this.cd.fastCheck.exists(10485760)) {
                var levelMap21: LevelMap;
                if (this._level == null) {
                    levelMap21 = null;
                } else {
                    levelMap21 = this._level.map;
                }
                if (levelMap21.infos.id == "SwampHeart") {
                    this._level.fx.waterWaveSurface((cast this._level.lDisp : SwampHeart).sbWaterFx, (this.cx + this.xr) * 24.0, this.lastWaterY, 0.0, null);
                }
            }
        } else {
            this.walkCycle = 0.0;
        }
        if ((this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) && this.climbPushDir != 0) {
            var cd14: tool.Cooldown = this.cd;
            cd14._setF(-1841299456,0.25 * this.cd.baseFps,false);
            this.playClimbSfx();
            var climbPhase3: Bool = this.climbPhase;
            this.climbPhase = !climbPhase3;
            {        var play3: AnimManager = this.spr.get_anim().play("climb" + (this.climbPhase ? "A" : "B"), null, null);
                var speed2: Float = 1.25 * (this.cd.fastCheck.exists(-1843396608) ? 1.5 : 1.0)*(1.0+this.get_infos().props.speedComboClimb*(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0))+0.33*((this.affects[116].length>0?super.getHighestAffectValue(116):0.0)+(this.affects[72].length>0?this.runSpeedOnTrap:0.0)+(this.affects[69].length>0?0.4:0.0)+(this.affects[71].length>0?0.2:0.0)+(this.affects[70].length>0?0.2:0.0)+this.activeSkillsManager.getClimbSpeedMul()));
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = speed2;
                }}
            {        var anim: AnimManager = this.spr.get_anim();
                var speed3: Float = 1.25 * (this.cd.fastCheck.exists(-1843396608) ? 1.5 : 1.0)*(1.0+this.get_infos().props.speedComboClimb*(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0))+0.33*((this.affects[116].length>0?super.getHighestAffectValue(116):0.0)+(this.affects[72].length>0?this.runSpeedOnTrap:0.0)+(this.affects[69].length>0?0.4:0.0)+(this.affects[71].length>0?0.2:0.0)+(this.affects[70].length>0?0.2:0.0)+this.activeSkillsManager.getClimbSpeedMul()));
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = speed3;
                }}
            this.dy=this.climbPushDir*0.55*(this.cd.fastCheck.exists(-1843396608)?1.5:1.0)*(1.0+this.get_infos().props.speedComboClimb*(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0))+0.33*((this.affects[116].length>0?super.getHighestAffectValue(116):0.0)+(this.affects[72].length>0?this.runSpeedOnTrap:0.0)+(this.affects[69].length>0?0.4:0.0)+(this.affects[71].length>0?0.2:0.0)+(this.affects[70].length>0?0.2:0.0)+this.activeSkillsManager.getClimbSpeedMul()));
            this.climbPushDir = 0;
        }
        if (this.collisionMode == CollisionMode.Ladder || this.cd.fastCheck.exists(-1839202304)) {
            this.xr+=(0.5-this.dir*0.2-this.xr)*0.5;
        }
        var flag36: Bool;
        if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag36=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag36=false;       }else flag36=true;     }else flag36=false;
        var flag37: Bool;
        if (flag36 && !this.controlsLocked() && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.dx != 0.0 && !super.isUnconscious() && this.affects[13].length<=0){
            var levelMap22: LevelMap;
            if (this._level == null) {
                levelMap22 = null;
            } else {
                levelMap22 = this._level.map;
            }
            var localX = (this.dir == 1 ? 10 : 9);
            var n55: Int = this.cx + this.cy * levelMap22.wid;
            if (n55 >= levelMap22.fastSpots.length) {
                flag37 = false;
            } else {
                var fastSpot17: SpotFlags = levelMap22.fastSpots[n55];
                if (fastSpot17 != null && (localX > 31 ? fastSpot17.high : fastSpot17.low) & 1 << localX != 0) { flag37 = true; } else { flag37 = false; }
            }
        } else {
            flag37 = false;
        }
        var flag38: Bool;
        if (flag37) {
            var levelMap23: LevelMap;
            if (this._level == null) {
                levelMap23 = null;
            } else {
                levelMap23 = this._level.map;
            }
            var spotK52: Int = 17;        var n56: Int = this.cx + this.dir + (this.cy - 1) * levelMap23.wid;
            var flag39: Bool;
            if (n56 >= levelMap23.fastSpots.length) {
                flag39 = false;
            } else {
                var fastSpot18: SpotFlags = levelMap23.fastSpots[n56];
                if (fastSpot18 != null && (spotK52 > 31 ? fastSpot18.high : fastSpot18.low) & 1 << spotK52 != 0) { flag39 = true; } else { flag39 = false; }
            }
            flag38 = !flag39;
        } else {
            flag38 = false;
        }
        if (flag38) {
            this.yr = 0.35;
            if (this.bdx == 0.0) {
                this.dx += this.dir * 0.7;
            }
            this.dy -= 0.33;
            this._level.fx.grabJump((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
            this.spr.get_anim().stopWithStateAnims();
            var play4: AnimManager = this.spr.get_anim().play("rise", null, null);
            if (!play4.destroyed && play4.stack.length > 0) {
                play4.stack[play4.stack.length - 1].speed = 1.5;
            }
            var cd15: tool.Cooldown = this.cd;
            cd15._setF(1562378240,0.35 * this.cd.baseFps,false);
            super.disableRepellingForS(0.5, null);
        }
        var flag40: Bool;
        if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag40=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag40=false;       }else flag40=true;     }else flag40=false;
        if (!flag40 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            if (this.affects[61].length <= 0) {
                if (this.affects[13].length <= 0) {
                    if (this.affects[11].length <= 0) {
                        var hasColl: Bool;
                        if (this.dir < 0) {
                            if (!(this.xr < 0.6)) {
                                if (super.get_pf() != null) {
                                    var pf: Platform = super.get_pf();
                                    var lMap2: LevelMap = pf.lMap;
                                    var localX = pf.left - 1;
                                    var walkY2: Int = pf.walkY;
                                    hasColl = lMap2.hasColl(localX, walkY2);
                                } else {
                                    hasColl = false;
                                }
                            } else {
                                hasColl = true;
                            }
                        } else {
                            hasColl = false;
                        }
                        var flag41: Bool;
                        if (hasColl) {
                            var levelMap24: LevelMap;
                            if (this._level == null) {
                                levelMap24 = null;
                            } else {
                                levelMap24 = this._level.map;
                            }
                            var spotK53: Int = 14;                        var n57: Int = this.cx + this.cy * levelMap24.wid;
                            if (n57 >= levelMap24.fastSpots.length) {
                                flag41 = false;
                            } else {
                                var fastSpot19: SpotFlags = levelMap24.fastSpots[n57];
                                if (fastSpot19 != null && (spotK53 > 31 ? fastSpot19.high : fastSpot19.low) & 1 << spotK53 != 0) { flag41 = true; } else { flag41 = false; }
                            }
                        } else {
                            flag41 = false;
                        }
                        if (flag41) {
                            var levelMap25: LevelMap;
                            if (this._level == null) {
                                levelMap25 = null;
                            } else {
                                levelMap25 = this._level.map;
                            }
                            var spotK54: Int = 9;                        var n58: Int = this.cx + (this.cy + 1) * levelMap25.wid;
                            var flag42: Bool;
                            if (n58 >= levelMap25.fastSpots.length) {
                                flag42 = false;
                            } else {
                                var fastSpot20: SpotFlags = levelMap25.fastSpots[n58];
                                if (fastSpot20 != null && (spotK54 > 31 ? fastSpot20.high : fastSpot20.low) & 1 << spotK54 != 0) { flag42 = true; } else { flag42 = false; }
                            }
                            var flag43: Bool;
                            if (!flag42) {
                                var levelMap26: LevelMap;
                                if (this._level == null) {
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = this._level.map;
                                }
                                var spotK55: Int = 10;                            var n59: Int = this.cx + (this.cy + 1) * levelMap26.wid;
                                var flag44: Bool;
                                if (n59 >= levelMap26.fastSpots.length) {
                                    flag44 = false;
                                } else {
                                    var fastSpot21: SpotFlags = levelMap26.fastSpots[n59];
                                    if (fastSpot21 != null && (spotK55 > 31 ? fastSpot21.high : fastSpot21.low) & 1 << spotK55 != 0) { flag44 = true; } else { flag44 = false; }
                                }
                                flag43 = !flag44;
                            } else {
                                flag43 = false;
                            }
                            if (flag43) {
                                this.cliffGrab();
                            }
                        }
                        var hasColl2: Bool;
                        if (this.dir > 0) {
                            if (!(this.xr > 0.4)) {
                                if (super.get_pf() != null) {
                                    var pf2: Platform = super.get_pf();
                                    var lMap3: LevelMap = pf2.lMap;
                                    var localX = pf2.left + pf2.wid - 1 + 1;
                                    var walkY3: Int = pf2.walkY;
                                    hasColl2 = lMap3.hasColl(localX, walkY3);
                                } else {
                                    hasColl2 = false;
                                }
                            } else {
                                hasColl2 = true;
                            }
                        } else {
                            hasColl2 = false;
                        }
                        var flag45: Bool;
                        if (hasColl2) {
                            var levelMap27: LevelMap;
                            if (this._level == null) {
                                levelMap27 = null;
                            } else {
                                levelMap27 = this._level.map;
                            }
                            var spotK56: Int = 15;                        var n60: Int = this.cx + this.cy * levelMap27.wid;
                            if (n60 >= levelMap27.fastSpots.length) {
                                flag45 = false;
                            } else {
                                var fastSpot22: SpotFlags = levelMap27.fastSpots[n60];
                                if (fastSpot22 != null && (spotK56 > 31 ? fastSpot22.high : fastSpot22.low) & 1 << spotK56 != 0) { flag45 = true; } else { flag45 = false; }
                            }
                        } else {
                            flag45 = false;
                        }
                        if (flag45) {
                            var levelMap28: LevelMap;
                            if (this._level == null) {
                                levelMap28 = null;
                            } else {
                                levelMap28 = this._level.map;
                            }
                            var spotK57: Int = 9;                        var n61: Int = this.cx + (this.cy + 1) * levelMap28.wid;
                            var spotB:Bool;                        if (n61 >= levelMap28.fastSpots.length) {
                                spotB = false;
                            } else {
                                var fastSpot23: SpotFlags = levelMap28.fastSpots[n61];
                                if (fastSpot23 != null && (spotK57 > 31 ? fastSpot23.high : fastSpot23.low) & 1 << spotK57 != 0) { spotB = true; } else { spotB = false; }
                            }
                            var flag46: Bool;
                            if (!spotB) {
                                var levelMap29: LevelMap;
                                if (this._level == null) {
                                    levelMap29 = null;
                                } else {
                                    levelMap29 = this._level.map;
                                }
                                var spotK58: Int = 10;                            var n62: Int = this.cx + (this.cy + 1) * levelMap29.wid;
                                var flag47: Bool;
                                if (n62 >= levelMap29.fastSpots.length) {
                                    flag47 = false;
                                } else {
                                    var fastSpot24: SpotFlags = levelMap29.fastSpots[n62];
                                    if (fastSpot24 != null && (spotK58 > 31 ? fastSpot24.high : fastSpot24.low) & 1 << spotK58 != 0) { flag47 = true; } else { flag47 = false; }
                                }
                                flag46 = !flag47;
                            } else {
                                flag46 = false;
                            }
                            if (flag46) {
                                this.cliffGrab();
                            }
                        }
                    }
                    var flag48: Bool;
                    if (this.canJumpThroughUp()) {
                        var levelMap30: LevelMap;
                        if (this._level == null) {
                            levelMap30 = null;
                        } else {
                            levelMap30 = this._level.map;
                        }
                        var localX = this.cx;
                        var n63: Int = this.cy + 1;
                        flag48 = !(levelMap30.hasColl(localX, n63));
                    } else {
                        flag48 = false;
                    }
                    if (flag48) {
                        var current=1;var reachLimit=3;while(current<reachLimit){var d=current++;
                            var levelMap31: LevelMap;
                            if (this._level == null) {
                                levelMap31 = null;
                            } else {
                                levelMap31 = this._level.map;
                            }
                            var cx3=this.cx;var value13=this.cy-d;
                            var flag49:Bool=if(levelMap31.hasColl(cx3,value13)){
                                var levelMap32: LevelMap;
                                if (this._level == null) {
                                    levelMap32 = null;
                                } else {
                                    levelMap32 = this._level.map;
                                }
                                var cx4: Int = this.cx;
                                var py=this.cy-d;if(cx4>=0 && cx4<levelMap32.wid && py>=0 && py<levelMap32.hei){if(levelMap32.collisions[cx4+py*levelMap32.wid]&8!=0){
                                        if(levelMap32.hasColl(cx4,py+1)){
                                            var probeCY=py-1;                                        cx4 >= 0 && cx4 < levelMap32.wid && probeCY >= 0 && probeCY < levelMap32.hei && levelMap32.collisions[cx4 + probeCY * levelMap32.wid] & 512 != 0;
                                        } else {
                                            true;
                                        }
                                    } else {
                                        false;
                                    }
                                } else {
                                    false;
                                }
                            } else {
                                false;
                            };
                            var flag50: Bool;
                            if (flag49 && this.ignoreGround == null && !this.cd.fastCheck.exists(1235222528)) {
                                var levelMap33: LevelMap;
                                if (this._level == null) {
                                    levelMap33 = null;
                                } else {
                                    levelMap33 = this._level.map;
                                }
                                var cx5: Int = this.cx;
                                var iy=this.cy-d-1;flag50=!(cx5>=0 && cx5<levelMap33.wid && iy>=0 && iy<levelMap33.hei && levelMap33.collisions[cx5+iy*levelMap33.wid]&512!=0);
                            } else {
                                flag50 = false;
                            }
                            if (flag50) {
                                var levelMap34: LevelMap;
                                if (this._level == null) {
                                    levelMap34 = null;
                                } else {
                                    levelMap34 = this._level.map;
                                }
                                var cx6: Int = this.cx;
                                var jy=this.cy-d-1;
                                if(!levelMap34.hasColl(cx6,jy)){
                                    this._level.fx.landSmoke((this.cx+this.xr)*24.0,(this.cy-d)*24,null);
                                    this.dy = this.bdy = 0.0;
                                    this.dy = 0.0;
                                    if (d == 1) {
                                        if(this.affects[4].length>0){
                                            this.bump(this.dir*0.05,0.0, null);
                                            this.setPosCase(this.cx,this.cy-2,this.xr, cast 1);
                                        } else {
                                            this.bump(this.dir*0.05,-0.4, null);
                                            this.setPosCase(this.cx,this.cy-1,this.xr, 0.5);
                                        }
                                        this.lockControlsS(0.12);
                                    } else {
                                        if(this.affects[4].length>0){
                                            this.bump(this.dir*0.05,0.0, null);
                                            this.setPosCase(this.cx,this.cy-3,this.xr, cast 1);
                                        } else {
                                            this.bump(this.dir*0.05,-0.4, null);
                                            this.setPosCase(this.cx,this.cy-2,this.xr, 0.5);
                                        }
                                        this.lockControlsS(0.12);
                                    }
                                    this.cancelMainSkills(null);
                                    this.setAffectS(5, 0.08);
                                    if(!this.isChargingSkill()){
                                        this.spr.get_anim().play("rise", null, null);
                                    }
                                    var cd16: tool.Cooldown = this.cd;
                                    cd16._setF(1235222528,0.5 * this.cd.baseFps,false);
                                    this._level.lAudio.playEvent(this.edgeClimbSounds[Std.random(this.edgeClimbSounds.length)],0.25,null,null);
                                }
                            }
                        }
                    }
                }
            }
        }
        this.mainSkillsManager.fixedUpdate();
        this.weaponsManager.fixedUpdate();
        this.activeSkillsManager.fixedUpdate();
        if (this.isFallingTooFast()) {
            this.dx *= 0.5;
            this._level.fx.tailLine(this, 16777215, 0.3, 5.0, null);
        }
        var flag51: Bool;
        if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag51=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag51=false;       }else flag51=true;     }else flag51=false;
        if (flag51) {
            var flag52: Bool;
            if (this.affects[3].length > 0 && this.inventory.hasEquipedAffix("FireDodge")) {
                if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag52=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag52=false;       }else flag52=true;     }else flag52=false;
            } else {
                flag52 = false;
            }
            var value12: Float;
            var flag53: Bool;
            if (flag52) {
                var cd18: tool.Cooldown = this.cd;
                var value14: Float = 0.03 * this.cd.baseFps;
                var flag54: Bool;
                if (cd18.fastCheck.exists(-1820327936)) {
                    flag54 = true;
                } else {
                    cd18._setF(-1820327936,value14,false);
                    flag54 = false;
                }
                flag53 = !flag54;
            } else {
                flag53 = false;
            }
            var value11: Float;
            if (flag53) {
                inf = Data.affix.byId.get("FireDodge");
                var levelRef=this._level;var ax=this.cx;var ay=this.cy; var rate=0.8+Math.random()*0.19999999999999996;var brutality=this.brutalityTier;var survival=this.survivalTier;var tactic=this.tacticTier;var tier=(tactic < survival?survival:tactic);levelRef.addAreaAffectS(ax,ay,rate*cast(inf.props.aoeDuration,Float),88,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,tier<brutality?brutality:tier),null);
            }
            var flag55: Bool;
            if (this.dx + this.bdx != 0.0 && this.affects[3].length <= 0 && this.inventory.hasEquipedAffix("FireFeet")) {
                if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag55=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag55=false;       }else flag55=true;     }else flag55=false;
            } else {
                flag55 = false;
            }
            var fireFeet:Bool;        if (flag55) {
                var cd19: tool.Cooldown = this.cd;
                var value15: Float = 0.1 * this.cd.baseFps;
                var ticked:Bool;            if (cd19.fastCheck.exists(-1818230784)) {
                    ticked = true;
                } else {
                    cd19._setF(-1818230784, value15, false);
                    ticked = false;
                }
                fireFeet=!ticked;
            } else {
                fireFeet = false;
            }
            if (fireFeet) {
                inf = Data.affix.byId.get("FireFeet");
                var levelRef=this._level;var ax=this.cx;var ay=this.cy; var rate=0.8+Math.random()*0.19999999999999996;var brutality=this.brutalityTier;var survival=this.survivalTier;var tactic=this.tacticTier;var tier=(tactic < survival?survival:tactic);levelRef.addAreaAffectS(ax,ay,rate*cast(inf.props.aoeDuration,Float),88,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,tier<brutality?brutality:tier),null);
            }
        }
        if (this.inventory.hasItem("P_DmgPlantedArrow") && !({var c=this.cd; var rate=this.cd; c._hasSetF(-1816133632,(cast((cast Data.item.byId.get("P_DmgPlantedArrow") : Rows.ItemRow2).props.tick, Float))*rate.baseFps,false);})) {
            var inf2: Rows.ItemRow2 = Data.item.byId.get("P_DmgPlantedArrow");
            var propsDps: Dynamic = inf2.props.dps;
            var randomSrc:libs.Rand=null;        var propsDps2: Float;
            if (propsDps == null) {
                propsDps2 = 0.0;
            } else {
                var typeof: Type.ValueType = Type.typeof(propsDps);
                switch (typeof) {
                    case TInt, TFloat:
                        propsDps2 = cast(propsDps, Float);
                    case TBool:
                        propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):var arr:Array<Float>=propsDps;propsDps2=arr.length==1?arr[0]:(arr[0]+arr[1])*0.5;case TClass(String):propsDps2=cast(Std.parseInt("0x"+(propsDps==null?null:Std.string(propsDps)).substr(1,999)),Int);
                    default:
                        propsDps2 = 0.0;
                }
            }
            var damage: Float = propsDps2 * cast(inf2.props.tick, Float);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, damage, super.getRelevantPerkTier("P_DmgPlantedArrow"));
            atk.addTag(7);
            atk.addTag(8);
            atk.addTag(9);
            atk.addTag(5);
            atk.addTag(14);
            atk.breachBonus = -1.0;
            atk.dmgType = DamageType.Bleed;
            for (ammo in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (ammo.snappedEnt != null && Std.is(ammo.snappedEnt, en.Mob)) {
                    tool.atk.AttackUtils.hit(atk, ammo.snappedEnt);
                    var atkDmgMultiplier: Float = atk.dmgMultiplier;
                    atk.dmgMultiplier = atkDmgMultiplier * cast(inf2.props.prct, Float);
                }
            }
        }
        var i: Float = 1.0;
        var l: tool.EntityLight = this.cachedLights[0];
        var r: Float = l.l.range;
        var deferredsFirst: DeferredSprite = this._level.scroller.deferreds.first;
        {    var lightGroup = Light.GROUP;
            var deferredSprite: DeferredSprite;
            if (deferredsFirst == null) {
                deferredSprite = null;
            } else {
                var deferredsFirst2: DeferredSprite = deferredsFirst;
                var deferredsFirst3: DeferredSprite = null;
                while (deferredsFirst2 != null) {
                    if (deferredsFirst2.groups & lightGroup != 0) {
                        deferredsFirst3 = deferredsFirst2;
                        break;
                    }
                    deferredsFirst2 = deferredsFirst2.next;
                }
                deferredSprite = deferredsFirst3;
            }
            while (deferredSprite != null) {
                var e: DeferredSprite = deferredSprite;
                var next: DeferredSprite = deferredSprite.next;
                if (next == null) {
                    deferredSprite = null;
                } else {
                    var next3: DeferredSprite = next;
                    var next4: DeferredSprite = null;
                    while (next3 != null) {
                        if (next3.groups & lightGroup != 0) {
                            next4 = next3;
                            break;
                        }
                        next3 = next3.next;
                    }
                    deferredSprite = next4;
                }
                var e2=Std.downcast(e,PointLight); if(e2==null||l.l==e2||e2.ignoredByHero)continue;
                var ex=e2.x;var ey=e2.y;var lx=(this.cx+this.xr)*24.0;var ly=(this.cy+this.yr)*24.0-this.hei*0.5;var d=Math.sqrt((lx-ex)*(lx-ex)+(ly-ey)*(ly-ey));if(d<=r*0.25+e2.range){var ratio=d/(e2.range+r*0.25);i=i<ratio?i:ratio;
                }
            }}
        {    var intensity: Float = this.heroLightIntensityMin + (this.heroLightIntensityMax - this.heroLightIntensityMin) * i;
            l.invalidateDebug = true;
            l.l.shader.intensity = intensity * l.globalAlpha;
            l.intensity = intensity;}
        l.offY = -this.hei * 0.5;
        for (e2 in this.trail) {
            if (e2.visible) {
                var alpha: Float = e2.alpha * 0.95;
                e2.alpha = alpha;
                if (e2.alpha <= 0.03) {
                    e2.set_visible(false);
                }
            }
        }
        if (this.isPlayingRunAnim()) {
            this.runFrames++;
        } else {
            this.runFrames = 0.0;
        }
        var tx: Float = 0.0;
        var ty: Float = 0.0;
        var controller7: tool.Controller.ControllerAccess = this.controller;
        n32 = (Main.ME.options.invertCameraMovements ? -1 : 1);
        var cameraSticks: Array<Int> = controller7.getCameraSticks(null);
        var value16: Float;
        var neg=30;var pos=32;var dz=controller7.rightDeadZone;     if(controller7.isInputLocked())value16=0.0;     else if(controller7.parent.isHeld(neg))value16=-1.0*n32;     else if(controller7.parent.isHeld(pos))value16=1.0*n32;     else if(controller7.parent.gc==null)value16=0.0;     else{var total:Float=0.0;for(stick in cameraSticks){var pad=controller7.parent.gc;total+={     var requested:Float;     if(dz==null)requested=-1.0;else{var x:Float=cast(dz,Float);requested=x<0.0?0.0:(x>1.0?1.0:x);}     if(pad.device!=null){     var index:Int=libs.heaps.GamePad.MAPPING[stick];     var value:Float=index> -1 && index<pad.device.values.length?pad.device.values[index]:0.0;     var dead:Float=requested<0.0?pad.deadZone:requested;     value> -dead && value<dead?0.0:value;     }else 0.0;};}value16=total*n32;}
        tx += value16;
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var n64: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
        var cameraSticks2: Array<Int> = controller3.getCameraSticks(true);
        var value17: Float;
        var neg=31;var pos=29;var dz=controller3.rightDeadZone;     if(controller3.isInputLocked())value17=0.0;     else if(controller3.parent.isHeld(neg))value17=-1.0*n64;     else if(controller3.parent.isHeld(pos))value17=1.0*n64;     else if(controller3.parent.gc==null)value17=0.0;     else{var total:Float=0.0;for(stick in cameraSticks2){var pad=controller3.parent.gc;total+={     var requested:Float;     if(dz==null)requested=-1.0;else{var x:Float=cast(dz,Float);requested=x<0.0?0.0:(x>1.0?1.0:x);}     if(pad.device!=null){     var index:Int=libs.heaps.GamePad.MAPPING[stick];     var value:Float=index> -1 && index<pad.device.values.length?pad.device.values[index]:0.0;     var dead:Float=requested<0.0?pad.deadZone:requested;     value> -dead && value<dead?0.0:value;     }else 0.0;};}value17=total*n64;}
        ty += value17;
        var d = tx * tx + ty * ty;
        if (d >= 0.01) {
            var viewport2: Viewport = this._level.viewport;
            viewport2.tiltX+=(tx-viewport2.tiltX)*0.12;
            var cd2: Cooldown = viewport2.cd;
            cd2._setF(557842432, 0.2 * viewport2.cd.baseFps, true, null);
            var cd21: Cooldown = viewport2.cd;
            cd21._setF(717225984, 0.2 * viewport2.cd.baseFps, true, null);
            var viewport3: Viewport = this._level.viewport;
            viewport3.tiltY+=(-ty-viewport3.tiltY)*0.12;
            var cd22: Cooldown = viewport3.cd;
            cd22._setF(557842432, 0.2 * viewport3.cd.baseFps, true, null);
            var cd23: Cooldown = viewport3.cd;
            cd23._setF(562036736, 0.2 * viewport3.cd.baseFps, true, null);
        }
        if (this.controlsLocked() || this.weaponsManager.hasChargingWeapon()) {
            var cd24: tool.Cooldown = this.cd;
            cd24._setF(-1814036480,this.cameraTiltDelay * this.cd.baseFps,false);
            var cd25: tool.Cooldown = this.cd;
            cd25._setF(-1811939328,this.cameraTiltDelay * this.cd.baseFps,false);
            var viewport4: Viewport = this._level.viewport;
            if (!viewport4.destroyed) {
                viewport4.tiltX = viewport4.tiltY = 0.0;
                var cd26: Cooldown = viewport4.cd;
                for (item in cd26.cdList) {
                    if (item.k == 557842432) {
                        cd26.cdList.remove(item);
                        item.frames = 0.0;
                        item.cb = null;
                        cd26.fastCheck.remove(item.k);
                        break;
                    }
                }
                var cd27: Cooldown = viewport4.cd;
                for (item2 in cd27.cdList) {
                    if (item2.k == 717225984) {
                        cd27.cdList.remove(item2);
                        item2.frames = 0.0;
                        item2.cb = null;
                        cd27.fastCheck.remove(item2.k);
                        break;
                    }
                }
                var cd28: Cooldown = viewport4.cd;
                for (item3 in cd28.cdList) {
                    if (item3.k == 562036736) {
                        cd28.cdList.remove(item3);
                        item3.frames = 0.0;
                        item3.cb = null;
                        cd28.fastCheck.remove(item3.k);
                        break;
                    }
                }
            }
        }
        var flag56: Bool;
        if(this._level!=null && (this._level==null?null:this._level.map)!=null){       var ground:LevelMap=(this._level==null?null:this._level.map);       var sx=this.cx;var sy=this.cy+1;       if(!(ground.hasColl(sx,sy) && this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)){         if(!this.ignoreSlopes && Math.abs(this.dy)<0.1){           var slope:LevelMap=(this._level==null?null:this._level.map);           var mx=this.cx;var my=this.cy;           flag56=mx>=0 && mx<slope.wid && my>=0 && my<slope.hei && slope.collisions[mx+my*slope.wid]&512!=0;         }else flag56=false;       }else flag56=true;     }else flag56=false;
        var flag57: Bool;
        if (flag56) {
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var invert = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks4=        controller4.getMovementSticks(true);
            var value18:Float;var neg=12;var pos=10;var dz=controller4.leftDeadZone;     if(controller4.isInputLocked())value18=0.0;     else if(controller4.parent.isHeld(neg))value18=-1.0*invert;     else if(controller4.parent.isHeld(pos))value18=1.0*invert;     else value18=0.0;
            flag57 = value18 > 0.0;
        } else {
            flag57 = false;
        }
        {var normal:Bool;    if (flag57) {
                var value19: Float = this.dx + this.bdx;
                normal = (value19 < 0.0 ? -value19 : value19) <= 0.1;
            } else {
                normal = false;
            }
            if (normal) {
                if(!this.cd.fastCheck.exists(-1814036480)){
                    var viewport5: Viewport = this._level.viewport;
                    viewport5.tiltY+=(-1.0-viewport5.tiltY)*0.12;
                    var cd29: Cooldown = viewport5.cd;
                    cd29._setF(557842432, 0.2 * viewport5.cd.baseFps, true, null);
                    var cd30: Cooldown = viewport5.cd;
                    cd30._setF(562036736, 0.2 * viewport5.cd.baseFps, true, null);
                }
            } else {
                var cd31: tool.Cooldown = this.cd;
                cd31._setF(-1814036480,this.cameraTiltDelay * this.cd.baseFps,false);
            }}
        var flag3426_0:Null<Int>=null;var flag3426_1:Null<Int>=null;    var n65: Null<Int> = 0;var flag3426_2:Null<Int>=null;var flag3426_3:Null<Int>=null;
        var levelMap35: LevelMap;
        if (this._level == null) {
            levelMap35 = null;
        } else {
            levelMap35 = this._level.map;
        }
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap35.infos.flagsProps;
        var isToxic:Bool;    if (flag3426_0 != null) {
            isToxic = infosFlagsProps.genFlags & 1 << cast(flag3426_0, Int) != 0;
        } else {
            if (flag3426_1 != null) {
                isToxic = infosFlagsProps.lootFlags & 1 << cast(flag3426_1, Int) != 0;
            } else {
                if (n65 != null) {
                    isToxic = infosFlagsProps.gameplayFlags & 1 << cast(n65, Int) != 0;
                } else {
                    if (flag3426_2 != null) {
                        isToxic = infosFlagsProps.metaFlags & 1 << cast(flag3426_2, Int) != 0;
                    } else {
                        if(flag3426_3!=null)isToxic=infosFlagsProps.visualFlags & 1 << cast(flag3426_3, Int) != 0;else isToxic=true;
                    }
                }
            }
        }
        if (isToxic) {
            if (this.cd.fastCheck.exists(10485760)) {
                if (this.inventory.hasItem("ASP_ToxinLover")) {
                    this.toxinLoverAspect(true);
                } else {
                    if (this.inWaterTimer++ >= 30.0 * this.poisonedWaterDelay) {
                        if (this.affects[90].length <= 0) {
                            this.setAffectS(90, 2.0, cast 5, null);
                        }
                    }
                }
            } else {
                if (this.inWaterTimer > 0) {
                    this.inWaterTimer--;
                }
            }
        }
        {var flag3472_0:Null<Int>=null;var flag3472_1:Null<Int>=null;    var n66: Null<Int> = 4;var flag3472_2:Null<Int>=null;var flag3472_3:Null<Int>=null;
            var levelMap36: LevelMap;
            if (this._level == null) {
                levelMap36 = null;
            } else {
                levelMap36 = this._level.map;
            }
            var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap36.infos.flagsProps;
            var flag58: Bool;
            if (flag3472_0 != null) {
                flag58 = infosFlagsProps2.genFlags & 1 << cast(flag3472_0, Int) != 0;
            } else {
                if (flag3472_1 != null) {
                    flag58 = infosFlagsProps2.lootFlags & 1 << cast(flag3472_1, Int) != 0;
                } else {
                    if (n66 != null) {
                        flag58 = infosFlagsProps2.gameplayFlags & 1 << cast(n66, Int) != 0;
                    } else {
                        if (flag3472_2 != null) {
                            flag58 = infosFlagsProps2.metaFlags & 1 << cast(flag3472_2, Int) != 0;
                        } else {
                            if(flag3472_3!=null)flag58=infosFlagsProps2.visualFlags & 1 << cast(flag3472_3, Int) != 0;else flag58=true;
                        }
                    }
                }
            }
            if (flag58 && this.cd.fastCheck.exists(10485760)) {
                this.setAffectS(75, 99999.0);
            }}
        if (super.getLifeRatio() <= 0.33 && !({var c=this.cd; var rate=this.cd; c._hasSetF(-1807745024,((0.1 + Math.random() * 0.19999999999999998))*rate.baseFps,false);}) && this.visible) {
            if (this.inventory.hasItem("P_U28_PerkGoldPerDamage")) {
                this._level.fx.bloodDrop(this, (this.cx + this.xr) * 24.0 + Math.random() * 9.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (-20.0 + Math.random() * 30.0), 15843890, 12554240);
            } else {
                this._level.fx.bloodDrop(this, (this.cx + this.xr) * 24.0 + Math.random() * 9.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (-20.0 + Math.random() * 30.0));
            }
        }
        if (!this.cd.fastCheck.exists(1033895936)) {
            if(this._level.game.hasCinematic()||!this.visible){
                var game2: pr.Game = this._level.game;
                if (ui.Console.ME.flags.exists("noVignette")) {
                    var outlineColor2: h3d.Vector = game2.outlineColor;
                    var value20: Null<Float> = cast 0;
                    if (value20 == null) {
                        value20 = 1.0;
                    }
                    var n67: Int = Std.int(cast(value20, Float) * 255.0) << 24 | 0;
                    outlineColor2.x = (n67 >> 16 & 255) / 255.0;
                    outlineColor2.y = (n67 >> 8 & 255) / 255.0;
                    outlineColor2.z = (n67 & 255) / 255.0;
                    outlineColor2.w = (n67 >>> 24) / 255.0;
                } else {
                    var outlineColor3: h3d.Vector = game2.outlineColor;
                    var value21: Null<Float> = cast 0;
                    if (value21 == null) {
                        value21 = 1.0;
                    }
                    var n68: Int = Std.int(cast(value21, Float) * 255.0) << 24 | 16711680;
                    outlineColor3.x = (n68 >> 16 & 255) / 255.0;
                    outlineColor3.y = (n68 >> 8 & 255) / 255.0;
                    outlineColor3.z = (n68 & 255) / 255.0;
                    outlineColor3.w = (n68 >>> 24) / 255.0;
                }
            } else {
                var game3: pr.Game = this._level.game;
                var value22: Float = (this.cd.fastCheck.exists(773849088) ? 0.0 : (this.cd.fastCheck.exists(671088640) ? 0.7 : (super.getLifeRatio() <= 0.2 ? 0.3 : (super.getLifeRatio() <= 0.33 ? 0.2 : 0.0))));
                if (ui.Console.ME.flags.exists("noVignette")) {
                    var outlineColor4: h3d.Vector = game3.outlineColor;
                    var value23: Null<Float> = cast 0;
                    if (value23 == null) {
                        value23 = 1.0;
                    }
                    var n69: Int = Std.int(cast(value23, Float) * 255.0) << 24 | 0;
                    outlineColor4.x = (n69 >> 16 & 255) / 255.0;
                    outlineColor4.y = (n69 >> 8 & 255) / 255.0;
                    outlineColor4.z = (n69 & 255) / 255.0;
                    outlineColor4.w = (n69 >>> 24) / 255.0;
                } else {
                    var outlineColor5: h3d.Vector = game3.outlineColor;
                    var value24: Null<Float> = value22;
                    if (value24 == null) {
                        value24 = 1.0;
                    }
                    var n70: Int = Std.int(cast(value24, Float) * 255.0) << 24 | 16711680;
                    outlineColor5.x = (n70 >> 16 & 255) / 255.0;
                    outlineColor5.y = (n70 >> 8 & 255) / 255.0;
                    outlineColor5.z = (n70 & 255) / 255.0;
                    outlineColor5.w = (n70 >>> 24) / 255.0;
                }
            }
        }
        var e: tool.Team.TeamIterator;
        if (!this.cd._hasSetF(-1805647872,(0.1)*this.cd.baseFps,false)) {
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e = e.next();
                var flag59: Bool;
                if (e.affects[48].length > 0) {
                    var value25: Float;
                    if (e == null) {
                        value25 = 99999.0;
                    } else {
                        var halfCell=0.020833333333333332;var dxTo=this.cx+this.xr-(e.cx+e.xr);var dyTo=this.cy+this.yr-halfCell*this.hei-(e.cy+e.yr-halfCell*e.hei);value25=dxTo*dxTo+dyTo*dyTo;
                    }
                    flag59 = value25 >= 49.0;
                } else {
                    flag59 = true;
                }
                var flag60: Bool;
                if (!flag59) {
                    var tr0_var361_2: Bool;
                    var tr0_var9: level.LevelMap;
                    var tr0_var129: level.LevelMap;
                    var tr0_var16: level.LevelMap;
                    var tr0_var215: level.LevelMap;
                    var tr0_var41: level.LevelTypes.SpotFlags;
                    var tr0_var231: level.LevelMap;
                    var tr0_var35: level.LevelMap;
                    var tr0_var322: level.LevelMap;
                    var tr0_var332: level.LevelTypes.SpotFlags;
                    var tr0_var354: Int;
                    var tr0_var364: level.LevelMap;
                    var tr0_var397: level.LevelMap;
                    var tr0_var451: level.LevelMap;
                    var tr0_var461: level.LevelTypes.SpotFlags;
                    var tr0_var480: level.LevelMap;
                    var tr0_var516: level.LevelMap;
                    var tr0_var573: level.LevelMap;
                    var tr0_var584: level.LevelTypes.SpotFlags;
                    var tr0_var615: Int;
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = this;
                    var tr0_var13: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        if (this._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = this._level.map;
                        }
                        var tr0_eCx: Int = e.cx;
                        var tr0_eCy: Int = e.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        tr0_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            if ((this : Entity)._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = (this : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = (this : Entity)._level.map;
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
                                if ((this : Entity)._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = (this : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                if ((this : Entity)._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = (this : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = (this : Entity)._level.map;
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
                                    if ((this : Entity)._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = (this : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        tr0_var332 = tr0_var322.fastSpots[tr0_var327];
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
                                tr0_var361_2 = false;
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
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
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
                                                tr0_var461 = tr0_var451.fastSpots[tr0_var456];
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
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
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
                                                tr0_var584 = tr0_var573.fastSpots[tr0_var578];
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
                                tr0_var361_2 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                tr0_var361_2 = false;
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
                                tr0_var361_2 = tr0_var626;
                            }
                        }
                    }
                    flag60=!tr0_var361_2;
                } else {
                    flag60 = true;
                }
                if (flag60) {
                    continue;
                }
                e.setAffectS(49, 0.3);
            }
        }
        this.cleanupSidekicks();
        if (this.affects[86].length > 0 && !this.cd._hasSetF(-1803550720,(0.06)*this.cd.baseFps,false)) {
            this._level.fx.adeleScytheShield(this);
        }
        var hasSetF=(this.affects[96].length>0||this.affects[98].length>0)&&!this.cd._hasSetF(-1801453568,(0.06)*this.cd.baseFps,false);
        if (hasSetF) {
            this.tryToShieldRepelGrenades();
        }
        var hasColl3: Bool;
        if (this.collisionMode != CollisionMode.None && this.collisionMode != CollisionMode.IgnoreWalls && !this.cd.fastCheck.exists(264241152)) {
            var levelMap37: LevelMap;
            if (this._level == null) {
                levelMap37 = null;
            } else {
                levelMap37 = this._level.map;
            }
            var cx12: Int = this.cx;
            var cy17: Int = this.cy;
            hasColl3 = levelMap37.hasColl(cx12, cy17);
        } else {
            hasColl3 = false;
        }
        var flag61: Bool;
        if (hasColl3) {
            var levelMap38: LevelMap;
            if (this._level == null) {
                levelMap38 = null;
            } else {
                levelMap38 = this._level.map;
            }
            var cx13: Int = this.cx;
            var cy18: Int = this.cy;
            var flag62: Bool;
            if (cx13 >= 0 && cx13 < levelMap38.wid && cy18 >= 0 && cy18 < levelMap38.hei) {
                if (levelMap38.collisions[cx13 + cy18 * levelMap38.wid] & 8 != 0) {
                    if (levelMap38.hasColl(cx13, cy18 + 1)) {
                        var probeCY=cy18-1;                    flag62 = cx13 >= 0 && cx13 < levelMap38.wid && probeCY >= 0 && probeCY < levelMap38.hei && levelMap38.collisions[cx13 + probeCY * levelMap38.wid] & 512 != 0;
                    } else {
                        flag62 = true;
                    }
                } else {
                    flag62 = false;
                }
            } else {
                flag62 = false;
            }
            flag61 = !flag62;
        } else {
            flag61 = false;
        }
        if (flag61 && !this.mainSkillsManager.canPreventStuckInWall(this.cx, this.cy)) {
            if (!this.cd.fastCheck.exists(333447168)) {
                this.cd._setF(333447168,(99999.0)*this.cd.baseFps,false);
                this.cd._setF(335544320,(0.1)*this.cd.baseFps,false);
            }
            var stuck:Bool;        if (!this.cd.fastCheck.exists(335544320)) {
                var cd37: tool.Cooldown = this.cd;
                var cdBaseFps: Float = this.cd.baseFps;
                var stuckCheck:Bool;            if (cd37.fastCheck.exists(337641472)) {
                    stuckCheck = true;
                } else {
                    cd37._setF(337641472, cdBaseFps, false);
                    stuckCheck = false;
                }
                stuck=!stuckCheck;
            } else {
                stuck = false;
            }
            if (stuck) {
                this.setPosCase(this.lastStablePt.cx, this.lastStablePt.cy, null, null);
            }
        }
        var moved:Bool;    if (this.cd.fastCheck.exists(333447168)) {
            var levelMap39: LevelMap;
            if (this._level == null) {
                levelMap39 = null;
            } else {
                levelMap39 = this._level.map;
            }
            var cx14: Int = this.cx;
            var cy19: Int = this.cy;
            moved = !(levelMap39.hasColl(cx14, cy19));
        } else {
            moved = false;
        }
        if (moved) {
            var cd38: tool.Cooldown = this.cd;
            cd38._unsetK(333447168);
        }
        if (!this.cd.fastCheck.exists(1589641216)) {
            var iReturn=1;        this.diminishingReturns[iReturn] = 0;
            this.diminishingReturnsTimers[iReturn] = 0.0;
        }
        var a: tool.atk.AttackData;
        if (this.affects[114].length > 0 && !({var c=this.cd; var rate=this.cd; c._hasSetF(-1799356416,(cast((cast Data.affix.byId.get("LightningAoe") : Rows.AffixRow).props.coolDown, Float))*rate.baseFps,false);})) {
            var inf: Rows.AffixRow = Data.affix.byId.get("LightningAoe");
            var n: Int = 0;
            if (this._team == null) {
                e = null;
            } else {
                var team2: tool.Team = this._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                var e = e.next();
                var isClose:Bool;if(e.canBeHitBy(this)){
                    var value26: Float;
                    if (e == null) {
                        value26 = 99999.0;
                    } else {
                        var value27: Float;
                        if (e == null) {
                            value27 = 99999.0;
                        } else {
                            var halfCell=0.020833333333333332;var dxTo=this.cx+this.xr-(e.cx+e.xr);var dyTo=this.cy+this.yr-halfCell*this.hei-(e.cy+e.yr-halfCell*e.hei);value27=dxTo*dxTo+dyTo*dyTo;
                        }
                        value26 = Math.sqrt(value27);
                    }
                    isClose = value26 <= cast(inf.props.radius, Float);
                } else {
                    isClose = false;
                }
                var tr1_var361_2: Bool;
                if (isClose) {
                    var tr1_var9: level.LevelMap;
                    var tr1_var129: level.LevelMap;
                    var tr1_var16: level.LevelMap;
                    var tr1_var215: level.LevelMap;
                    var tr1_var41: level.LevelTypes.SpotFlags;
                    var tr1_var231: level.LevelMap;
                    var tr1_var35: level.LevelMap;
                    var tr1_var322: level.LevelMap;
                    var tr1_var332: level.LevelTypes.SpotFlags;
                    var tr1_var354: Int;
                    var tr1_var364: level.LevelMap;
                    var tr1_var397: level.LevelMap;
                    var tr1_var451: level.LevelMap;
                    var tr1_var461: level.LevelTypes.SpotFlags;
                    var tr1_var480: level.LevelMap;
                    var tr1_var516: level.LevelMap;
                    var tr1_var573: level.LevelMap;
                    var tr1_var584: level.LevelTypes.SpotFlags;
                    var tr1_var615: Int;
                    var tr1_rtFlag0:Bool = false;
                    var tr1_rtLimit0:Null<Int> = null;
                    var tr1_rtOwner0:Entity = this;
                    var tr1_var13: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        if (this._level == null) {
                            tr1_var9 = null;
                        } else {
                            tr1_var9 = this._level.map;
                        }
                        var tr1_eCx: Int = e.cx;
                        var tr1_eCy: Int = e.cy;
                        tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                    } else {
                        tr1_var13 = false;
                    }
                    if (tr1_var13) {
                        tr1_var361_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr1_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr1_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr1_rtLimit0 != null) {
                            var tr1_var127: Int = tr1_var95;
                            var tr1_var29: Int = tr1_var106;
                            var tr1_var30: Int = tr1_var115;
                            var tr1_var31: Int = tr1_var126;
                            if ((this : Entity)._level == null) {
                                tr1_var129 = null;
                            } else {
                                tr1_var129 = (this : Entity)._level.map;
                            }
                            var tr1_var37: Bool;
                            if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr1_var16 = null;
                                    } else {
                                        tr1_var16 = (this : Entity)._level.map;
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
                                if ((this : Entity)._level == null) {
                                    tr1_var215 = null;
                                } else {
                                    tr1_var215 = (this : Entity)._level.map;
                                }
                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                    tr1_var40 = false;
                                } else {
                                    tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                                    if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                }
                            } else {
                                tr1_var40 = true;
                            }
                            var tr1_var341: Bool;
                            if (tr1_var40) {
                                if ((this : Entity)._level == null) {
                                    tr1_var231 = null;
                                } else {
                                    tr1_var231 = (this : Entity)._level.map;
                                }
                                var tr1_var44: Bool;
                                if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr1_var35 = null;
                                        } else {
                                            tr1_var35 = (this : Entity)._level.map;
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
                                    if ((this : Entity)._level == null) {
                                        tr1_var322 = null;
                                    } else {
                                        tr1_var322 = (this : Entity)._level.map;
                                    }
                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                    if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                        tr1_var45 = false;
                                    } else {
                                        tr1_var332 = tr1_var322.fastSpots[tr1_var327];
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
                                tr1_var361_2 = false;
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
                                var tr1_var354: Int = tr1_var31 - tr1_var29;
                                var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                var tr1_var356: Int = Math.floor(tr1_var356T);
                                var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                var tr1_var49: Int = tr1_var29;
                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                var tr1_var361: Bool = true;
                                if (tr1_var350) {
                                    for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var364 = null;
                                        } else {
                                            tr1_var364 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var58: Bool;
                                        if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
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
                                                tr1_var461 = tr1_var451.fastSpots[tr1_var456];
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
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var480 = null;
                                        } else {
                                            tr1_var480 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var571: Bool;
                                        if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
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
                                                tr1_var584 = tr1_var573.fastSpots[tr1_var578];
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
                                tr1_var361_2 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = tr1_var95;
                            var tr1_var599: Int = tr1_var106;
                            var tr1_var600: Int = tr1_var115;
                            var tr1_var601: Int = tr1_var126;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                tr1_var361_2 = false;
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
                                tr1_var361_2 = tr1_var626;
                            }
                        }
                    }
                } else {
                    tr1_var361_2 = false;
                }
                if (tr1_var361_2) {
                    var highestAffectValue: Float = super.getHighestAffectValue(114);
                    a = tool.atk.AttackUtils.createFromHero(e, highestAffectValue, 1);
                    a.addTag(0);
                    var electricity: DamageType = DamageType.Electricity;
                    a.dmgType = electricity;
                    tool.atk.AttackUtils.hit(a, e);
                    this._level.fx.lightningBoltWhip((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,(e.cx+e.xr)*24.0,(e.cy+e.yr)*24.0-e.hei*0.5,Math.random()*5.0*(Std.random(2)*2-1),4228674,14340686,true);
                    n++;
                    if (n >= cast(inf.props.count, Int)) {
                        break;
                    }
                }
            }
        }
        if (this.spdComboKills > 0 && !this._level.game.hasCinematic()) {
            this.spdComboFrames -= 1.0;
            if (this.spdComboFrames <= 0.0) {
                var old:Float=this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0);
                var n71: Int = this.spdComboKills - this.get_infos().props.speedComboDecayKills;
                this.spdComboKills = (n71 < 0 ? 0 : n71);
                this.initSpeedComboTimer();
                var value28:Float=this.spdComboKills>=this.get_infos().props.speedComboMaxMobs?1.0:(this.spdComboKills>=this.get_infos().props.speedComboMaxMobs*0.5?0.5:0.0);
                if (old != value28) {
                    this._level.fx.speedComboChange(this, false);
                }
                if (!this.hasAnySpeedBuff()) {
                    this.customStatuses.remove("affectSpeedUp");
                    this.refreshIcons();
                }
            }
        }
        if (!this.cd.fastCheck.exists(469762048) && !this.hasAnySpeedBuff() && this.goldCombo > 0) {
            this.addMoney(this.goldCombo);
            this.goldCombo = 0;
            var gameHud: HUD = this._level.game.hud;
            var goldCombo: Int = this.goldCombo;
            if (goldCombo > 0) {
                gameHud.setGoldComboVisibility(true);
            } else {
                gameHud.setGoldComboVisibility(false);
            }
            gameHud.goldCombo.setValue(goldCombo, true);
        }
        if (!this._level.game.isGameTimeRunning() || this._level.game.curLevel != null && this._level.game.curLevel.map.infos.group == 3) {
            var cd40: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get30: tool.Cooldown.ToolCdInst = cd40.fastCheck.get(673185792);
            if (get30 == null || !(frames < get30.frames)) {
                if (frames <= 0.0 && get30 != null) {
                    if (get30 != null) {
                        cd40.cdList.remove(get30);
                        get30.frames = 0.0;
                        cd40.fastCheck.remove(get30.k);
                    }
                } else {
                    if (get30 != null) {
                        get30.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(673185792, frames);
                        cd40.fastCheck.set(673185792, cdInst);
                        cd40.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this._level.game.hasGameplayMod(GameplayMod.BloodThirst) && !this.cd.fastCheck.exists(673185792) && super.getLifeRatio() >= this.modBloodthirstMinLife) {
            var levelById: haxe.ds.StringMap<Dynamic> = Data.level.byId;
            var group: Int = (cast levelById.get((this._level==null?null:this._level.map).id) : Rows.LevelRow2).group;
            if (group != 1) {
                if (!this.cd._hasSetF(-1797259264,(this.modBloodthirstDamageDelay)*this.cd.baseFps,false)) {
                    var dps: Float = this.maxLife * this.modBloodthirstDamageValue;
                    atk = tool.atk.AttackUtils.createFromMob(null, this.modBloodthirstDamageDelay * dps, null);
                    atk.addTag(7);
                    atk.addTag(8);
                    atk.addTag(9);
                    atk.breachBonus = -1.0;
                    atk.dmgType = DamageType.DarkMatter;
                    atk.addTag(16);
                    tool.atk.AttackUtils.hit(atk, this);
                }
            }
        }
        var levelMap40: LevelMap;
        if (this._level == null) {
            levelMap40 = null;
        } else {
            levelMap40 = this._level.map;
        }
        var flag4703_0:Null<Int>=null;var flag4703_1:Null<Int>=null;    var n72: Null<Int> = 3;var flag4703_2:Null<Int>=null;var flag4703_3:Null<Int>=null;
        var infosFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap40.infos.flagsProps;
        var flag63: Bool;
        if (flag4703_0 != null) {
            flag63 = infosFlagsProps3.genFlags & 1 << cast(flag4703_0, Int) != 0;
        } else {
            if (flag4703_1 != null) {
                flag63 = infosFlagsProps3.lootFlags & 1 << cast(flag4703_1, Int) != 0;
            } else {
                if (n72 != null) {
                    flag63 = infosFlagsProps3.gameplayFlags & 1 << cast(n72, Int) != 0;
                } else {
                    if (flag4703_2 != null) {
                        flag63 = infosFlagsProps3.metaFlags & 1 << cast(flag4703_2, Int) != 0;
                    } else {
                        if(flag4703_3!=null)flag63=infosFlagsProps3.visualFlags & 1 << cast(flag4703_3, Int) != 0;else flag63=true;
                    }
                }
            }
        }
        if (flag63 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap40.infos.group != 3 && levelMap40.infos.group != 1) {
            if (this.darknessCounter >= this.get_darknessCounterMax() && !this.cd._hasSetF(-1795162112,(0.33)*this.cd.baseFps,false)) {
                var value29: Float = (this.darknessCounter / this.get_darknessCounterMax() - 1.0) / (this.darknessHitPowerMaxRatio - 1.0);
                var overflowRatio: Float = (value29 < 0.0 ? 0.0 : (value29 > 1.0 ? 1.0 : value29));
                var dmg: Float = this.darknessHitPowerMin + overflowRatio * (this.darknessHitPowerMax - this.darknessHitPowerMin);
                var attacker:Entity=null;            var dmg2: Dynamic = dmg;
                var levelMap41: LevelMap;
                if (this._level == null) {
                    levelMap41 = null;
                } else {
                    levelMap41 = this._level.map;
                }
                a = tool.atk.AttackUtils.createFromMob(attacker, Const.scaleMobValueToTier(dmg2, levelMap41.mobDmgTier), null);
                a.addTag(9);
                a.addTag(7);
                a.addTag(8);
                a.dmgType = DamageType.DarkMatter;
                tool.atk.AttackUtils.hit(a, this);
            }
            if (!this.cd.fastCheck.exists(450887680) && !this._level.game.hasCinematic()) {
                this.darknessCounter += 1.0;
            }
        }
        if (this.inventory.hasItem("ASP_ToxinLover")) {
            this.toxinLoverAspect();
        }
        var desatAmount: Float = (this.cd.fastCheck.exists(671088640) ? 0.8 : 0.0);
        this._level.scroller.desatAmount = desatAmount;
        if (this.life > 1 && this.hasPerkCooldownFor(null, "P_DamnedVigor")) {
            this.unsetPerkCooldown(null, "P_DamnedVigor");
        }
    }

    public function setPauseInfection(state: Bool): Void {
        this.pauseInfection = state;
    }

    public function updateInfection(): Void {
        var user: User;
        var n: Null<Int>;
        var levelMap: LevelMap;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var flag: Bool;
        var flag2: Bool;
        var n2: Null<Int>;
        var levelMap2: LevelMap;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var flag3: Bool;
        var infectionToRemove: Float;
        var newInfectionValue: Float;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        if (user.br_hasInfection() && this.oldTime > 0.0 && !this.pauseInfection) {
            var deltaTime: Float = this._level.game.data.gameTimeS - this.oldTime;
            if (this._level.get_totalMobCount() == 0) {
                this.oldTime = this._level.game.data.gameTimeS;
                return;
            }
            var normPercentMobsLeft: Float = this._level.get_mobsLeftCount() / this._level.get_totalMobCount();
            if (normPercentMobsLeft < this.infectionMobLeftPercentage) {
                n = 0;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                infosFlagsProps = levelMap.infos.flagsProps;
                if (null != null) {
                    flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            flag = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (n != null) {
                                flag = infosFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                            } else {
                                flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (!flag2) {
                if (normPercentMobsLeft == 0.0) {
                    n2 = 0;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    infosFlagsProps2 = levelMap2.infos.flagsProps;
                    if (null != null) {
                        flag3 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            flag3 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                flag3 = infosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (n2 != null) {
                                    flag3 = infosFlagsProps2.metaFlags & 1 << cast(n2, Int) != 0;
                                } else {
                                    flag3 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            if (flag3 && this._level.game.infection.isLessThanTenPrctMobsLeft == false) {
                infectionToRemove = this._level.get_mobsLeftCount() * this.infectionReductionOnMobKill;
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEvent((cast loader.loadCache("sfx/gpfeedback/malaise_clear.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                this.removeInfection(infectionToRemove, false, null);
                this._level.game.log.text(Lang.t.get("Malaise cleared",null), 5215927, null, null);
                this._level.game.infection.isLessThanTenPrctMobsLeft = true;
            }
            var currentMobLeftTier: Int = this.checkInfectionTierLevel(normPercentMobsLeft);
            var infRightTier: Float = this.infectionSpeedReductions[currentMobLeftTier];
            var infectionToAdd: Float = infRightTier * deltaTime;
            var value: Float = this._level.game.data.heroInfection + infectionToAdd;
            var infectionMax: Float = this.getInfectionMax();
            if (value < infectionMax) {
                newInfectionValue = value;
            } else {
                newInfectionValue = infectionMax;
            }
            if (this._level.game.data.heroInfection != newInfectionValue) {
                this.addInfection(infectionToAdd, null, null);
            }
        }
        this.oldTime = this._level.game.data.gameTimeS;
    }

    public function checkInfectionTierLevel(normPercentMobsLeft: Float): Int {
        var limitStart: Float = 0.0;
        var infectionSpeedMobLeftPercentagesLength: Int = this.infectionSpeedMobLeftPercentages.length;
        for (i in 0...infectionSpeedMobLeftPercentagesLength) {
            if (normPercentMobsLeft >= limitStart) {
                if (this.infectionSpeedMobLeftPercentages[i] >= normPercentMobsLeft) {
                    return i;
                }
            }
            limitStart = this.infectionSpeedMobLeftPercentages[i];
        }
        return 0;
    }

    public function cleanupSidekicks(): Void {
        var i: Int = 0;
        while (i < this.sideKicks.length) {
            var sk: Entity;
            sk = this.sideKicks[i];
            if (!sk.destroyed && sk._level == this._level) {
                i++;
            } else {
                this.sideKicks.splice(i, 1);
            }
        }
    }

    public function onBuffEnds(): Void {
        this._level.fx.kingsSpearPowerOut(this);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEvent((cast loader.loadCache("sfx/gpfeedback/end_buff.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function heal(v: Int): Void {
        var wasMax: Bool = this.life == this.maxLife;
        super.heal(v);
        if (!wasMax && this.life == this.maxLife) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(765460480);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        this.setHeadDepth(layer);
    }

    public function onHeroAlphaChanged(oldVal: Float, newVal: Float): Void {
        if (newVal < 1.0 && this.spr.blendMode == h2d.BlendMode.None) {
            this.spr.blendMode = h2d.BlendMode.Alpha;
        } else {
            if (newVal == 1.0 && this.spr.blendMode == h2d.BlendMode.Alpha) {
                this.spr.blendMode = h2d.BlendMode.None;
            }
        }
    }

    public function highlighHudSlotFor(item: tool.InventItem, color: Int = 16762368, time: Float = 1.75): Void {
        for (skillSlot in HUD.ME.skills) {
            if (skillSlot.ii == item) {
                skillSlot.highlight(color, time);
            }
        }
    }

    public function hudInitItems(): Void {
        HUD.ME.initItems(this);
    }

    public function hudSetMoney(value: Int): Void {
        HUD.ME.moneyCount.setValue(value, true);
    }

    public function hudSetCells(value: Int): Void {
        HUD.ME.cellsCount.setValue(value, true);
    }

    public function hudSetSurvival(value: Int, animated: Bool = true): Void {
        HUD.ME.setSurvivalTier(value, animated);
    }

    public function hudSetBrutality(value: Int, animated: Bool = true): Void {
        HUD.ME.setBrutalityTier(value, animated);
    }

    public function hudSetTactic(value: Int, animated: Bool = true): Void {
        HUD.ME.setTacticTier(value, animated);
    }

    public function hudOnItemPick(item: tool.InventItem, x: Float, y: Float): Void {
        HUD.ME.onItemPick(item, x, y);
    }

    public function hudUpdateKeyStock(): Void {
        var flag: Bool;
        var me: HUD = HUD.ME;
        me.keyStock.removeChildren();
        for (item in me.game.hero.inventory.items) {
            if (!item.hasTag("Key")) {
                flag = item.getKindId() == "QuarterUp";
            } else {
                flag = true;
            }
            if (flag) {
                Icon.createItemIcon(item.getKindId(), me.keyStock);
            }
        }
    }

    public function hudUpdatePerkStock(): Void {
        var me: HUD = HUD.ME;
        var str: String;
        var str2: String;
        me.perkStock.removeChildren();
        for (item in me.game.hero.inventory.items) {
            if (item._itemData == null) {
                switch (item.kind) {
                    case Weapon(s): str2 = s; str = s;
                    case Active(s): str2 = s; str = s;
                    case Talisman(s): str2 = s; str = s;
                    case BagItem(s): str2 = s; str = s;
                    case __D_Passive: str = null;
                    case Consumable(s): str2 = s; str = s;
                    case PreciousLoot(s): str2 = s; str = s;
                    case Meta(s): str2 = s; str = s;
                    case Perk(s): str2 = s; str = s;
                    case Skin(s): str2 = s; str = s;
                    case Head(s): str2 = s; str = s;
                    case Aspect(s): str2 = s; str = s;
                    case BossRushStatueUnlock(s): str2 = s; str = s;
                }
                item._itemData = Data.item.byId.get(str);
            }
            if (item._itemData.group == 12) {
                switch (item.kind) {
                    case Weapon(s): str2 = s; str = s;
                    case Active(s): str2 = s; str = s;
                    case Talisman(s): str2 = s; str = s;
                    case BagItem(s): str2 = s; str = s;
                    case __D_Passive: str = null;
                    case Consumable(s): str2 = s; str = s;
                    case PreciousLoot(s): str2 = s; str = s;
                    case Meta(s): str2 = s; str = s;
                    case Perk(s): str2 = s; str = s;
                    case Skin(s): str2 = s; str = s;
                    case Head(s): str2 = s; str = s;
                    case Aspect(s): str2 = s; str = s;
                    case BossRushStatueUnlock(s): str2 = s; str = s;
                }
                var createItemIcon: Icon = Icon.createItemIcon(str, me.perkStock);
                var hasPerkCooldownFor: Bool;
                if (me.game != null && me.game.hero != null && !me.game.hero.destroyed) {
                    hasPerkCooldownFor = me.game.hero.hasPerkCooldownFor(null, item.getKindId());
                } else {
                    hasPerkCooldownFor = false;
                }
                createItemIcon.alpha = hasPerkCooldownFor ? 0.25 : me.get_maxAlpha();
            }
        }
        me.perkStock.set_minWidth(me.perkStock.set_minHeight(me.game.hero.inventory.hasPerk() ? 24 : 0));
        me.updateLifeSize(null);
        me.onResize();
    }

    public function initSFXArrays(): Void {
        this.edgeClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb2.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.chainClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_chain2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_chain3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_chain4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.vineClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_plant1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_plant2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_plant3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.pipeClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_pipe1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_pipe2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_pipe3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.woodClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_wood1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_wood2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_wood3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.ropeLadderClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope_wood1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope_wood2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope_wood3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope_wood4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.ropeLadderPurpleClimbSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/climb_rope4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepStoneSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step5.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step6.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepWetStoneSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wet1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wet2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wet3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wet4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wet5.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wet6.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepPipeSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe5.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe6.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepWetPipeSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe_wet1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe_wet2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe_wet3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe_wet4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe_wet5.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_pipe_wet6.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepAdd = ([] : Array<hxd.res.Sound>);
        this.footStepWaterSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_water1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_water2.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepWoodSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wood1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wood2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wood3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.footStepWetWoodSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wood_wet1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wood_wet2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/step_wood_wet3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
    }

    public function createGrenadeFromAffix(item: tool.InventItem): Void {
        if (this.cd.fastCheck.exists(1107296256)) {
            return;
        }
        var inf: Rows.AffixRow = Data.affix.byId.get("Grenade");
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1107296256, cast(inf.props.coolDown, Float) * this.cd.baseFps, false);
        var g: en.Grenade = new en.Grenade(this, 3.0);
        g.init();
        g.color = 13674063;
        var gSpr: HSprite = g.spr;
                gSpr.set(null, "alchemyGrenade");
        g.isMinorGrenade = true;
        var gCd: tool.Cooldown = g.cd;
        gCd._setF(369098752, cast(inf.props.duration, Float) * g.cd.baseFps, false);
        g.triggerOnTouchOpponent = true;
        g.throwClassic(true);
        g.onTrigger = function() {var e: tool.Team.TeamIterator;
var value: Float;
var value2: Float;
var grenade: en.Grenade;
var cx2: Int;
var cx3: Float;
var grenade2: en.Grenade;
var xr2: Float;
var value3: Float;
var e1Cx: Int;
var e1Cx2: Float;
var e1Xr: Float;
var value4: Float;
var grenade3: en.Grenade;
var cy2: Int;
var cy3: Float;
var grenade4: en.Grenade;
var yr2: Float;
var value5: Float;
var grenade5: en.Grenade;
var hei2: Float;
var value6: Float;
var e1Cy2: Int;
var e1Cy3: Float;
var e1Yr: Float;
var value7: Float;
var e1Hei: Float;
var value8: Float;
var flag: Bool;
var flag2: Bool;
var grenade6: en.Grenade;
var levelMap: LevelMap;
var e1Cx3: Int;
var e1Cy: Int;
var wid2: Int;
var grenade7: en.Grenade;
var e1Cx4: Int;
var n: Int;
var e1Cy4: Int;
var sightCheckCase: Bool;
var grenade8: en.Grenade;
var e1Cx5: Int;
var n2: Int;
var e1Cy5: Int;
var flag3: Bool;
var tr0_var361_2: Bool;
var grenade9: en.Grenade;
var cx4: Int;
var cx5: Float;
var grenade10: en.Grenade;
var xr3: Float;
var n3: Int;
var grenade11: en.Grenade;
var cy4: Int;
var cy5: Float;
var grenade12: en.Grenade;
var yr3: Float;
var value9: Float;
var grenade13: en.Grenade;
var hei5: Float;
var n4: Int;
var e1Cx6: Int;
var e1Cx7: Float;
var e1Xr2: Float;
var n5: Int;
var e1Cy6: Int;
var e1Cy7: Float;
var e1Yr2: Float;
var value10: Float;
var e1Hei2: Float;
var n6: Int;
var n7: Int;
var n8: Int;
var n9: Int;
var n10: Int;
var levelMap2: LevelMap;
var wid3: Int;
var flag4: Bool;
var wid5: Int;
var levelMap3: LevelMap;
var list: Array<Int>;
var n11: Int;
var n12: Int;
var n13: Int;
var flag5: Bool;
var levelMap4: LevelMap;
var n14: Int;
var wid6: Int;
var n15: Int;
var flag6: Bool;
var fastSpots2: Array<Dynamic>;
var spotFlags: SpotFlags;
var n16: Int;
var levelMap5: LevelMap;
var wid7: Int;
var flag7: Bool;
var wid8: Int;
var levelMap6: LevelMap;
var list2: Array<Int>;
var n17: Int;
var n18: Int;
var n19: Int;
var flag8: Bool;
var levelMap7: LevelMap;
var n20: Int;
var wid9: Int;
var n21: Int;
var flag9: Bool;
var fastSpots3: Array<Dynamic>;
var spotFlags2: SpotFlags;
var n22: Int;
var flag10: Bool;
var n23: Int;
var n24: Int;
var n25: Int;
var n26: Int;
var flag11: Bool;
var n27: Int;
var n28: Int;
var n29: Int;
var n30: Int;
var n31: Int;
var n32: Int;
var n33: Int;
var n34: Int;
var flag12: Bool;
var n35: Int;
var levelMap8: LevelMap;
var wid4: Int;
var flag13: Bool;
var wid10: Int;
var levelMap9: LevelMap;
var list3: Array<Int>;
var n36: Int;
var n37: Int;
var n38: Int;
var flag14: Bool;
var levelMap10: LevelMap;
var n39: Int;
var wid11: Int;
var n40: Int;
var flag15: Bool;
var fastSpots4: Array<Dynamic>;
var spotFlags3: SpotFlags;
var n41: Int;
var n42: Int;
var n43: Int;
var levelMap11: LevelMap;
var wid12: Int;
var flag16: Bool;
var wid13: Int;
var levelMap12: LevelMap;
var list4: Array<Int>;
var n44: Int;
var n45: Int;
var n46: Int;
var flag17: Bool;
var levelMap13: LevelMap;
var n47: Int;
var wid14: Int;
var n48: Int;
var flag18: Bool;
var fastSpots5: Array<Dynamic>;
var spotFlags4: SpotFlags;
var n49: Int;
var n50: Int;
var n51: Int;
var n52: Int;
var n53: Int;
var n54: Int;
var fn: ((Int, Int) -> Bool);
var n55: Int;
var n56: Int;
var n57: Int;
var n58: Int;
var flag19: Bool;
var n59: Int;
var n60: Int;
var n61: Int;
var n62: Int;
var n63: Int;
var n64: Int;
var n65: Int;
var n66: Int;
var flag20: Bool;
var n67: Int;
var flag21: Bool;
var n68: Int;
var n69: Int;
var flag22: Bool;
var n70: Int;
var propsPower2: Float;
var str: String;
var values: Array<Float>;
var value11: Float;
var value12: Float;
var value13: Float;
var value14: Float;
var value15: Float;
var value16: Float;
var value17: Float;
var value18: Float;
var flag23: Bool;
var value19: Float;
var value20: Float;
var grenade14: en.Grenade;
var cx6: Int;
var cx7: Float;
var grenade15: en.Grenade;
var xr4: Float;
var value21: Float;
var cx8: Int;
var cx9: Float;
var xr5: Float;
var value22: Float;
var grenade16: en.Grenade;
var cy6: Int;
var cy7: Float;
var grenade17: en.Grenade;
var yr4: Float;
var value23: Float;
var grenade18: en.Grenade;
var hei3: Float;
var value24: Float;
var cy8: Int;
var cy9: Float;
var yr5: Float;
var value25: Float;
var hei4: Float;
var value26: Float;
var grenade19: en.Grenade;
var intensityFromDist: Float;
var value27: Float;
var is2: Bool;
var grenade20: en.Grenade;
var grenade21: en.Grenade;
var parent: Entity;
if (this.destroyed) {
    return;
}
this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(inf.props.radius, Float) * 24.0, cast(g.color, Int), 0.3);
if (this._team == null) {
    e = null;
} else {
    var team: tool.Team = this._team;
    e = team.opponentsIterator.reset(team);
}
while (e.hasNext()) {
    var e: Entity = e.next();
    var grenade22: en.Grenade = g;
    var e1CanBeHitBy: Bool = e.canBeHitBy(grenade22);
    if (e1CanBeHitBy) {
        if (e == null) {
            value = 99999.0;
        } else {
            if (e == null) {
                value2 = 99999.0;
            } else {
                grenade = g;
                cx2 = grenade.cx;
                cx3 = grenade.cx;
                grenade2 = g;
                xr2 = grenade2.xr;
                value3 = cx3 + grenade2.xr;
                e1Cx = e.cx;
                e1Cx2 = e.cx;
                e1Xr = e.xr;
                value4 = value3 - (e1Cx2 + e.xr);
                grenade3 = g;
                cy2 = grenade3.cy;
                cy3 = grenade3.cy;
                grenade4 = g;
                yr2 = grenade4.yr;
                value5 = cy3 + grenade4.yr;
                grenade5 = g;
                hei2 = grenade5.hei;
                value6 = value5 - 0.020833333333333332 * grenade5.hei;
                e1Cy2 = e.cy;
                e1Cy3 = e.cy;
                e1Yr = e.yr;
                value7 = e1Cy3 + e.yr;
                e1Hei = e.hei;
                value8 = value7 - 0.020833333333333332 * e.hei;
                value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
            }
            value = Math.sqrt(value2);
        }
        var inf2: Rows.AffixRow = inf;
        var props2: Rows.AffixRowProps = inf2.props;
        flag = value <= cast(inf2.props.radius, Float);
    } else {
        flag = false;
    }
    if (flag) {
        var grenade23: en.Grenade = g;
        var entity: Entity = grenade23;
        var tr0_var9: level.LevelMap;
        var tr0_var129: level.LevelMap;
        var tr0_var16: level.LevelMap;
        var tr0_var215: level.LevelMap;
        var tr0_var41: level.LevelTypes.SpotFlags;
        var tr0_var231: level.LevelMap;
        var tr0_var35: level.LevelMap;
        var tr0_var322: level.LevelMap;
        var tr0_var332: level.LevelTypes.SpotFlags;
        var tr0_var354: Int;
        var tr0_var364: level.LevelMap;
        var tr0_var397: level.LevelMap;
        var tr0_var451: level.LevelMap;
        var tr0_var461: level.LevelTypes.SpotFlags;
        var tr0_var480: level.LevelMap;
        var tr0_var516: level.LevelMap;
        var tr0_var573: level.LevelMap;
        var tr0_var584: level.LevelTypes.SpotFlags;
        var tr0_var615: Int;
        var tr0_rtFlag0:Bool = false;
        var tr0_rtLimit0:Null<Int> = null;
        var tr0_rtOwner0:Entity = g;
        var tr0_var13: Bool;
        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
            if (g._level == null) {
                tr0_var9 = null;
            } else {
                tr0_var9 = g._level.map;
            }
            var tr0_eCx: Int = e.cx;
            var tr0_eCy: Int = e.cy;
            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
        } else {
            tr0_var13 = false;
        }
        if (tr0_var13) {
            tr0_var361_2 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
        } else {
            var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
            var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
            var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
            var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
            if (tr0_rtLimit0 != null) {
                var tr0_var127: Int = tr0_var95;
                var tr0_var29: Int = tr0_var106;
                var tr0_var30: Int = tr0_var115;
                var tr0_var31: Int = tr0_var126;
                if ((g : Entity)._level == null) {
                    tr0_var129 = null;
                } else {
                    tr0_var129 = (g : Entity)._level.map;
                }
                var tr0_var37: Bool;
                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                    if (tr0_rtFlag0) {
                        if ((g : Entity)._level == null) {
                            tr0_var16 = null;
                        } else {
                            tr0_var16 = (g : Entity)._level.map;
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
                    if ((g : Entity)._level == null) {
                        tr0_var215 = null;
                    } else {
                        tr0_var215 = (g : Entity)._level.map;
                    }
                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                        tr0_var40 = false;
                    } else {
                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                    }
                } else {
                    tr0_var40 = true;
                }
                var tr0_var341: Bool;
                if (tr0_var40) {
                    if ((g : Entity)._level == null) {
                        tr0_var231 = null;
                    } else {
                        tr0_var231 = (g : Entity)._level.map;
                    }
                    var tr0_var44: Bool;
                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if ((g : Entity)._level == null) {
                                tr0_var35 = null;
                            } else {
                                tr0_var35 = (g : Entity)._level.map;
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
                        if ((g : Entity)._level == null) {
                            tr0_var322 = null;
                        } else {
                            tr0_var322 = (g : Entity)._level.map;
                        }
                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                            tr0_var45 = false;
                        } else {
                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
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
                    tr0_var361_2 = false;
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
                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                    var tr0_var356: Int = Math.floor(tr0_var356T);
                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                    var tr0_var49: Int = tr0_var29;
                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                    var tr0_var361: Bool = true;
                    if (tr0_var350) {
                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var364 = null;
                            } else {
                                tr0_var364 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var58: Bool;
                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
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
                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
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
                            if (tr0_rtOwner0._level == null) {
                                tr0_var480 = null;
                            } else {
                                tr0_var480 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var571: Bool;
                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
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
                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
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
                    tr0_var361_2 = tr0_var361;
                }
            } else {
                var tr0_var598: Int = tr0_var95;
                var tr0_var599: Int = tr0_var106;
                var tr0_var600: Int = tr0_var115;
                var tr0_var601: Int = tr0_var126;
                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                    tr0_var361_2 = false;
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
                    tr0_var361_2 = tr0_var626;
                }
            }
        }
    } else {
        tr0_var361_2 = false;
    }
    if (tr0_var361_2) {
        var this2: en.Hero = this;
        var item2: tool.InventItem = item;
        var inf3: Rows.AffixRow = inf;
        var props3: Rows.AffixRowProps = inf3.props;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this2, item2, inf3.props.power);
        var extraDamage: DamageType = DamageType.ExtraDamage;
        a.dmgType = extraDamage;
        a.breachBonus = -1.0;
        a.addTag(12);
        a.setTag(14, true);
        a.setTag(24, true);
        tool.atk.AttackUtils.hit(a, e);
    }
}
var propsRadius: Float = cast(inf.props.radius, Float);
var propsPower: Dynamic = inf.props.power;
var trR0_var2: libs.Rand = null;
var trR0_var3: Bool = false;
if (propsPower == null) {
    propsPower2 = 0.0;
} else {
    var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
    switch (trR0_typeof2) {
        case TInt, TFloat:
            propsPower2 = cast(propsPower, Float);
        case TBool:
            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
        case TClass(Array):
            var trR0_var15: Array<Float>;
            trR0_var15 = propsPower;
            if (trR0_var15.length == 1) {
                if (trR0_var3 || Cdb.NO_RANDOM) {
                    propsPower2 = trR0_var15[0];
                } else {
                    var trR0_var41: Float = trR0_var15[0];
                    var trR0_var19: Float;
                    if (trR0_var2 == null) {
                        trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                        trR0_var2.seed = trR0_var51;
                        trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var trR0_var63: Float = trR0_var41 * trR0_var19;
                    propsPower2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                }
            } else {
                if (trR0_var3) {
                    propsPower2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                } else {
                    if (trR0_var2 == null) {
                        var trR0_var94: Float = trR0_var15[0];
                        var trR0_var100: Float = trR0_var15[1];
                        propsPower2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                    } else {
                        var trR0_var110: Float = trR0_var15[0];
                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                        trR0_var2.seed = trR0_var118;
                        propsPower2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                    }
                }
            }
        case TClass(String):
            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
        default:
            propsPower2 = 0.0;
    }
}
if (!(0.0 >= propsPower2) && g._level != null) {
    var n71: Null<Int> = 5;
    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
    if (null != null) {
        flag23 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
    } else {
        if (null != null) {
            flag23 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
        } else {
            if (n71 != null) {
                flag23 = infosFlagsProps.gameplayFlags & 1 << cast(n71, Int) != 0;
            } else {
                if (null != null) {
                    flag23 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                } else {
                    flag23 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                }
            }
        }
    }
    if (flag23) {
        for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
            if (listCurrentQuadElement == null) {
                value19 = 99999.0;
            } else {
                if (listCurrentQuadElement == null) {
                    value20 = 99999.0;
                } else {
                    grenade14 = g;
                    cx6 = grenade14.cx;
                    cx7 = grenade14.cx;
                    grenade15 = g;
                    xr4 = grenade15.xr;
                    value21 = cx7 + grenade15.xr;
                    cx8 = listCurrentQuadElement.cx;
                    cx9 = listCurrentQuadElement.cx;
                    xr5 = listCurrentQuadElement.xr;
                    value22 = value21 - (cx9 + listCurrentQuadElement.xr);
                    grenade16 = g;
                    cy6 = grenade16.cy;
                    cy7 = grenade16.cy;
                    grenade17 = g;
                    yr4 = grenade17.yr;
                    value23 = cy7 + grenade17.yr;
                    grenade18 = g;
                    hei3 = grenade18.hei;
                    value24 = value23 - 0.020833333333333332 * grenade18.hei;
                    cy8 = listCurrentQuadElement.cy;
                    cy9 = listCurrentQuadElement.cy;
                    yr5 = listCurrentQuadElement.yr;
                    value25 = cy9 + listCurrentQuadElement.yr;
                    hei4 = listCurrentQuadElement.hei;
                    value26 = value25 - 0.020833333333333332 * listCurrentQuadElement.hei;
                    value20 = value22 * value22 + (value24 - value26) * (value24 - value26);
                }
                value19 = Math.sqrt(value20);
            }
            if (value19 < propsRadius) {
                grenade19 = g;
                intensityFromDist = grenade19.getIntensityFromDist(listCurrentQuadElement, propsRadius);
                value27 = propsPower2 * intensityFromDist;
                if (propsPower2 * intensityFromDist <= 0.0) {
                    continue;
                }
                is2 = true;
                grenade20 = g;
                if (grenade20.parent != null) {
                    grenade21 = g;
                    parent = grenade21.parent;
                    is2 = Std.is(grenade21.parent, en.Hero);
                }
                if (is2) {
                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value27, null, listCurrentQuadElement);
                } else {
                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, value27, null, listCurrentQuadElement);
                }
            }
        }
    }
}
};
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Hero.__eclids;
    }
}
