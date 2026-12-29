// This file has been completely decompiled.
package tool.weap;

import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_23091 {
    Ctx(arg0: Entity, arg1: en.Mob, arg2: tool.weap.Scissor);
}

class Scissor extends tool.Cooldown.Weapon {
    public var delayer: Delayer;
    public var mobDead: Bool;
    public var lastRndFrame: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.lastRndFrame = -1;
        this.mobDead = false;
        super(o, i);
        this.delayer = new Delayer(60.0);
    }

    public override function onExecute(): Bool {
        var e1: Entity;
        super.onExecute();
        var anyHit: Bool = false;
        this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        if (super.get_cycle() == 0) {
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.stoneExplosion((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 4 * 24, (owner2.cy + owner2.yr) * 24.0, 7.199999999999999, 4940167, false, 15);
        }
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var var66: tool.Team = owner4._team;
            e = var66.opponentsIterator.reset(var66);
        }
            while (e.hasNext()) {
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    this.hitFromWeapon(e1);
                    anyHit = true;
                }
            }
        if (this.mobDead) {
            var hitEnm: Int = 0;
            var owner5: en.Hero = this.owner;
            if (owner5._team == null) {
                e = null;
            } else {
                var var76: tool.Team;
                var76 = owner5._team;
                e = var76.opponentsIterator.reset(var76);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (!Std.is(e1, en.Mob)) {
                    continue;
                }
                var eMob: en.Mob;
                eMob = (cast e1 : en.Mob);
                if (super.canHit(e1, null) && e1.life > 0) {
                    this.delayer.addS(null, function(): Void {
                            if (this.item.hasAffix("Cutcutcut")) {
                                this.owner.addKillCount(null);
                                this.owner.addKillCount(null);
                            }
                            e1._level.freezeEntities(cast(this.itemInf.props.duration, Float) * 1.3, null, [en.Hero, en.SlicePart], true);
                            e1._level.freezeEntities(cast(this.itemInf.props.duration, Float) * 0.6, [en.SlicePart], null, true);
                            this.owner.setAffectS(28, cast(this.itemInf.props.duration, Float) * 1.3);
                            this.setRandomFrame();
                            var owner2: en.Hero = this.owner;
                            var ownerSpr: HSprite = this.owner.spr;
                                                        var var38: h2d.col.IPoint;
                            if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null && ownerSpr.frameData != null) {
                                var frameData2: FrameData = ownerSpr.frameData;
                                ownerSpr.rawTile.setPosition(frameData2.x, frameData2.y);
                                ownerSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
                                var var25: Float = frameData2.realX;
                                var var27: Float = frameData2.realY;
                                var realWid2: Float = frameData2.realWid;
                                var realHei2: Float = frameData2.realHei;
                                var38 = new h2d.col.IPoint();
                                var pivot2: SpritePivot = ownerSpr.pivot;
                                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                                    var38.x = -Std.int(ownerSpr.pivot.coordX + var25);
                                    var38.y = -Std.int(ownerSpr.pivot.coordY + var27);
                                } else {
                                    var owner4002 = ownerSpr.pivot;
                                    if (!owner4002.isUndefined && owner4002.usingFactor) {
                                        var38.x = -Std.int(realWid2 * ownerSpr.pivot.centerFactorX + var25);
                                        var38.y = -Std.int(realHei2 * ownerSpr.pivot.centerFactorY + var27);
                                    }
                                }
                            } else {
                                var var25: Float = ownerSpr.rawTile.width;
                                var var27: Float = ownerSpr.rawTile.height;
                                var38 = new h2d.col.IPoint();
                                var pivot3: SpritePivot = ownerSpr.pivot;
                                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                                    var38.x = -Std.int(ownerSpr.pivot.coordX);
                                    var38.y = -Std.int(ownerSpr.pivot.coordY);
                                } else {
                                    var pv1 = ownerSpr.pivot;
                                    if (!pv1.isUndefined && pv1.usingFactor) {
                                        var38.x = -Std.int(var25 * ownerSpr.pivot.centerFactorX);
                                        var38.y = -Std.int(var27 * ownerSpr.pivot.centerFactorY);
                                    }
                                }
                            }
                            ownerSpr.rawTile.dx = var38.x;
                            ownerSpr.rawTile.dy = var38.y;
                            var clone2: h2d.Tile = ownerSpr.rawTile.clone();
                            var var48: Null<Int> = 16777215;
                                                        var o: tool.OnionSkin = tool.OnionSkin.fromEntity(owner2, clone2, var48, cast 1, cast(this.itemInf.props.duration, Float) * 1.3, false, true, 0.6);
                            this.owner.lockControlsS(cast(this.itemInf.props.duration, Float) * 1.2);
                            this.owner._level.fx.scissorKillAnnounce((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5, 1);
                            this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/scissors_Combo.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                            this.delayer.addS(null, function() {
                            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                            var var12: Bool;
                            var var19: Null<Float>;
                            var var20: Null<Float>;
                            if (eMob._infos == null) {
                                var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(eMob.type);
                                eMob._infos = get2;
                            }
                            var realWid2: Int = eMob._infos.genTags & 1 << 2;
                            if (realWid2 == 0) {
                                if (eMob._infos == null) {
                                    get3 = Data.mob.byId.get(eMob.type);
                                    eMob._infos = get3;
                                }
                                var12 = eMob._infos.group == 4;
                            } else {
                                var12 = true;
                            }
                            if (var12) {
                                var atk: tool.atk.AttackData = this.createAttack(true);
                                (cast (e1) : en.Mob).useBodyParts = false;
                                tool.atk.AttackUtils.hit(atk, e1);
                                var life2: Int = e1.life;
                                if (life2 <= 0) {
                                    this.createSlice(e1);
                                    var19 = 0.03;
                                    var20 = 0.05;
                                    if (var20 == null) {
                                        var20 = 0.1;
                                    }
                                    if (var19 == null) {
                                        var19 = 0.35;
                                    }
                                    this.owner._level.fx.customMask(16777215, cast(var19, Float), 0.04, cast(var20, Float), cast(var20, Float) * 1.5, null);
                                }
                                (cast (e1) : en.Mob).useBodyParts = true;
                            } else {
                                (cast (e1) : en.Mob).useBodyParts = false;
                                e1.kill();
                                this.createSlice(e1);
                                var var78: Null<Float> = 0.03;
                                var var80: Null<Float> = 0.05;
                                if (var80 == null) {
                                    var80 = 0.1;
                                }
                                if (var78 == null) {
                                    var78 = 0.35;
                                }
                                this.owner._level.fx.customMask(16777215, cast(var78, Float), 0.04, cast(var80, Float), cast(var80, Float) * 1.5, null);
                            }
                        }, cast(this.itemInf.props.duration, Float));
                    }, cast(this.itemInf.props.duration, Float) * hitEnm);
                    hitEnm++;
                }
            }
            this.mobDead = false;
        }
        return anyHit;
    }

    public function setRandomFrame(): Void {
        {
        var anim: AnimManager = this.owner.spr.get_anim();
        anim.play("scissorsAtkC", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 1.0;
        }
        }
        this.owner.spr.get_anim().suspendForF(60.0 * (cast(this.itemInf.props.duration, Float) * 1.2));
        {
        var ownerSpr: HSprite = this.owner.spr;
        var rtVisualChooser17:Int->Int = null;
        if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null) {
            var rtVisualLibrary17:SpriteLib = null;
            var groupName2: String = ownerSpr.groupName;
            var var25: ((Int) -> Int) = (rtVisualChooser17 == null ? Std.random : rtVisualChooser17);
            var lib2: SpriteLib = ownerSpr.lib;
            var rtVisualFirst17:Int = 0;
            if (groupName2 == null || rtVisualFirst17 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= rtVisualFirst17) {
                throw "Unknown group " + groupName2;
            }
            var var75: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2));
            var var80: Int = (var25 == null ? Std.random : var25)(var75.frames.length);
            if (rtVisualLibrary17 != null) {
                if (rtVisualLibrary17.pages == null || rtVisualLibrary17.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName2 == null) {
                    ownerSpr.groupName = null;
                    ownerSpr.group = null;
                    ownerSpr.frameData = null;
                }
                if (ownerSpr.allocated && ownerSpr.lib != null) {
                    ownerSpr.lib.removeChild(ownerSpr);
                }
                ownerSpr.lib = rtVisualLibrary17;
                if (ownerSpr.allocated) {
                    ownerSpr.lib.addChild(ownerSpr);
                }
                if (ownerSpr.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = ownerSpr.pivot;
                    pivot2.centerFactorX = ownerSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = ownerSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName2 != null && groupName2 != ownerSpr.groupName) {
                ownerSpr.groupName = groupName2;
            }
            if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null) {
                var lib4: SpriteLib;
                lib4 = ownerSpr.lib;
                var groupName3: String;
                groupName3 = ownerSpr.groupName;
                var var104: LibGroup = (groupName3 == null ? lib4.currentGroup : lib4.groups.get(groupName3));
                ownerSpr.group = var104;
                var lib3: SpriteLib;
                lib3 = ownerSpr.lib;
                var groupName4: String;
                groupName4 = ownerSpr.groupName;
                var var108: LibGroup = (groupName4 == null ? lib3.currentGroup : lib3.groups.get(groupName4));
                var var111: FrameData = (var108 == null ? null : var108.frames[var80]);
                ownerSpr.frameData = var111;
                if (ownerSpr.frameData == null) {
                    throw 'Unknown frame: ${ownerSpr.groupName}($var80)';
                }
                if (ownerSpr.rawTile == null) {
                    ownerSpr.rawTile = ownerSpr.lib.pages[ownerSpr.frameData.page].clone();
                } else {
                    ownerSpr.rawTile.setTexture(ownerSpr.lib.pages[ownerSpr.frameData.page].innerTex);
                }
                if (ownerSpr.lastPage != ownerSpr.frameData.page && ownerSpr.onPageChange != null) {
                    ownerSpr.onPageChange();
                }
                ownerSpr.lastPage = ownerSpr.frameData.page;
                ownerSpr.setFrame(var80);
            } else {
                ownerSpr.setEmptyTexture();
            }
        }
        }
        if (this.lastRndFrame == -1) {
            this.lastRndFrame = this.owner.spr.frame;
        } else {
            while (this.lastRndFrame == this.owner.spr.frame) {
                var ownerSpr2: HSprite;
                ownerSpr2 = this.owner.spr;
                var rtVisualChooser95: ((Int) -> Int) = null;
                if (!ownerSpr2.destroyed && ownerSpr2.lib != null && ownerSpr2.groupName != null) {
                    var rtVisualLibrary95: SpriteLib = null;
                    var groupName5: String;
                    groupName5 = ownerSpr2.groupName;
                                                            var var164: ((Int) -> Int) = (rtVisualChooser95 == null ? Std.random : rtVisualChooser95);
                    var lib5: SpriteLib;
                    lib5 = ownerSpr2.lib;
                    var rtVisualFirst95: Int = 0;
                    if (groupName5 == null || rtVisualFirst95 < 0 || !lib5.groups.exists(groupName5) || (lib5.groups.get(groupName5) : LibGroup).frames.length <= rtVisualFirst95) {
                        throw "Unknown group " + groupName5;
                    }
                    var var177: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                    var var183: Int;
                    var183 = (var164 == null ? Std.random : var164)(var177.frames.length);
                    if (rtVisualLibrary95 != null) {
                        if (rtVisualLibrary95.pages == null || rtVisualLibrary95.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (groupName5 == null) {
                            ownerSpr2.groupName = null;
                            ownerSpr2.group = null;
                            ownerSpr2.frameData = null;
                        }
                        if (ownerSpr2.allocated && ownerSpr2.lib != null) {
                            ownerSpr2.lib.removeChild(ownerSpr2);
                        }
                        ownerSpr2.lib = rtVisualLibrary95;
                        if (ownerSpr2.allocated) {
                            ownerSpr2.lib.addChild(ownerSpr2);
                        }
                        if (ownerSpr2.pivot.isUndefined) {
                            var pivot3: SpritePivot;
                            pivot3 = ownerSpr2.pivot;
                            pivot3.centerFactorX = ownerSpr2.lib.defaultCenterX;
                            pivot3.centerFactorY = ownerSpr2.lib.defaultCenterY;
                            pivot3.usingFactor = true;
                            pivot3.isUndefined = false;
                        }
                    }
                    if (groupName5 != null && groupName5 != ownerSpr2.groupName) {
                        ownerSpr2.groupName = groupName5;
                    }
                    if (!ownerSpr2.destroyed && ownerSpr2.lib != null && ownerSpr2.groupName != null) {
                        var lib6: SpriteLib;
                        lib6 = ownerSpr2.lib;
                        var groupName6: String;
                        groupName6 = ownerSpr2.groupName;
                        var var214: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                        ownerSpr2.group = var214;
                        var lib7: SpriteLib;
                        lib7 = ownerSpr2.lib;
                        var groupName7: String;
                        groupName7 = ownerSpr2.groupName;
                        var var219: LibGroup = (groupName7 == null ? lib7.currentGroup : lib7.groups.get(groupName7));
                        var var222: FrameData = (var219 == null ? null : var219.frames[var183]);
                        ownerSpr2.frameData = var222;
                        if (ownerSpr2.frameData == null) {
                            throw 'Unknown frame: ${ownerSpr2.groupName}($var183)';
                        }
                        if (ownerSpr2.rawTile == null) {
                            ownerSpr2.rawTile = ownerSpr2.lib.pages[ownerSpr2.frameData.page].clone();
                        } else {
                            ownerSpr2.rawTile.setTexture(ownerSpr2.lib.pages[ownerSpr2.frameData.page].innerTex);
                        }
                        if (ownerSpr2.lastPage != ownerSpr2.frameData.page && ownerSpr2.onPageChange != null) {
                            ownerSpr2.onPageChange();
                        }
                        ownerSpr2.lastPage = ownerSpr2.frameData.page;
                        ownerSpr2.setFrame(var183);
                    } else {
                        ownerSpr2.setEmptyTexture();
                    }
                }
            }
        }
        this.lastRndFrame = this.owner.spr.frame;
    }

    public function createAttack(critical: Bool = false): tool.atk.AttackData {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(7, true);
        atk.setTag(2, critical);
        return atk;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        if (Std.is(e, en.Mob)) {
            (cast e : en.Mob).useBodyParts = false;
        }
        var atk: tool.atk.AttackData = this.createAttack();
        tool.atk.AttackUtils.hit(atk, e);
        var var19: Bool;
        if (Std.is(e, en.Mob) && atk.isSuccess() && e.life <= 0 && !(cast e : en.Mob).isTrashMob()) {
            var var27: en.Mob = (cast e : en.Mob);
            if (var27._infos == null) {
                var27._infos = Data.mob.byId.get(var27.type);
            }
            var19 = var27._infos.genTags & (1 << (2 : UInt)) == 0;
        } else {
            var19 = false;
        }
        if (var19) {
            this.mobDead = true;
            this.createSlice(e);
        }
        if (Std.is(e, en.Mob)) {
            (cast e : en.Mob).useBodyParts = true;
        }
    }

    public function createSlice(e: Entity): Void {
        var slicedPart: Array<en.SlicePart> = tool.SliceSprite.slice(e, (null : Null<Int>), null);
        var var22: Float = Math.PI * 2.0;
        this.owner._level.viewport.bumpAng(Math.random() * var22, 0.3);
        this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        if (slicedPart.length > 0) {
            for (sp in slicedPart) {
                var owner2: en.Hero;
                owner2 = this.owner;
                sp.dx = 4 * ((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * (0.045 + Math.random() * 0.020000000000000004);
                sp.dy = -0.4;
            }
            var var18: en.SlicePart = slicedPart[0];
            var18.dy *= 2.7;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null && pr.Game.ME != null) {
            this.delayer.update(pr.Game.ME.tmod);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.delayer != null) {
            this.delayer.cancelEverything();
        }
    }

    public static function __anon_36253(e: __ClosureCtx_23091): Void {
        if ((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).item.hasAffix("Cutcutcut")) {
            (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner.addKillCount(null);
            (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner.addKillCount(null);
        }
        (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; })._level.freezeEntities(cast((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).itemInf.props.duration, Float) * 1.3, null, [en.Hero, en.SlicePart], true);
        (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; })._level.freezeEntities(cast((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).itemInf.props.duration, Float) * 0.6, [en.SlicePart], null, true);
        (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner.setAffectS(28, cast((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).itemInf.props.duration, Float) * 1.3);
        (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).setRandomFrame();
        var owner2: en.Hero = (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner;
        var ownerSpr: HSprite = (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner.spr;
        var var25: Float;
        var var27: Float;
        var var38: h2d.col.IPoint;
        if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null && ownerSpr.frameData != null) {
            var frameData2: FrameData = ownerSpr.frameData;
            ownerSpr.rawTile.setPosition(frameData2.x, frameData2.y);
            ownerSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
            var25 = frameData2.realX;
            var27 = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var38 = new h2d.col.IPoint();
            var pivot2: SpritePivot = ownerSpr.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                var38.x = -Std.int(ownerSpr.pivot.coordX + var25);
                var38.y = -Std.int(ownerSpr.pivot.coordY + var27);
            } else {
                if (!ownerSpr.pivot.isUndefined && ownerSpr.pivot.usingFactor) {
                    var38.x = -Std.int(realWid2 * ownerSpr.pivot.centerFactorX + var25);
                    var38.y = -Std.int(realHei2 * ownerSpr.pivot.centerFactorY + var27);
                }
            }
        } else {
            var25 = ownerSpr.rawTile.width;
            var27 = ownerSpr.rawTile.height;
            var38 = new h2d.col.IPoint();
            var pivot3: SpritePivot = ownerSpr.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var38.x = -Std.int(ownerSpr.pivot.coordX);
                var38.y = -Std.int(ownerSpr.pivot.coordY);
            } else {
                if (!ownerSpr.pivot.isUndefined && ownerSpr.pivot.usingFactor) {
                    var38.x = -Std.int(var25 * ownerSpr.pivot.centerFactorX);
                    var38.y = -Std.int(var27 * ownerSpr.pivot.centerFactorY);
                }
            }
        }
        ownerSpr.rawTile.dx = var38.x;
        ownerSpr.rawTile.dy = var38.y;
        var clone2: h2d.Tile = ownerSpr.rawTile.clone();
        var var48: Null<Int> = 16777215;
        var27 = cast((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).itemInf.props.duration, Float) * 1.3;
        var o: tool.OnionSkin = tool.OnionSkin.fromEntity(owner2, clone2, var48, cast 1, var27, false, true, 0.6);
        (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner.lockControlsS(cast((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).itemInf.props.duration, Float) * 1.2);
        (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner._level.fx.scissorKillAnnounce(((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).cx + (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).cy + (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).hei * 0.5, 1);
        (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/scissors_Combo.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var var12: Bool;
        var var19: Null<Float>;
        var var20: Null<Float>;
        if ((switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; }).type);
            (switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; })._infos = get2;
        }
        var realWid2: Int = (switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; })._infos.genTags & 1 << 2;
        if (realWid2 == 0) {
            if ((switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; })._infos == null) {
                get3 = Data.mob.byId.get((switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; }).type);
                (switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; })._infos = get3;
            }
            var12 = (switch (e) { case __ClosureCtx_23091.Ctx(_, __param, _): __param; })._infos.group == 4;
        } else {
            var12 = true;
        }
        if (var12) {
            var atk: tool.atk.AttackData = (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).createAttack(true);
            (cast ((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; })) : en.Mob).useBodyParts = false;
            tool.atk.AttackUtils.hit(atk, (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }));
            var life2: Int = (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).life;
            if (life2 <= 0) {
                (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).createSlice((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }));
                var19 = 0.03;
                var20 = 0.05;
                if (var20 == null) {
                    var20 = 0.1;
                }
                if (var19 == null) {
                    var19 = 0.35;
                }
                (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner._level.fx.customMask(16777215, cast(var19, Float), 0.04, cast(var20, Float), cast(var20, Float) * 1.5, null);
            }
            (cast ((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; })) : en.Mob).useBodyParts = true;
        } else {
            (cast ((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; })) : en.Mob).useBodyParts = false;
            (switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }).kill();
            (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).createSlice((switch (e) { case __ClosureCtx_23091.Ctx(__param, _, _): __param; }));
            var var78: Null<Float> = 0.03;
            var var80: Null<Float> = 0.05;
            if (var80 == null) {
                var80 = 0.1;
            }
            if (var78 == null) {
                var78 = 0.35;
            }
            (switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).owner._level.fx.customMask(16777215, cast(var78, Float), 0.04, cast(var80, Float), cast(var80, Float) * 1.5, null);
        }
    }, cast((switch (e) { case __ClosureCtx_23091.Ctx(_, _, __param): __param; }).itemInf.props.duration, Float));
    }
}
