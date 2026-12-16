// This file has been completely decompiled.
package en.gr;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

enum __ClosureCtx_7697 {
    Ctx(arg0: en.Grenade, arg1: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; });
}

class RollingBomb extends en.Grenade {
    public static var __eclids: Array<Int> = [63613, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.RollingBomb);

    public var reflectLight: HSprite;
    public var triggerDelay: Float;
    public var isFromHero: Bool;
    public var friction: Float;
    public var announced: Bool;
    public var announcedTime: Float;

    public function new(parent: Entity, triggerDelay: Float, isFromHero: Null<Bool> = false, initSpeed: Null<Float> = 0.25, friction: Null<Float> = 1.0) {
        var var33: Float;
        var cdInst: tool.Cooldown.CdInst;
        super(parent, cast 999);
        this.parent = parent;
        this.triggerDelay = triggerDelay;
        this.isFromHero = cast(isFromHero, Bool);
        this.friction = cast(friction, Float);
        var var27: Int = (parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var27) {
            this.onDirChange(var27);
        }
        this.dir = var27;
        this.dx = cast(initSpeed, Float);
        if (Math.abs(this.dx) > 0.25) {
            var33 = cast(friction, Float);
        } else {
            var33 = 1.0;
        }
        this.frict = var33;
        if (!cast(isFromHero, Bool)) {
            this.dy = -0.35;
            this.dx *= this.dir;
        }
        this.bounceY = 0.75;
        this.triggerOnTouchOpponent = true;
        this.announced = false;
        var cd2: tool.Cooldown = this.cd;
        var var48: Float = Math.ffloor(triggerDelay * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1551892480);
        if (get2 == null || !(var48 < get2.frames) || !false) {
            if (var48 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var48;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1551892480, var48);
                    cd2.fastCheck.set(1551892480, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.offTailY = 12;
        this.announcedTime = 0.32;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - 12.0;
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_pirate_balls_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.volume = 0.0;
        e.holdWhile(this.isAlive, true, 0.1, function(chan: hxd.snd.Channel) {
        var var4: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        if (this._level != null) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                arg0Cx = this.cx;
                var30 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[arg0Cx + var30 * var28.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var10 = null;
                    } else {
                        var10 = this._level.map;
                    }
                    groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var20 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var20 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        var target: Float = (var20 ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var61: LibGroup;
        var var63: LibGroup;
        var var66: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var5: String = (this.isFromHero ? "cannonballAlly" : "cannonball");
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var5 == null) {
                spr2.groupName = null;
                spr2.group = null;
                spr2.frameData = null;
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var5 != null && var5 != spr2.groupName) {
            spr2.groupName = var5;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var61 = lib3.currentGroup;
            } else {
                var61 = lib3.groups.get(groupName2);
            }
            spr2.group = var61;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var63 = lib2.currentGroup;
            } else {
                var63 = lib2.groups.get(groupName3);
            }
            if (var63 == null) {
                var66 = null;
            } else {
                var66 = var63.frames[0];
            }
            spr2.frameData = var66;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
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
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var var33: Null<Float> = 0.5;
        var var34: Null<Float> = 0.5;
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var33 == null) {
            var33 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (this.isFromHero ? "cannonballAllyLight" : "cannonballLight"), 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = cast(var33, Float);
        pivot3.centerFactorY = cast(var34, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.reflectLight = hSprite;
        this._level.scroller.addChildAt(this.reflectLight, Const.DP_FOREGROUND);
        super.set_easeSpritePos(true);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_pirate_balls_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var propsPower: Dynamic;
        var var138: Float;
        var typeof2: Type.ValueType;
        var var251: String;
        var var40: Array<Float>;
        var var154: Float;
        var var160: Float;
        var var165: Float;
        var var177: Float;
        var var190: Float;
        var var208: Float;
        var var224: Float;
        var var232: Float;
        var var264: Int;
        var hero2: en.Hero;
        var var265: Int;
        var create2: en.mob.S_HeroChicken;
        super.onCooldownEnd(k, idx);
        if (k == "explode" && this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            var var74: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(973078528);
            if (get2 == null || !(var74 < get2.frames) || !false) {
                if (var74 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var74;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(973078528, var74);
                        cd2.fastCheck.set(973078528, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                get4 = Data.mob.byId.get("S_HeroChicken");
                get6 = Data.affix.byId.get("MiracleOfLife");
                propsPower = get6.props.power;
                if (propsPower == null) {
                    var138 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var138 = cast(propsPower, Float);
                        case TBool:
                            var138 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var37):
                            if (var37 != hl.types.ArrayBase) {
                                if (var37 != String) {
                                    var138 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var251 = null;
                                    } else {
                                        var251 = Std.string(propsPower);
                                    }
                                    var138 = cast(Std.parseInt("0x" + var251.substr(1, 999)), Int);
                                }
                            } else {
                                var40 = propsPower;
                                if (var40.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var154 = var40[0];
                                        if (null == null) {
                                            var160 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var165 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var165;
                                            var160 = 0.9 + ((Std.int(var165) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var177 = var154 * var160;
                                        if (Type.typeof(var40[0]) == Type.ValueType.TInt) {
                                            var190 = Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0)));
                                        } else {
                                            var190 = var177;
                                        }
                                        var138 = var190;
                                    } else {
                                        var138 = var40[0];
                                    }
                                } else {
                                    if (false) {
                                        var138 = (var40[0] + var40[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var208 = var40[0];
                                            var138 = var208 + Math.random() * (var40[1] - var208);
                                        } else {
                                            var224 = var40[0];
                                            var232 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var232;
                                            var138 = var224 + ((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 * (var40[1] - var224);
                                        }
                                    }
                                }
                            }
                        default:
                            var138 = 0.0;
                    }
                }
                var264 = Std.int((var138 > 0.0 ? var138 + 0.5 : (var138 < 0.0 ? var138 - 0.5 : 0.0)));
                hero2 = pr.Game.ME.hero;
                var265 = 0;
                while (var265 < var264) {
                    var265++;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function onTouch(e: Entity): Void {
        var var80: tool.Cooldown;
        var var85: Float;
        var var18: tool.Cooldown.CdInst;
        var var19: tool.Cooldown.CdInst;
        var var25: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var var116: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var var31: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var var147: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var var149: Dynamic;
        var var152: Float;
        var var34: Type.ValueType;
        var var50: String;
        var var41: Array<Float>;
        var var168: Float;
        var var174: Float;
        var var179: Float;
        var var191: Float;
        var var204: Float;
        var var222: Float;
        var var238: Float;
        var var246: Float;
        var var277: Int;
        var var51: en.Hero;
        var var278: Int;
        var var285: Float;
        var var286: String;
        var var57: pr.Level;
        var var287: Int;
        var var288: Int;
        var var58: Int;
        var var56: en.Mob;
        var var60: en.mob.S_HeroChicken;
        if (this.canTrigger() && e.canBeHitBy(this)) {
            if (this.isFromHero && Std.is(e, en.Mob)) {
                if (this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
                    var80 = this.cd;
                    var85 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                    var18 = var80.fastCheck.get(973078528);
                    if (var18 == null || !(var85 < var18.frames) || !false) {
                        if (var85 <= 0.0 && var18 != null) {
                            if (var18 != null) {
                                var80.cdList.remove(var18);
                                var18.frames = 0.0;
                                var80.fastCheck.remove(var18.k);
                            }
                        } else {
                            if (var18 != null) {
                                var18.frames = var85;
                            } else {
                                var19 = new tool.Cooldown.CdInst(973078528, var85);
                                var80.fastCheck.set(973078528, var19);
                                var80.cdList.push(var19);
                            }
                        }
                    }
                    this.onTrigger();
                    if (super.hasReceivedAffix("OilDeploy")) {
                        var25 = Data.affix.byId.get("OilDeploy");
                        Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(var25.props.radius, Float)), (__lam0: Int, __lam1: Int) -> __anon_22987(__ClosureCtx_7697.Ctx(this, var25), __lam0, __lam1));
                    }
                    if (super.hasReceivedAffix("PoisonDeploy")) {
                        var116 = Data.affix.byId.get("PoisonDeploy");
                        Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(var116.props.radius, Float)), (__lam0: Int, __lam1: Int) -> __anon_22988(__ClosureCtx_7697.Ctx(this, var116), __lam0, __lam1));
                    }
                    if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                        var31 = Data.mob.byId.get("S_HeroChicken");
                        var147 = Data.affix.byId.get("MiracleOfLife");
                        var149 = var147.props.power;
                        if (var149 == null) {
                            var152 = 0.0;
                        } else {
                            var34 = Type.typeof(var149);
                            switch (var34) {
                                case TInt, TFloat:
                                    var152 = cast(var149, Float);
                                case TBool:
                                    var152 = (cast(var149, Bool) == true ? 1.0 : 0.0);
                                case TClass(enumParam343):
                                    if (enumParam343 != hl.types.ArrayBase) {
                                        if (enumParam343 != String) {
                                            var152 = 0.0;
                                        } else {
                                            if (var149 == null) {
                                                var50 = null;
                                            } else {
                                                var50 = Std.string(var149);
                                            }
                                            var152 = cast(Std.parseInt("0x" + var50.substr(1, 999)), Int);
                                        }
                                    } else {
                                        var41 = var149;
                                        if (var41.length == 1) {
                                            if (!false && !Cdb.NO_RANDOM) {
                                                var168 = var41[0];
                                                if (null == null) {
                                                    var174 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var179 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var179;
                                                    var174 = 0.9 + ((Std.int(var179) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var191 = var168 * var174;
                                                if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                                    var204 = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0)));
                                                } else {
                                                    var204 = var191;
                                                }
                                                var152 = var204;
                                            } else {
                                                var152 = var41[0];
                                            }
                                        } else {
                                            if (false) {
                                                var152 = (var41[0] + var41[1]) * 0.5;
                                            } else {
                                                if (null == null) {
                                                    var222 = var41[0];
                                                    var152 = var222 + Math.random() * (var41[1] - var222);
                                                } else {
                                                    var238 = var41[0];
                                                    var246 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var246;
                                                    var152 = var238 + ((Std.int(var246) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var238);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var152 = 0.0;
                            }
                        }
                        var277 = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0)));
                        var51 = pr.Game.ME.hero;
                        var278 = 0;
                        while (var278 < var277) {
                            var278++;
                            var285 = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                            var286 = var31.id;
                            var57 = this._level;
                            var287 = this.cx;
                            var288 = this.cy;
                            var58 = Std.int(var285);
                            var56 = en.Mob.create(var286, var57, var287, var288, var58);
                            var60 = (cast var56 : en.mob.S_HeroChicken);
                            var51.addSideKick(var60);
                            var60.set_team(var51._team);
                            var60.parent = var51;
                            var60.dx = 0.2 * var51.dir;
                            var60.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                            var60.setDurationS(cast(var147.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                        }
                    }
                    if (this.explodeSound != null) {
                        this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    }
                    super.destroy();
                }
            } else {
                if (!this.isFromHero && Std.is(e, en.Hero)) {
                    if (e.affects[3].length <= 0 && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
                        var80 = this.cd;
                        var85 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                        var18 = var80.fastCheck.get(973078528);
                        if (var18 == null || !(var85 < var18.frames) || !false) {
                            if (var85 <= 0.0 && var18 != null) {
                                if (var18 != null) {
                                    var80.cdList.remove(var18);
                                    var18.frames = 0.0;
                                    var80.fastCheck.remove(var18.k);
                                }
                            } else {
                                if (var18 != null) {
                                    var18.frames = var85;
                                } else {
                                    var19 = new tool.Cooldown.CdInst(973078528, var85);
                                    var80.fastCheck.set(973078528, var19);
                                    var80.cdList.push(var19);
                                }
                            }
                        }
                        this.onTrigger();
                        if (super.hasReceivedAffix("OilDeploy")) {
                            var25 = Data.affix.byId.get("OilDeploy");
                            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(var25.props.radius, Float)), (__lam0: Int, __lam1: Int) -> __anon_22987(__ClosureCtx_7697.Ctx(this, var25), __lam0, __lam1));
                        }
                        if (super.hasReceivedAffix("PoisonDeploy")) {
                            var116 = Data.affix.byId.get("PoisonDeploy");
                            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(var116.props.radius, Float)), (__lam0: Int, __lam1: Int) -> __anon_22988(__ClosureCtx_7697.Ctx(this, var116), __lam0, __lam1));
                        }
                        if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                            var31 = Data.mob.byId.get("S_HeroChicken");
                            var147 = Data.affix.byId.get("MiracleOfLife");
                            var149 = var147.props.power;
                            if (var149 == null) {
                                var152 = 0.0;
                            } else {
                                var34 = Type.typeof(var149);
                                switch (var34) {
                                    case TInt, TFloat:
                                        var152 = cast(var149, Float);
                                    case TBool:
                                        var152 = (cast(var149, Bool) == true ? 1.0 : 0.0);
                                    case TClass(enumParam344):
                                        if (enumParam344 != hl.types.ArrayBase) {
                                            if (enumParam344 != String) {
                                                var152 = 0.0;
                                            } else {
                                                if (var149 == null) {
                                                    var50 = null;
                                                } else {
                                                    var50 = Std.string(var149);
                                                }
                                                var152 = cast(Std.parseInt("0x" + var50.substr(1, 999)), Int);
                                            }
                                        } else {
                                            var41 = var149;
                                            if (var41.length == 1) {
                                                if (!false && !Cdb.NO_RANDOM) {
                                                    var168 = var41[0];
                                                    if (null == null) {
                                                        var174 = 0.9 + Math.random() * 0.20000000000000007;
                                                    } else {
                                                        var179 = (null.seed * 16807.0) % 2147483647.0;
                                                        null.seed = var179;
                                                        var174 = 0.9 + ((Std.int(var179) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                    }
                                                    var191 = var168 * var174;
                                                    if (Type.typeof(var41[0]) == Type.ValueType.TInt) {
                                                        var204 = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0)));
                                                    } else {
                                                        var204 = var191;
                                                    }
                                                    var152 = var204;
                                                } else {
                                                    var152 = var41[0];
                                                }
                                            } else {
                                                if (false) {
                                                    var152 = (var41[0] + var41[1]) * 0.5;
                                                } else {
                                                    if (null == null) {
                                                        var222 = var41[0];
                                                        var152 = var222 + Math.random() * (var41[1] - var222);
                                                    } else {
                                                        var238 = var41[0];
                                                        var246 = (null.seed * 16807.0) % 2147483647.0;
                                                        null.seed = var246;
                                                        var152 = var238 + ((Std.int(var246) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var238);
                                                    }
                                                }
                                            }
                                        }
                                    default:
                                        var152 = 0.0;
                                }
                            }
                            var277 = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0)));
                            var51 = pr.Game.ME.hero;
                            var278 = 0;
                            while (var278 < var277) {
                                var278++;
                                var285 = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                                var286 = var31.id;
                                var57 = this._level;
                                var287 = this.cx;
                                var288 = this.cy;
                                var58 = Std.int(var285);
                                var56 = en.Mob.create(var286, var57, var287, var288, var58);
                                var60 = (cast var56 : en.mob.S_HeroChicken);
                                var51.addSideKick(var60);
                                var60.set_team(var51._team);
                                var60.parent = var51;
                                var60.dx = 0.2 * var51.dir;
                                var60.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                                var60.setDurationS(cast(var147.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                            }
                        }
                        if (this.explodeSound != null) {
                            this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        }
                        super.destroy();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var16: Float;
        var var24: Float;
        var var10: Bool;
        super.fixedUpdate();
        if (Math.abs(this.dx) > 0.25) {
            var16 = this.friction;
        } else {
            var16 = 1.0;
        }
        this.frict = var16;
        var var18: Float = Math.abs(this.dx);
        if (var18 < 0.25) {
            this.dx = 0.25 * this.dir;
        }
        if (!this.announced) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(1551892480);
            if (get2 == null) {
                var24 = 0.0;
            } else {
                var24 = get2.frames;
            }
            var10 = var24 / this.cd.baseFps <= this.announcedTime;
        } else {
            var10 = false;
        }
        if (var10 && !this.isFromHero) {
            this.announced = true;
            this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this);
        }
    }

    public override function onOutOfGameChange(): Void {
        var cd2: tool.Cooldown;
        var var74: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var propsPower: Dynamic;
        var var138: Float;
        var typeof2: Type.ValueType;
        var var46: String;
        var var37: Array<Float>;
        var var154: Float;
        var var160: Float;
        var var165: Float;
        var var177: Float;
        var var190: Float;
        var var208: Float;
        var var224: Float;
        var var232: Float;
        var var263: Int;
        var hero2: en.Hero;
        var var264: Int;
        var create2: en.mob.S_HeroChicken;
        super.onOutOfGameChange();
        if (!this.isOnScreen) {
            this.isAlwaysUpdated = true;
            if (this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
                cd2 = this.cd;
                var74 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(973078528);
                if (get2 == null || !(var74 < get2.frames) || !false) {
                    if (var74 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var74;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(973078528, var74);
                            cd2.fastCheck.set(973078528, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.onTrigger();
                if (super.hasReceivedAffix("OilDeploy")) {
                    get3 = Data.affix.byId.get("OilDeploy");
                    Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
                }
                if (super.hasReceivedAffix("PoisonDeploy")) {
                    get5 = Data.affix.byId.get("PoisonDeploy");
                    Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
                }
                if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                    get4 = Data.mob.byId.get("S_HeroChicken");
                    get6 = Data.affix.byId.get("MiracleOfLife");
                    propsPower = get6.props.power;
                    if (propsPower == null) {
                        var138 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var138 = cast(propsPower, Float);
                            case TBool:
                                var138 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(var34):
                                if (var34 != hl.types.ArrayBase) {
                                    if (var34 != String) {
                                        var138 = 0.0;
                                    } else {
                                        if (propsPower == null) {
                                            var46 = null;
                                        } else {
                                            var46 = Std.string(propsPower);
                                        }
                                        var138 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                                    }
                                } else {
                                    var37 = propsPower;
                                    if (var37.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var154 = var37[0];
                                            if (null == null) {
                                                var160 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var165 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var165;
                                                var160 = 0.9 + ((Std.int(var165) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var177 = var154 * var160;
                                            if (Type.typeof(var37[0]) == Type.ValueType.TInt) {
                                                var190 = Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0)));
                                            } else {
                                                var190 = var177;
                                            }
                                            var138 = var190;
                                        } else {
                                            var138 = var37[0];
                                        }
                                    } else {
                                        if (false) {
                                            var138 = (var37[0] + var37[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var208 = var37[0];
                                                var138 = var208 + Math.random() * (var37[1] - var208);
                                            } else {
                                                var224 = var37[0];
                                                var232 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var232;
                                                var138 = var224 + ((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 * (var37[1] - var224);
                                            }
                                        }
                                    }
                                }
                            default:
                                var138 = 0.0;
                        }
                    }
                    var263 = Std.int((var138 > 0.0 ? var138 + 0.5 : (var138 < 0.0 ? var138 - 0.5 : 0.0)));
                    hero2 = pr.Game.ME.hero;
                    var264 = 0;
                    while (var264 < var263) {
                        var264++;
                        create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero2.addSideKick(create2);
                        create2.set_team(hero2._team);
                        create2.parent = hero2;
                        create2.dx = 0.2 * hero2.dir;
                        create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                    }
                }
                if (this.explodeSound != null) {
                    this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                }
                super.destroy();
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var reflectLight2: HSprite = this.reflectLight;
        if (reflectLight2 != null && reflectLight2.parent != null) {
            reflectLight2.parent.removeChild(reflectLight2);
        }
    }

    public override function postUpdate(): Void {
        var var32: Float;
        var var15: Bool;
        var var49: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var66: Bool;
        var var74: Float;
        var cd3: tool.Cooldown;
        var var85: Float;
        var var89: Bool;
        var var94: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var113: Bool;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var25: Float = spr2.rotation + this.dx * super.get_tmod();
        spr2.posChanged = true;
        spr2.rotation = var25;
        var reflectLight2: HSprite = this.reflectLight;
        reflectLight2.posChanged = true;
        reflectLight2.x = this.spr.x;
        reflectLight2.posChanged = true;
        reflectLight2.y = this.spr.y;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(1551892480);
        if (get2 == null) {
            var32 = 0.0;
        } else {
            var32 = get2.frames;
        }
        if (var32 / this.cd.baseFps < this.triggerDelay * 0.25) {
            var cd2: tool.Cooldown = this.cd;
            var var42: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1514143744)) {
                var15 = true;
            } else {
                var49 = Math.ffloor(var42 * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(1514143744);
                if (get3 == null || !(var49 < get3.frames) || !false) {
                    if (var49 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1514143744, var49);
                            cd2.fastCheck.set(1514143744, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            var66 = !var15;
        } else {
            var66 = false;
        }
        if (var66) {
            super.colorBlink(16777215, null, null);
        } else {
            var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(1551892480);
            if (get4 == null) {
                var74 = 0.0;
            } else {
                var74 = get4.frames;
            }
            if (var74 / this.cd.baseFps < this.triggerDelay * 0.5) {
                cd3 = this.cd;
                var85 = 0.3 * this.cd.baseFps;
                if (cd3.fastCheck.exists(1514143744)) {
                    var89 = true;
                } else {
                    var94 = Math.ffloor(var85 * 1000.0) / 1000.0;
                    get5 = cd3.fastCheck.get(1514143744);
                    if (get5 == null || !(var94 < get5.frames) || !false) {
                        if (var94 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd3.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd3.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var94;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1514143744, var94);
                                cd3.fastCheck.set(1514143744, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var89 = false;
                }
                var113 = !var89;
            } else {
                var113 = false;
            }
            if (var113) {
                super.colorBlink(16777215, null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RollingBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.RollingBomb.__clid;
    }

    public static function __anon_22987(arg0: __ClosureCtx_7697, inf: Int, var2: Int): Void {
        if ((switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).sightCheckCase(inf, var2, false, null)) {
            (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; })._level.addAreaAffectS(inf, var2, cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.aoeDuration, Float), 94, cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.aoeDuration, Float), 0.0, null);
        }
    }

    public static function __anon_22988(arg0: __ClosureCtx_7697, inf: Int, var2: Int): Void {
        if ((switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; })._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = ((switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).brutalityTier + (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).survivalTier + (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.aoeDuration, Float), 90, cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.duration, Float), Const.scaleHeroValueToTier((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.dps, Std.int(var34)) * (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).dmgMul, null);
        }
    }
}
