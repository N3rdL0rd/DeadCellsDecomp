// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Mob as Pkg_level_LevelTypes_Mob;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.NormalMap;
import shader.Stone;
class ATStatue extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ATStatue);
    public static var __eclids: Array<Int> = [51765, 38538];

    public var lMob: Pkg_level_LevelTypes_Mob;
    public var cont: Float;
    public var brig: Float;
    public var isReleased: Bool;
    public var canBeReleased: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, lMob: Pkg_level_LevelTypes_Mob) {
        super(lvl, x, y);
        this.lMob = lMob;
        this.baseWeight = 0.0;
        this.brig = 3.0;
        this.cont = 1.25;
        this.canBeReleased = true;
        if ((cast Data.mob.byId.get(lMob.kind) : { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).genTags & 1 << (cast(1, Int)) != 0) {
            super.disableAllPhysics();
        }
        this.colLayer = 0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "destroy") {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var var70: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var70) {
            this.onDirChange(var70);
        }
        this.dir = var70;
        this.spr = Assets.getSprMob(this.lMob.kind, false);
        if (this.spr == null) {
            throw this.lMob.kind + " is not handled for ATStatue";
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var sprLib: SpriteLib = this.spr.lib;
        var rtFirstFrame = 0;
        if (rtFirstFrame >= 0 && sprLib.groups.exists("atkA") && (sprLib.groups.get("atkA") : LibGroup).frames.length > rtFirstFrame) {
            var spr2: HSprite = this.spr;
            var rtLibA:SpriteLib = null;
            var rtFrameA = 0;
            if (rtLibA != null) {
                if (rtLibA.pages == null || rtLibA.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = rtLibA;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if ("atkA" != spr2.groupName) {
                spr2.groupName = "atkA";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName2: String;
                groupName2 = spr2.groupName;
                var var114: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                spr2.group = var114;
                var lib2: SpriteLib;
                lib2 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var var118: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var var28: FrameData = (var118 == null ? null : var118.frames[rtFrameA]);
                spr2.frameData = var28;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($rtFrameA)';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(rtFrameA);
            } else {
                spr2.setEmptyTexture();
            }
        }
        var spr3: HSprite = this.spr;
        var rtRandom:Int->Int = Std.random;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
            var rtLibB:SpriteLib = null;
            var groupName4: String = spr3.groupName;
            var var39: ((Int) -> Int) = (rtRandom == null ? Std.random : rtRandom);
            var lib4: SpriteLib = spr3.lib;
            var rtFirstB = 0;
            if (groupName4 == null || rtFirstB < 0 || !lib4.groups.exists(groupName4) || (lib4.groups.get(groupName4) : LibGroup).frames.length <= rtFirstB) {
                throw "Unknown group " + groupName4;
            }
            var var162: LibGroup = (groupName4 == null ? lib4.currentGroup : lib4.groups.get(groupName4));
            var var5: Int = (var39 == null ? Std.random : var39)(var162.frames.length);
            if (rtLibB != null) {
                if (rtLibB.pages == null || rtLibB.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName4 == null) {
                    spr3.groupName = null;
                    spr3.group = null;
                    spr3.frameData = null;
                }
                if (spr3.allocated && spr3.lib != null) {
                    spr3.lib.removeChild(spr3);
                }
                spr3.lib = rtLibB;
                if (spr3.allocated) {
                    spr3.lib.addChild(spr3);
                }
                if (spr3.pivot.isUndefined) {
                    var pivot3: SpritePivot;
                    pivot3 = spr3.pivot;
                    pivot3.centerFactorX = spr3.lib.defaultCenterX;
                    pivot3.centerFactorY = spr3.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (groupName4 != null && groupName4 != spr3.groupName) {
                spr3.groupName = groupName4;
            }
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
                var lib5: SpriteLib;
                lib5 = spr3.lib;
                var groupName5: String;
                groupName5 = spr3.groupName;
                var var193: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                spr3.group = var193;
                var lib6: SpriteLib;
                lib6 = spr3.lib;
                var groupName6: String;
                groupName6 = spr3.groupName;
                var var198: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                var var201: FrameData = (var198 == null ? null : var198.frames[var5]);
                spr3.frameData = var201;
                if (spr3.frameData == null) {
                    throw 'Unknown frame: ${spr3.groupName}($var5)';
                }
                if (spr3.rawTile == null) {
                    spr3.rawTile = spr3.lib.pages[spr3.frameData.page].clone();
                } else {
                    spr3.rawTile.setTexture(spr3.lib.pages[spr3.frameData.page].innerTex);
                }
                if (spr3.lastPage != spr3.frameData.page && spr3.onPageChange != null) {
                    spr3.onPageChange();
                }
                spr3.lastPage = spr3.frameData.page;
                spr3.setFrame(var5);
            } else {
                spr3.setEmptyTexture();
            }
        }
        this.spr.get_anim().stopWithoutStateAnims(null, null);
        (cast this.spr.addShader(new Stone(this.cont, this.brig)) : Stone);
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_BACK);
        if (this.lMob.kind == "Shielder") {
            var sprPivot2: SpritePivot = this.spr.pivot;
            sprPivot2.centerFactorX = 0.5;
            sprPivot2.centerFactorY = 1.0;
            sprPivot2.usingFactor = true;
            sprPivot2.isUndefined = false;
        }
        this.nrmShader = (cast this.spr.getShader(NormalMap) : NormalMap);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        var spr4: HSprite = this.spr;
        var var59: h2d.col.IPoint;
        if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null && spr4.frameData != null) {
            var frameData2: FrameData = spr4.frameData;
            spr4.rawTile.setPosition(frameData2.x, frameData2.y);
            spr4.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var59 = new h2d.col.IPoint();
            var rtPivot = spr4.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                var59.x = -Std.int(spr4.pivot.coordX + realX2);
                var59.y = -Std.int(spr4.pivot.coordY + realY2);
            } else {
                var rtPivot = spr4.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    var59.x = -Std.int(realWid2 * spr4.pivot.centerFactorX + realX2);
                    var59.y = -Std.int(realHei2 * spr4.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr4.rawTile.width;
            var rawTileHeight: Float = spr4.rawTile.height;
            var59 = new h2d.col.IPoint();
            var rtPivot = spr4.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                var59.x = -Std.int(spr4.pivot.coordX);
                var59.y = -Std.int(spr4.pivot.coordY);
            } else {
                var rtPivot = spr4.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    var59.x = -Std.int(rawTileWidth * spr4.pivot.centerFactorX);
                    var59.y = -Std.int(rawTileHeight * spr4.pivot.centerFactorY);
                }
            }
        }
        spr4.rawTile.dx = var59.x;
        spr4.rawTile.dy = var59.y;
        this.hei = spr4.rawTile.height;
        var spr5: HSprite = this.spr;
        var var359: h2d.col.IPoint;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var359 = new h2d.col.IPoint();
            var rtPivot = spr5.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                var359.x = -Std.int(spr5.pivot.coordX + realX3);
                var359.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                var rtPivot = spr5.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    var359.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    var359.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr5.rawTile.width;
            var rawTileHeight2: Float = spr5.rawTile.height;
            var359 = new h2d.col.IPoint();
            var rtPivot = spr5.pivot;
            if (!rtPivot.isUndefined && !rtPivot.usingFactor) {
                var359.x = -Std.int(spr5.pivot.coordX);
                var359.y = -Std.int(spr5.pivot.coordY);
            } else {
                var rtPivot = spr5.pivot;
                if (!rtPivot.isUndefined && rtPivot.usingFactor) {
                    var359.x = -Std.int(rawTileWidth2 * spr5.pivot.centerFactorX);
                    var359.y = -Std.int(rawTileHeight2 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = var359.x;
        spr5.rawTile.dy = var359.y;
        this.radius = spr5.rawTile.width >> 1;
    }

    public function release(): Void {
        this.isReleased = true;
        this._level.cm.__beginNewQueue();
        this._level.cm.__add(function() { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/temple_enmpop.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null); }, 0, null);
        this._level.cm.__add(function() {
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getCeilY(this.cx, this.cy, null, null) * 24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
        }, 0, null);
        this._level.cm.__add(function() {}, 100, null);
        this._level.cm.__add(function() {
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getCeilY(this.cx, this.cy, null, null) * 24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
        }, 0, null);
        this._level.cm.__add(function() {}, 100, null);
        this._level.cm.__add(function() {
            this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getCeilY(this.cx, this.cy, null, null) * 24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
        }, 0, null);
        this._level.cm.__add(function() {}, 100, null);
        this._level.cm.__add(function() {}, 200, null);
        this._level.cm.__add(() -> this._level.viewport.shakeS(0.0, 0.5, 0.3), 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, null), 0, null);
        this._level.cm.__add(function() {
        Tweenie.inlineL357(this.tw, function(): Dynamic { return this.sprAlpha; }, function(_setV: Dynamic): Void { this.set_sprAlpha(cast(_setV, Float)); }, null, 0.0, 200.0);
    }, 0, null);
        this._level.cm.__add(function() {
        this.isReleased = true;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(52428800, 0.2 * this.cd.baseFps, false);
        var attachMob2: en.Mob = this._level.attachMob(this.lMob);
        attachMob2.setPosCase(this.cx, this.cy, null, null);
        var var42: Int = (this.dir >= 0 ? 1 : -1);
        if (attachMob2.onDirChange != null && attachMob2.dir != var42) {
            attachMob2.onDirChange(var42);
        }
        attachMob2.dir = var42;
        attachMob2.hidden = false;
        attachMob2.enableRepelling();
        attachMob2.visible = true;
    }, 0, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.atManager == null) {
            throw "There is not Ancient Temple Manager running";
        }
        if (this.canBeReleased && !this.isReleased && this._level.atManager.isOpened) {
            var gameHero: en.Hero = this._level.game.hero;
            var var8: Float;
            if (gameHero == null) {
                var8 = 99999.0;
            } else {
                var var22: Float;
                if (gameHero == null) {
                    var22 = 99999.0;
                } else {
                    var var28: Float;
                    var28 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var41: Float;
                    var41 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var22 = var28 * var28 + var41 * var41;
                }
                var8 = Math.sqrt(var22);
            }
            if (var8 < 10.0) {
                this.release();
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.ATStatue.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.lMob);
        var cont2: Float = this.cont;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), cont2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, cont2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var brig2: Float = this.brig;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), brig2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, brig2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var60: Int = (this.isReleased ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out4.b);
        var pos2: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos2 + 1;
        b2[pos2] = var60;
        var var70: Int = (this.canBeReleased ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out5.b);
        var pos3: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos3 + 1;
        b3[pos3] = var70;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("lMob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Mob"));
        schema.fieldsNames.push("cont");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("brig");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("isReleased");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("canBeReleased");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ATStatue.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.lMob = (cast __ctx.getRef(Pkg_level_LevelTypes_Mob, Pkg_level_LevelTypes_Mob.__clid) : Pkg_level_LevelTypes_Mob);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.cont = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.brig = float2;
        this.isReleased = __ctx.input.get(__ctx.inPos++) != 0;
        this.canBeReleased = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ATStatue.__eclids;
    }

    public static function __anon_23190(): Void {
    }

    public static function __anon_23192(): Void {
    }

    public static function __anon_23194(): Void {
    }

    public static function __anon_23195(): Void {
    }
}
