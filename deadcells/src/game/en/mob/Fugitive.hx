// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.MLib;
import libs.Rand;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_13044 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Fugitive);
}

class Fugitive extends en.Mob {
    public static var __eclids: Array<Int> = [57687, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Fugitive);

    public var charged: Bool;
    public var destX: Int;
    public var friend: en.mob.Fugitive;
    public var sprYOffset: Float;
    public var chargeHit: tool.Area;
    public var chargeInfo: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var chargeFx: HSprite;
    public var lastHiddenSprY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.lastHiddenSprY = 0.0;
        super(lvl, x, y, "Fugitive", dmgTier, lifeTier);
        this.hei = 21.6;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Fugitive {
        var e: en.mob.Fugitive = new en.mob.Fugitive(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        if (this.friend != null) {
            return;
        }
        for (other in (cast pr.Level.inlineL41(this._level.entitiesByClass, 57687) : Array<en.mob.Fugitive>)) {
            if (other != this && other.cx == this.cx && other.cy == this.cy) {
                this.friend = other;
                other.friend = this;
                if (!this.setAmbush()) {
                    var cx2: Int;
                    cx2 = this.cx;
                    var var14: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int;
                    cx3 = this.cx;
                    var groundY: Int;
                    groundY = var14.getGroundY(cx3, this.cy);
                    super.setPosCase(cx2, var14.platformGrid[cx3 + groundY * var14.wid].walkY, null, null);
                    var friend2: en.mob.Fugitive;
                    friend2 = this.friend;
                    var friendCx: Int;
                    friendCx = this.friend.cx;
                    var var16: LevelMap = (this._level == null ? null : this._level.map);
                    var friendCx2: Int;
                    friendCx2 = this.friend.cx;
                    var groundY2: Int;
                    groundY2 = var16.getGroundY(friendCx2, this.friend.cy);
                    friend2.setPosCase(friendCx, var16.platformGrid[friendCx2 + groundY2 * var16.wid].walkY, null, null);
                }
                break;
            }
        }
    }

    public function setAmbush(): Bool {
        var self = this;
        var var3: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var cx2: Int = this.cx;
        var groundY: Int = var3.getGroundY(cx2, this.cy);
        var pf: Platform = var3.platformGrid[cx2 + groundY * var3.wid];
        var left: Int = pf.left;
        var right: Int = pf.left + pf.wid - 1;
        var var71: Array<{ var cx: Int; var cy: Int; var walkY: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var walkY: Int; }>);
        for (i in left...right) {
            var71.push({ cx: i, cy: ((this._level == null ? null : this._level.map)).getCeilY(i, pf.walkY, null, null), walkY: pf.walkY });
        }
        var points: Array<{ var cx: Int; var cy: Int; var walkY: Int; }> = var71;
        var pairs: Array<{ var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; }> = ([] : Array<{ var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; }>);
        for (pt1 in points) {
            for (pt2 in points) {
                if (pt1.cx != pt2.cx) {
                    pairs.push({ a: pt1, b: pt2 });
                }
            }
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pairs : Array<Dynamic>));
        var rseed: Rand = new Rand(this.cx + this.cy * 1000);
        for (var99 in 0...(dh.elementsCount)) {
            var var33: Bool;
            if (!dh.all[var99].out) {
                var item2: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item2 = dh.all[var99].item;
                var33 = item2.a.walkY - item2.a.cy <= 3 || item2.b.walkY - item2.b.cy <= 3;
            } else {
                var33 = false;
            }
            if (var33) {
                dh.all[var99].out = true;
            }
        }
        for (var130 in 0...(dh.elementsCount)) {
            var var267: Bool;
            if (!dh.all[var130].out) {
                var item3: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item3 = dh.all[var130].item;
                var var145: LevelMap;
                if (self._level == null) {
                    var145 = null;
                } else {
                    var145 = self._level.map;
                }
                var aCx: Int;
                aCx = item3.a.cx;
                var var151: Int;
                var151 = item3.a.cy - 1;
                var var203: Bool;
                if (aCx >= 0 && aCx < var145.wid && var151 >= 0 && var151 < var145.hei) {
                    if (aCx >= 0 && aCx < var145.wid && var151 >= 0 && var151 < var145.hei) {
                        if (var145.collisions[aCx + var151 * var145.wid] & 8 != 0) {
                            if (var145.hasColl(aCx, var151 + 1)) {
                                var203 = ({ var probeY: Int = var151 - 1; aCx >= 0 && aCx < var145.wid && probeY >= 0 && probeY < var145.hei && var145.collisions[aCx + probeY * var145.wid] & 512 != 0; });
                            } else {
                                var203 = true;
                            }
                        } else {
                            var203 = false;
                        }
                    } else {
                        var203 = false;
                    }
                } else {
                    var203 = false;
                }
                if (!var203) {
                    var var37: LevelMap;
                    if (self._level == null) {
                        var37 = null;
                    } else {
                        var37 = self._level.map;
                    }
                    var bCx: Int;
                    bCx = item3.b.cx;
                    var var211: Int;
                    var211 = item3.b.cy - 1;
                    if (bCx >= 0 && bCx < var37.wid && var211 >= 0 && var211 < var37.hei) {
                        if (bCx >= 0 && bCx < var37.wid && var211 >= 0 && var211 < var37.hei) {
                            if (var37.collisions[bCx + var211 * var37.wid] & 8 != 0) {
                                if (var37.hasColl(bCx, var211 + 1)) {
                                    var267 = ({ var probeY: Int = var211 - 1; bCx >= 0 && bCx < var37.wid && probeY >= 0 && probeY < var37.hei && var37.collisions[bCx + probeY * var37.wid] & 512 != 0; });
                                } else {
                                    var267 = true;
                                }
                            } else {
                                var267 = false;
                            }
                        } else {
                            var267 = false;
                        }
                    } else {
                        var267 = false;
                    }
                } else {
                    var267 = true;
                }
            } else {
                var267 = false;
            }
            if (var267) {
                dh.all[var130].out = true;
            }
        }
        for (var282 in 0...(dh.elementsCount)) {
            var var306: Bool;
            if (!dh.all[var282].out) {
                var item4: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item4 = dh.all[var282].item;
                var var300: Int;
                var300 = item4.a.cx - item4.b.cx;
                if (self._infos == null) {
                    var row: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(self.type);
                    self._infos = row;
                }
                var306 = (var300 < 0 ? -var300 : var300) > cast(self._infos.props.range, Float);
            } else {
                var306 = false;
            }
            if (var306) {
                dh.all[var282].out = true;
            }
        }
        for (var315 in 0...(dh.elementsCount)) {
            var var693: Bool;
            if (!dh.all[var315].out) {
                var item5: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item5 = dh.all[var315].item;
                var var330: LevelMap;
                if (self._level == null) {
                    var330 = null;
                } else {
                    var330 = self._level.map;
                }
                var var335: Int;
                var335 = item5.a.cx - 1;
                var var339: Int;
                var339 = item5.a.cy - 1;
                var var416: Bool;
                if (var335 >= 0 && var335 < var330.wid && var339 >= 0 && var339 < var330.hei) {
                    if (var330.hasCollEq(var335, var339, 225, 1)) {
                        var var414: Bool;
                        if (var335 >= 0 && var335 < var330.wid && var339 >= 0 && var339 < var330.hei) {
                            if (var330.collisions[var335 + var339 * var330.wid] & 8 != 0) {
                                if (var330.hasColl(var335, var339 + 1)) {
                                    var414 = ({ var probeY: Int = var339 - 1; var335 >= 0 && var335 < var330.wid && probeY >= 0 && probeY < var330.hei && var330.collisions[var335 + probeY * var330.wid] & 512 != 0; });
                                } else {
                                    var414 = true;
                                }
                            } else {
                                var414 = false;
                            }
                        } else {
                            var414 = false;
                        }
                        var416 = !var414;
                    } else {
                        var416 = false;
                    }
                } else {
                    var416 = false;
                }
                var var509: Bool;
                if (var416) {
                    var var420: LevelMap;
                    if (self._level == null) {
                        var420 = null;
                    } else {
                        var420 = self._level.map;
                    }
                    var var425: Int;
                    var425 = item5.a.cx + 1;
                    var var429: Int;
                    var429 = item5.a.cy - 1;
                    var var505: Bool;
                    if (var425 >= 0 && var425 < var420.wid && var429 >= 0 && var429 < var420.hei) {
                        if (var420.hasCollEq(var425, var429, 225, 1)) {
                            var var504: Bool;
                            if (var425 >= 0 && var425 < var420.wid && var429 >= 0 && var429 < var420.hei) {
                                if (var420.collisions[var425 + var429 * var420.wid] & 8 != 0) {
                                    if (var420.hasColl(var425, var429 + 1)) {
                                        var504 = ({ var probeY: Int = var429 - 1; var425 >= 0 && var425 < var420.wid && probeY >= 0 && probeY < var420.hei && var420.collisions[var425 + probeY * var420.wid] & 512 != 0; });
                                    } else {
                                        var504 = true;
                                    }
                                } else {
                                    var504 = false;
                                }
                            } else {
                                var504 = false;
                            }
                            var505 = !var504;
                        } else {
                            var505 = false;
                        }
                    } else {
                        var505 = false;
                    }
                    var509 = !var505;
                } else {
                    var509 = true;
                }
                var var601: Bool;
                if (!var509) {
                    var var512: LevelMap;
                    if (self._level == null) {
                        var512 = null;
                    } else {
                        var512 = self._level.map;
                    }
                    var var517: Int;
                    var517 = item5.b.cx - 1;
                    var var521: Int;
                    var521 = item5.b.cy - 1;
                    var var597: Bool;
                    if (var517 >= 0 && var517 < var512.wid && var521 >= 0 && var521 < var512.hei) {
                        if (var512.hasCollEq(var517, var521, 225, 1)) {
                            var var596: Bool;
                            if (var517 >= 0 && var517 < var512.wid && var521 >= 0 && var521 < var512.hei) {
                                if (var512.collisions[var517 + var521 * var512.wid] & 8 != 0) {
                                    if (var512.hasColl(var517, var521 + 1)) {
                                        var596 = ({ var probeY: Int = var521 - 1; var517 >= 0 && var517 < var512.wid && probeY >= 0 && probeY < var512.hei && var512.collisions[var517 + probeY * var512.wid] & 512 != 0; });
                                    } else {
                                        var596 = true;
                                    }
                                } else {
                                    var596 = false;
                                }
                            } else {
                                var596 = false;
                            }
                            var597 = !var596;
                        } else {
                            var597 = false;
                        }
                    } else {
                        var597 = false;
                    }
                    var601 = !var597;
                } else {
                    var601 = true;
                }
                if (!var601) {
                    var var604: LevelMap;
                    if (self._level == null) {
                        var604 = null;
                    } else {
                        var604 = self._level.map;
                    }
                    var var609: Int;
                    var609 = item5.b.cx + 1;
                    var var613: Int;
                    var613 = item5.b.cy - 1;
                    var var689: Bool;
                    if (var609 >= 0 && var609 < var604.wid && var613 >= 0 && var613 < var604.hei) {
                        if (var604.hasCollEq(var609, var613, 225, 1)) {
                            var var688: Bool;
                            if (var609 >= 0 && var609 < var604.wid && var613 >= 0 && var613 < var604.hei) {
                                if (var604.collisions[var609 + var613 * var604.wid] & 8 != 0) {
                                    if (var604.hasColl(var609, var613 + 1)) {
                                        var688 = ({ var probeY: Int = var613 - 1; var609 >= 0 && var609 < var604.wid && probeY >= 0 && probeY < var604.hei && var604.collisions[var609 + probeY * var604.wid] & 512 != 0; });
                                    } else {
                                        var688 = true;
                                    }
                                } else {
                                    var688 = false;
                                }
                            } else {
                                var688 = false;
                            }
                            var689 = !var688;
                        } else {
                            var689 = false;
                        }
                    } else {
                        var689 = false;
                    }
                    var693 = !var689;
                } else {
                    var693 = true;
                }
            } else {
                var693 = false;
            }
            if (var693) {
                dh.all[var315].out = true;
            }
        }
        for (var704 in 0...(dh.elementsCount)) {
            if (!dh.all[var704].out) {
                var item6: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item6 = dh.all[var704].item;
                var var722: Int;
                var722 = item6.a.cx - item6.b.cx;
                var var725: tool.DecisionHelper.DecisionElement<Dynamic>;
                var725 = dh.all[var704];
                var725.score += (var722 < 0 ? -var722 : var722);
            }
        }
        for (var735 in 0...(dh.elementsCount)) {
            if (!dh.all[var735].out) {
                var item7: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item7 = dh.all[var735].item;
                var var753: Int;
                var753 = item7.a.cy - item7.b.cy;
                var var756: tool.DecisionHelper.DecisionElement<Dynamic>;
                var756 = dh.all[var735];
                var756.score += -(var753 < 0 ? -var753 : var753);
            }
        }
        var positions: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; } = dh.getBest();
        var var781: Int;
        if (positions != null && positions.a.cx != positions.b.cx) {
            this.setPosCase(positions.a.cx, positions.a.cy, null, null);
            var var780: Float = positions.b.cx - positions.a.cx;
            var781 = (var780 > 0.0 ? 1 : (var780 < 0.0 ? -1 : 0));
            var var784: Int = (var781 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var784) {
                this.onDirChange(var784);
            }
            this.dir = var784;
            this.hasGravity = false;
            this.sprYOffset = 60.0;
            this.setAffectS(63, 99999.0);
            this.friend.setPosCase(positions.b.cx, positions.b.cy, null, null);
            var friend2: en.mob.Fugitive = this.friend;
            var var802: Int = (-this.dir >= 0 ? 1 : -1);
            if (friend2.onDirChange != null && friend2.dir != var802) {
                friend2.onDirChange(var802);
            }
            friend2.dir = var802;
            var friend3: en.mob.Fugitive = this.friend;
            friend3.hasGravity = false;
            friend3.sprYOffset = 60.0;
            friend3.setAffectS(63, 99999.0);
            return true;
        }
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Fugitive.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Fugitive0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("hide", 15, null, () -> !this.hasGravity);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
            var grounded: Bool;
            var var71: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            if (!grounded) {
                var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            } else {
                return false;
            }
            return !var71;
        });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
            var grounded: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            if (grounded) {
                return this.cd.fastCheck.exists(65011712);
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("chargeLoad", "charge", "chargeLoadCharge", 1.5, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("hide", "fall", "hideFall", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk", "idleLoadAtk", null, null, null);
        this.sprScaleX = this.sprScaleY = 1.0 + Math.random() * 0.10000000000000009;
        var var122: Null<Int> = 0;
        var var124: Null<Float> = 0.5;
        var var126: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object<Dynamic> = null;
        if (var126 == null) {
            var126 = 0.0;
        }
        if (var124 == null) {
            var124 = 0.0;
        }
        if (var122 == null) {
            var122 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxFugitiveCharge", var122);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var124, Float);
        pivot2.centerFactorY = cast(var126, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.chargeFx = hSprite;
        this.chargeFx.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.chargeFx, Const.DP_ROOM_MAIN_FX);
        this.chargeFx.set_visible(false);
        var chargeFx2: HSprite = this.chargeFx;
        var var148: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        chargeFx2.posChanged = true;
        chargeFx2.scaleX = var148;
        chargeFx2.posChanged = true;
        chargeFx2.scaleY = var148;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        
        
        this.chargeHit = new tool.Area(((cast(inf.props.range, Int) : Int) * 24), (cast(inf.props.height, Float) * 24.0));
        this.chargeHit.setRelativePos(this, cast(inf.props.range, Int) * 0.5 * 24.0, 0.0);
        this.charged = false;
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.canUse = () -> !this.charged;
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        this.charged = true;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
                if (this.get_pf() == null) {
                    return;
                }
                var var5: ((Int, Int) -> Int) = (this.dir > 0 ? MLib.min : MLib.max);
                var var47: Int = Std.int(this.cx + cast(inf.props.distance, Float) * this.dir);
                var pf: Platform = this.get_pf();
                this.destX = var5(var47, (this.dir == -1 ? pf.left : pf.left + pf.wid - 1));
                this.cd._setF(134217728, 99999.0 * this.cd.baseFps, false);
                var loop2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                atk.playReleaseSfx(null, () -> this.cd.fastCheck.exists(134217728));
                this.delayer.addS(null, function() {
                this.move.goto(this.destX, this.cy);
                this.chargeFx.set_visible(true);
                this.chargeFx.get_anim().play("fxFugitiveCharge", null, null).loop(null);
                var anim: AnimManager = this.chargeFx.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = 0.5;
                }
            }, cast(inf.props.delay, Float));
        };
        atk.dynOnInterrupt = function(_arg): Void { this.onChargeEnd(); };
        this.chargeInfo = inf;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("thrust");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 1.0, null, null, null);
        atk1.canUse = () -> !this.cd.fastCheck.exists(134217728);
        atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        this._level.fx.playEnmAnim("fxFugitiveAtk/fxFugitiveAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        return;
    };
        atk1.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        };
    }

    public function onChargeEnd(): Void {
        this.spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(134217728);
        this.delayer.cancelEverything();
        if (this.chargeFx != null) {
            var chargeFx2: HSprite = this.chargeFx;
            if (chargeFx2 != null && chargeFx2.parent != null) {
                chargeFx2.parent.removeChild(chargeFx2);
            }
            this.chargeFx = null;
        }
    }

    public override function behaviourAi(): Void {
        if (!this.cd.fastCheck.exists(134217728)) {
            super.behaviourAi();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.hasGravity) {
            this.hei = 48.0;
        }
        if (this.cd.fastCheck.exists(134217728)) {
            var var50: Bool = (!super.isUnconscious() && !super.moveBlocked() && this.dir <= 0 ? this.cx <= this.destX : this.cx >= this.destX);
            if (var50) {
                this.onChargeEnd();
                return;
            }
            this._level.fx.tailLine(this, 15902208, 0.7, 3.0, null);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var55: tool.Team;
                var55 = this._team;
                e = var55.opponentsIterator.reset(var55);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var67: Bool;
                if (e1.life > 0 && !e1.destroyed && this.chargeFx != null && this.chargeFx.visible) {
                    var chargeHit2: tool.Area;
                    chargeHit2 = this.chargeHit;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (chargeHit2.isCircle) {
                                var var70: Float;
                                if (chargeHit2.relativeTo == null) {
                                    var70 = chargeHit2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = chargeHit2.relativeTo;
                                    var70 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                var var27: Bool;
                                if (var70 >= (e1.cx + e1.xr) * 24.0 - e1.radius - chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var98: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var98 = chargeHit2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = chargeHit2.relativeTo;
                                        var98 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                    }
                                    var27 = var98 < (e1.cx + e1.xr) * 24.0 + e1.radius + chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var27 = false;
                                }
                                var var31: Bool;
                                if (var27) {
                                    var var129: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var129 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = chargeHit2.relativeTo;
                                            var129 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = chargeHit2.relativeTo;
                                            var129 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var31 = var129 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var31 = false;
                                }
                                if (var31) {
                                    var var186: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var186 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = chargeHit2.relativeTo;
                                            var186 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = chargeHit2.relativeTo;
                                            var186 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var67 = var186 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var var248: Float;
                                if (chargeHit2.relativeTo == null) {
                                    var248 = chargeHit2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = chargeHit2.relativeTo;
                                    var248 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                var var299: Bool;
                                if (var248 >= (e1.cx + e1.xr) * 24.0 - e1.radius - chargeHit2.widPx * 0.5) {
                                    var var274: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var274 = chargeHit2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = chargeHit2.relativeTo;
                                        var274 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                    }
                                    var299 = var274 < (e1.cx + e1.xr) * 24.0 + e1.radius + chargeHit2.widPx * 0.5;
                                } else {
                                    var299 = false;
                                }
                                var var354: Bool;
                                if (var299) {
                                    var var301: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var301 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = chargeHit2.relativeTo;
                                            var301 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = chargeHit2.relativeTo;
                                            var301 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var354 = var301 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - chargeHit2.heiPx * 0.5;
                                } else {
                                    var354 = false;
                                }
                                if (var354) {
                                    var var356: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var356 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = chargeHit2.relativeTo;
                                            var356 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = chargeHit2.relativeTo;
                                            var356 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var67 = var356 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + chargeHit2.heiPx * 0.5;
                                } else {
                                    var67 = false;
                                }
                            }
                        } else {
                            if (chargeHit2.isCircle) {
                                var var414: Float;
                                if (chargeHit2.relativeTo == null) {
                                    var414 = chargeHit2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = chargeHit2.relativeTo;
                                    var414 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                var var430: Float;
                                if (chargeHit2.relativeTo == null) {
                                    var430 = chargeHit2.y;
                                } else {
                                    if (chargeHit2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = chargeHit2.relativeTo;
                                        var430 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = chargeHit2.relativeTo;
                                        var430 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + chargeHit2.y;
                                    }
                                }
                                var var472: Float;
                                var472 = (e1.cx + e1.xr) * 24.0;
                                var var482: Float;
                                var482 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var67 = (var414 - var472) * (var414 - var472) + (var430 - var482) * (var430 - var482) <= (chargeHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (chargeHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var510: Float;
                                if (chargeHit2.relativeTo == null) {
                                    var510 = chargeHit2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = chargeHit2.relativeTo;
                                    var510 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                var var568: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= var510 - chargeHit2.widPx * 0.5 - e1.radius * 0.75) {
                                    var var540: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var540 = chargeHit2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = chargeHit2.relativeTo;
                                        var540 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                    }
                                    var568 = (e1.cx + e1.xr) * 24.0 < var540 + chargeHit2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var568 = false;
                                }
                                var var626: Bool;
                                if (var568) {
                                    var var571: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var571 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = chargeHit2.relativeTo;
                                            var571 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = chargeHit2.relativeTo;
                                            var571 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var626 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var571 - chargeHit2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var626 = false;
                                }
                                if (var626) {
                                    var var629: Float;
                                    if (chargeHit2.relativeTo == null) {
                                        var629 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = chargeHit2.relativeTo;
                                            var629 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = chargeHit2.relativeTo;
                                            var629 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var67 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var629 + chargeHit2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var67 = false;
                                }
                            }
                        }
                    } else {
                        var67 = false;
                    }
                } else {
                    var67 = false;
                }
                var var716: Bool;
                if (var67) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var var691: Int;
                    var691 = 1958739968 | (e1.__uid & 2097151);
                    var cdBaseFps: Float;
                    cdBaseFps = this.cd.baseFps;
                    var var695: Bool;
                    if (cd2.fastCheck.exists(var691)) {
                        var695 = true;
                    } else {
                        cd2._setF(var691, cdBaseFps, false);
                        var695 = false;
                    }
                    var716 = !var695;
                } else {
                    var716 = false;
                }
                if (var716 && !super.moveBlocked()) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, this.chargeInfo.power, null, e1);
                    if (a.isSuccess()) {
                        this.onChargeEnd();
                        e1.bump(this.dir * 0.6, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            this.onChargeEnd();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var6: Float;
        if (!this.cd.fastCheck.exists(134217728)) {
            var6 = (this.aTarget != null ? 1.8 : 1.0);
            this.spr.get_anim().setStateAnimSpeed("walk", var6);
            if (this.chargeFx != null && this.chargeFx.visible) {
                var chargeFx2: HSprite;
                chargeFx2 = this.chargeFx;
                if (chargeFx2 != null && chargeFx2.parent != null) {
                    chargeFx2.parent.removeChild(chargeFx2);
                }
                this.chargeFx = null;
            }
        }
        if (this.chargeFx != null && this.chargeFx.visible) {
            var chargeFx3: HSprite = this.chargeFx;
            chargeFx3.posChanged = true;
            var6 = this.sprScaleX * this.dir;
            chargeFx3.scaleX = var6;
            var chargeFx4: HSprite = this.chargeFx;
            chargeFx4.posChanged = true;
            if (this.spr != null) {
                var6 = this.spr.x;
            } else {
                var6 = (this.cx + this.xr) * 24.0;
            }
            chargeFx4.x = var6;
            var chargeFx5: HSprite = this.chargeFx;
            chargeFx5.posChanged = true;
            if (this.spr != null) {
                var6 = this.spr.y;
            } else {
                var6 = (this.cy + this.yr) * 24.0;
            }
            chargeFx5.y = var6;
        }
        var6 = this.sprYOffset;
        if (var6 > 0.0) {
            if (this.spr != null) {
                var6 = this.spr.y;
            } else {
                var6 = (this.cy + this.yr) * 24.0;
            }
            var delta: Float = var6 - (this.lastHiddenSprY - this.sprYOffset);
            if (this.hasGravity) {
                var var68: Int;
                var68 = Math.round(Math.max(0.0, this.sprYOffset - delta));
                this.sprYOffset = var68;
            }
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.y = this.spr.y + this.sprYOffset;
            this.lastHiddenSprY = this.spr.y;
        }
        var var17: Bool;
        if (this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var6 = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1688207360)) {
                var17 = true;
            } else {
                cd2._setF(1688207360, var6, false);
                var17 = false;
            }
        } else {
            var17 = false;
        }
        if (var17) {
            tool.OnionSkin.fromEntity(this, null, 15902208, 0.1);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.chargeFx != null) {
            var chargeFx2: HSprite = this.chargeFx;
            if (chargeFx2 != null && chargeFx2.parent != null) {
                chargeFx2.parent.removeChild(chargeFx2);
            }
            this.chargeFx = null;
        }
    }

    public override function canUseAggressiveTeleport(): Bool {
        if (!this.cd.fastCheck.exists(134217728) && this.hasGravity) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul = super.getMoveSpeedMul();
        var multiplier: Null<Float> = if (this.cd != null && this.cd.fastCheck.exists(134217728)) {
            this.chargeInfo != null ? this.chargeInfo.props.speed : (cast 1 : Null<Float>);
        } else {
            var speed: Float = this.aTarget != null ? 1.8 : 1.0;
            speed;
        };
        return moveSpeedMul * cast(multiplier, Float);
    }

    public override function inDetectArea(e: Entity): Bool {
        var x: Int = (this.friend != null ? Std.int(this.cx + (this.friend.cx - this.cx) / 2.0) : this.cx);
        var var12: Bool;
        if (!this.hasGravity && e.cx >= x - 2 && x + 2 >= e.cx && this.cy < e.cy) {
            var cy2: Int = this.cy;
            var var31: Int = e.cy - this.cy;
            var var13: LevelMap = (this._level == null ? null : this._level.map);
            var12 = var31 <= var13.getGroundY(this.cx, cy2) - cy2;
        } else {
            var12 = false;
        }
        if (var12 && e.canBeDetected()) {
            this.dropDown();
            return true;
        }
        return super.inDetectArea(e);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (!this.charged && this.aTarget != null) {
            super.lookAt(this.aTarget);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.dropDown();
    }

    public function dropDown(): Void {
        this.hasGravity = true;
        this.hei = 48.0;
        var var9: Bool;
        if (this.friend != null) {
            var friend2: en.mob.Fugitive = this.friend;
            var9 = friend2.life > 0 && !friend2.destroyed;
        } else {
            var9 = false;
        }
        if (var9 && !this.friend.hasGravity) {
            this.friend.hasGravity = true;
            this.friend.hei = 48.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Fugitive.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Fugitive.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.charged ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var destX2: Int = this.destX;
        if (destX2 >= 0 && destX2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = destX2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), destX2);
            @:privateAccess out5.pos += 4;
        }
        __ctx.addKnownRef(this.friend);
        var sprYOffset2: Float = this.sprYOffset;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), sprYOffset2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, sprYOffset2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("charged");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("destX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("friend");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Fugitive"));
        schema.fieldsNames.push("sprYOffset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Fugitive.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastHiddenSprY = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.charged = __ctx.input.get(__ctx.inPos++) != 0;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.destX = var20;
        this.friend = (cast __ctx.getRef(en.mob.Fugitive, en.mob.Fugitive.__clid) : en.mob.Fugitive);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.sprYOffset = float;
    }

    public static function __anon_27954(inf: __ClosureCtx_13044): Void {
        if ((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).get_pf() == null) {
            return;
        }
        var var5: ((Int, Int) -> Int) = ((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).dir > 0 ? MLib.min : MLib.max);
        var var47: Int = Std.int((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cx + cast((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).props.distance, Float) * (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).dir);
        var pf: Platform = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).get_pf();
        var var50: en.mob.Fugitive = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; });
        var dir2: Int = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).dir;
        var var51: Int = (dir2 == -1 ? pf.left : pf.left + pf.wid - 1);
        var50.destX = var5(var47, var51);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cd;
        cd2._setF(134217728, 99999.0 * (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cd.baseFps, false);
        var loop2: AnimManager = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).execAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, __param, _): __param; }).playReleaseSfx(null, () -> (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(134217728), false, 0.0, null);
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).move.goto((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).destX, (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cy);
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).chargeFx.set_visible(true);
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).chargeFx.get_anim().play("fxFugitiveCharge", null, null).loop(null);
        var anim: AnimManager = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).chargeFx.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.5;
        }
    }, cast((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).props.delay, Float));
    }
}
