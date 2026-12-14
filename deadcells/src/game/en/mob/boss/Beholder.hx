// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import cine.BeholderDeath;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Rand;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DirLighted;
import shader.NormalMap;

enum __ClosureCtx_14458 {
    Ctx(arg0: en.mob.boss.Beholder, arg1: Int, arg2: Int);
}

enum __ClosureCtx_14472 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: en.mob.boss.Beholder);
}

enum __ClosureCtx_14474 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg3: en.mob.boss.Beholder);
}

enum __ClosureCtx_14478 {
    Ctx(arg0: en.mob.boss.Beholder, arg1: Int);
}

enum __ClosureCtx_14480 {
    Ctx(arg0: en.mob.boss.Beholder, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

class Beholder extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.Beholder);
    public static var __eclids: Array<Int> = [63454, 44161, 32068, 38538];

    public var bHidden: Bool;
    public var rseed: Rand;
    public var radiusC: Float;
    public var radiusMega: Int;
    public var initialX: Float;
    public var initialY: Float;
    public var availableSquares: Array<tool.CPoint>;
    public var defaultZoom: Float;
    public var contMandible: h2d.Layers;
    public var arMandible: Array<HSprite>;
    public var leftMandible1: HSprite;
    public var leftMandible2: HSprite;
    public var leftMandible3: HSprite;
    public var rightMandible1: HSprite;
    public var rightMandible2: HSprite;
    public var rightMandible3: HSprite;
    public var cont: h2d.Layers;
    public var shell: HSprite;
    public var contEye: h2d.Object<Dynamic>;
    public var orbit: HSprite;
    public var eye: HSprite;
    public var eyelid: HSprite;
    public var eyeReflect: HSprite;
    public var mouth: HSprite;
    public var canBreath: Bool;
    public var isDying: Bool;
    public var heiChain: Int;
    public var chainTop: Array<HSprite>;
    public var contChainTop: h2d.Object<Dynamic>;
    public var chainLeft: Array<HSprite>;
    public var contChainLeft: h2d.Object<Dynamic>;
    public var chainRight: Array<HSprite>;
    public var contChainRight: h2d.Object<Dynamic>;
    public var dxChainLR: Float;
    public var dxChainTop: Float;
    public var y_offsetChainLR: Int;
    public var anchorTop: Anchor;
    public var anchorLeft: Anchor;
    public var anchorRight: Anchor;
    public var isZoomed: Null<Bool>;
    public var speedBreathing: Int;
    public var angDizzy: Float;
    public var speedDash: Null<Float>;
    public var angDash: Float;
    public var tX: Float;
    public var tY: Float;
    public var onEndDash: (Void -> Void);
    public var dashAtk: OldSkill;
    public var shootSpikesAtk: OldSkill;
    public var megaShootSpikesAtk: OldSkill;
    public var shockAtk: OldSkill;
    public var tentaclesAtk: OldSkill;
    public var lastSkillUsed: OldSkill;
    public var shockArea: tool.Area;
    public var numSpikesThrowed: Int;
    public var numShootSpikes: Int;
    public var curNumShootSpikes: Int;
    public var hasSpikesOut: Bool;
    public var isScreaming: Bool;
    public var isAttacking: Bool;
    public var nextIsMegaShoot: Bool;
    public var arDbg: Array<h2d.Graphics>;
    public var bossRushModifiers: { var cdMod: Float; var enabled: Bool; var moreTentacles: Int; var shockAtkMult: Float; var ttclCooldown: Float; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.nextIsMegaShoot = false;
        this.angDizzy = 0.0;
        this.y_offsetChainLR = 20;
        this.dxChainTop = 0.0;
        this.dxChainLR = 0.0;
        this.defaultZoom = 0.75;
        this.radiusMega = 5;
        super(lvl, x, y, "Beholder", dmgTier, lifeTier);
        this.initialX = (this.cx + this.xr) * 24.0;
        this.initialY = (this.cy + this.yr) * 24.0;
        this.radiusC = 3.25;
        this.radius = 24.0 * this.radiusC;
        this.hei = 0.0;
        super.setAffectResist(8, 0.3);
        super.setAffectResist(23, 0.3);
        super.setAffectResist(46, 0.3);
        super.setAffectResist(133, 0.7);
        super.setAffectResist(89, 0.25);
        super.setAffectResist(90, 0.25);
        super.setAffectResist(88, 0.25);
        super.setAffectResist(91, 0.25);
        this.isAlwaysUpdated = true;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.bossRushModifiers = { enabled: false, moreTentacles: 0, ttclCooldown: 0.0, cdMod: 1.0, shockAtkMult: 1.0 };
        if (pr.Game.ME.user.br_numActivated() >= 1) {
            this.bossLevel = 3;
            super.initLife(this.maxLife * 0.9, null);
        }
        this.bHidden = false;
        this.canBreath = true;
        this.isDying = false;
        this.speedBreathing = 10;
        this.arDbg = ([] : Array<h2d.Graphics>);
        this.availableSquares = ([] : Array<tool.CPoint>);
        if (this._level.viewport != null) {
            this._level.viewport.minZoom = 0.5;
        }
        this.initSquares();
        var var98: Array<en.ltrap.RetractableSpikes> = ([] : Array<en.ltrap.RetractableSpikes>);
        for (var29 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19444) : Array<en.ltrap.RetractableSpikes>)) {
            if (var29.ang == -Math.PI * 0.5) {
                var98.push(var29);
            }
        }
        var leftSpikes: Array<en.ltrap.RetractableSpikes> = var98;
        var spike: en.ltrap.RetractableSpikes = null;
        for (spike_it in leftSpikes) {
            spike = spike_it;
            spike.onOut = function() {
        var sCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        for (s in (cast leftSpikes : Array<en.ltrap.RetractableSpikes>)) {
            if (s.inGround) {
                s.goOut(false, true);
                sCd = s.cd;
                get2 = sCd.fastCheck.get(167772160);
                if (get2 != null) {
                    sCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    sCd.fastCheck.remove(get2.k);
                }
            }
        }
    };
        }
        var var28: Array<en.ltrap.RetractableSpikes> = ([] : Array<en.ltrap.RetractableSpikes>);
        for (var125 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19444) : Array<en.ltrap.RetractableSpikes>)) {
            if (var125.ang == Math.PI * 0.5) {
                var28.push(var125);
            }
        }
        var rightSpikes: Array<en.ltrap.RetractableSpikes> = var28;
        for (spike in rightSpikes) {
            spike.onOut = function() {
        var sCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        for (s in (cast rightSpikes : Array<en.ltrap.RetractableSpikes>)) {
            if (s.inGround) {
                s.goOut(false, true);
                sCd = s.cd;
                get2 = sCd.fastCheck.get(167772160);
                if (get2 != null) {
                    sCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    sCd.fastCheck.remove(get2.k);
                }
            }
        }
    };
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Beholder {
        var e: en.mob.boss.Beholder = new en.mob.boss.Beholder(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function setPlatformsState(open: Bool): Void {
        for (tpf in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            tpf.setState(open);
        }
    }

    public function initSquares(): Void {
        var var4: Room;
        var var6: LevelMap;
        var var29: Int;
        var mWidth: Int;
        var x: Int;
        var var16: Int;
        var mHeight: Int;
        var y: Int;
        var var31: Int;
        var var33: Room;
        var var35: LevelMap;
        var var39: Int;
        var var41: Room;
        var var43: LevelMap;
        if (this._level == null) {
            var4 = null;
        } else {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        for (m in var4.getMarkersOfType("CustomSpot")) {
            if (m.customId != "bossZone") {
                continue;
            }
            var29 = 0;
            mWidth = m.width;
            while (var29 < mWidth) {
                x = var29;
                var29++;
                var16 = 0;
                mHeight = m.height;
                while (var16 < mHeight) {
                    y = var16;
                    var16++;
                    var31 = m.cx + x;
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        if (this._level == null) {
                            var35 = null;
                        } else {
                            var35 = this._level.map;
                        }
                        var33 = var35.getRoomAt(this.cx, this.cy);
                    }
                    x = var31 + var33.x;
                    var39 = m.cy + y;
                    if (this._level == null) {
                        var41 = null;
                    } else {
                        if (this._level == null) {
                            var43 = null;
                        } else {
                            var43 = this._level.map;
                        }
                        var41 = var43.getRoomAt(this.cx, this.cy);
                    }
                    y = var39 + var41.y;
                    this.availableSquares.push(new tool.CPoint(x, y));
                }
            }
        }
    }

    public function getSquareRandom(distMin: Float): tool.CPoint {
        var var23: Float;
        var var29: Float;
        var var33: Float;
        var var36: Float;
        var dist: Float;
        var ar: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (c in this.availableSquares) {
            var23 = this.cx + this.xr;
            var29 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var33 = c.cx + 0.5;
            var36 = c.cy + 0.5;
            dist = Math.sqrt((var23 - var33) * (var23 - var33) + (var29 - var36) * (var29 - var36));
            if (dist >= distMin) {
                ar.push(c);
            }
        }
        if (ar.length == 0) {
            return this.getSquareRandom(distMin * 0.5);
        }
        return this.rseed.arrayPick((cast ar : Array<Dynamic>));
    }

    public override function setReady(): Void {
        super.setReady();
        this.onBossLevelUp();
        var play2: AnimManager = this.eyelid.get_anim().play("peaupiere", null, null);
        var rseed2: Rand = this.rseed;
        var var25: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var25;
        var var33: Float = 0.25 + ((Std.int(var25) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var33;
        }
        play2.onEnd(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        var arg0Eyelid: HSprite = this.eyelid;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (arg0Eyelid.allocated && arg0Eyelid.lib != null) {
                arg0Eyelid.lib.removeChild(arg0Eyelid);
            }
            arg0Eyelid.lib = null;
            if (arg0Eyelid.allocated) {
                arg0Eyelid.lib.addChild(arg0Eyelid);
            }
            if (arg0Eyelid.pivot.isUndefined) {
                pivot2 = arg0Eyelid.pivot;
                pivot2.centerFactorX = arg0Eyelid.lib.defaultCenterX;
                pivot2.centerFactorY = arg0Eyelid.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (arg0Eyelid.groupName != "peaupiere") {
            arg0Eyelid.groupName = "peaupiere";
        }
        if (!arg0Eyelid.destroyed && arg0Eyelid.lib != null && arg0Eyelid.groupName != null) {
            var lib3: SpriteLib = arg0Eyelid.lib;
            var groupName2: String = arg0Eyelid.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            arg0Eyelid.group = var16;
            var lib2: SpriteLib = arg0Eyelid.lib;
            var groupName3: String = arg0Eyelid.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            arg0Eyelid.frameData = var21;
            if (arg0Eyelid.frameData == null) {
                throw 'Unknown frame: ${arg0Eyelid.groupName}(${0})';
            }
            if (arg0Eyelid.rawTile == null) {
                arg0Eyelid.rawTile = arg0Eyelid.lib.pages[arg0Eyelid.frameData.page].clone();
            } else {
                arg0Eyelid.rawTile.setTexture(arg0Eyelid.lib.pages[arg0Eyelid.frameData.page].innerTex);
            }
            if (arg0Eyelid.lastPage != arg0Eyelid.frameData.page && arg0Eyelid.onPageChange != null) {
                arg0Eyelid.onPageChange();
            }
            arg0Eyelid.lastPage = arg0Eyelid.frameData.page;
            arg0Eyelid.setFrame(0);
        } else {
            arg0Eyelid.setEmptyTexture();
        }
    });
    }

    public override function onScream(): Void {
        var var51: Float;
        var var52: Float;
        var var59: Float;
        var var72: Float;
        var var81: Int;
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        this._level.fx.behemothScream(super.get_headX(), super.get_headY(), this.dir, cast 0);
        this.isScreaming = true;
        this.deleteAllSpikes();
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (h == null) {
                var51 = 99999.0;
            } else {
                if (h == null) {
                    var52 = 99999.0;
                } else {
                    var59 = this.cx + this.xr - (h.cx + h.xr);
                    var72 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var52 = var59 * var59 + var72 * var72;
                }
                var51 = Math.sqrt(var52);
            }
            if (var51 <= 8.0) {
                h.setAffectS(8, 1.0, 0.0, null);
                if (h == null) {
                    var81 = this.dir;
                } else {
                    var81 = ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                h.bump(var81 * (0.6 + Math.random() * 0.20000000000000007), 0.0, null);
            }
        }
        var i: Int = 0;
        while (i < 30) {
            i++;
            var rseed2: Rand = this.rseed;
            var seed2: Float = rseed2.seed;
            var var108: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var108;
            this.delayer.addS(null, () -> this._level.fx.slimeBeholder(this, true), ((Std.int(var108) & 1073741823) : Int) % 10007 / 10007.0 * 1.5);
        }
        var n: Int = 30;
        for (i in 0...n) {
            this.delayer.addMs(null, (__anon_28993).bind(__ClosureCtx_14458.Ctx(this, n, i)), 50 * i);
        }
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var20: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var76: LibGroup;
        var var25: FrameData;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "megaSpikesShoot":
                this.shootSpikesMega();
            case "shock":
                this.setGlobalCD();
            case "spikesIn":
                this.hasSpikesOut = false;
                var spr2: HSprite = this.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = null;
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
                if (spr2.groupName != "bodyNaked") {
                    spr2.groupName = "bodyNaked";
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    lib3 = spr2.lib;
                    groupName2 = spr2.groupName;
                    if (groupName2 == null) {
                        var20 = lib3.currentGroup;
                    } else {
                        var20 = lib3.groups.get(groupName2);
                    }
                    spr2.group = var20;
                    lib2 = spr2.lib;
                    groupName3 = spr2.groupName;
                    if (groupName3 == null) {
                        var76 = lib2.currentGroup;
                    } else {
                        var76 = lib2.groups.get(groupName3);
                    }
                    if (var76 == null) {
                        var25 = null;
                    } else {
                        var25 = var76.frames[0];
                    }
                    spr2.frameData = var25;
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
            case "spikesShoot":
                this.shootSpikes();
        }
    }

    public override function init(): Void {
        super.init();
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_move.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(function(): Bool {
        if (this.bossLevel <= 5) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }, true, 0.25, function(chan: hxd.snd.Channel) {
        var sqSpeed: Float = this.dx * this.dx + this.dy * this.dy;
        var target: Float = (sqSpeed > 0.0 ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
        this.rseed = new Rand(this._level.map.seed);
        this.hasSpikesOut = false;
        this.isAttacking = false;
        this.isScreaming = false;
        this.speedDash = null;
        this.isZoomed = null;
        this.lastSkillUsed = null;
        if (!this.bHidden && super.isReady()) {
            super.removeAllAffects(5);
        }
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.9, cond: null });
        if (this.bossRushModifiers.enabled) {
            this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.9, cond: null });
            this.levelUpSteps.push(cast { curLB: 3, lifeStep: 0.75, cond: null });
            this.levelUpSteps.push(cast { curLB: 4, lifeStep: 0.6, cond: null });
            this.levelUpSteps.push(cast { curLB: 5, lifeStep: 0.45, cond: null });
            this.levelUpSteps.push(cast { curLB: 6, lifeStep: 0.3, cond: null });
            this.levelUpSteps.push(cast { curLB: 7, lifeStep: 0.15, cond: null });
        } else {
            if (this._level.game.user.itemMeta.hasPermanentItem("BossRune1")) {
                this.levelUpSteps.push(cast { curLB: 3, lifeStep: 0.7, cond: null });
                this.levelUpSteps.push(cast { curLB: 5, lifeStep: 0.35, cond: null });
            } else {
                this.levelUpSteps.push(cast { curLB: 3, lifeStep: 0.63, cond: null });
                this.levelUpSteps.push(cast { curLB: 5, lifeStep: 0.31, cond: null });
            }
        }
        this.defeatAchievement = EAchievement.FIGHT_BEAT_BEHOLDER;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initGfx(): Void {
        var var151: FrameData;
        super.initGfx();
        Assets.loadAtlas(DynamicLoadAtlas.FxBeholder);
        this.contMandible = new h2d.Layers(null);
        this._level.scroller.addChildAt(this.contMandible, Const.DP_ROOM_MAIN);
        this.arMandible = ([] : Array<HSprite>);
        var var157: Float = -this.radius * 0.9;
        var var159: Float = this.radius * 0.15;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var19: Null<Float> = 0.5;
        var var20: Null<Float> = cast 0;
        var contMandible2: h2d.Layers = this.contMandible;
        if (var20 == null) {
            var20 = 0.0;
        }
        if (var19 == null) {
            var19 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "giggle", 0, null);
        if (contMandible2 != null) {
            contMandible2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var19, Float);
        pivot2.centerFactorY = cast(var20, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        (cast hSprite.addShader(new DirLighted()) : DirLighted);
        (cast hSprite.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        hSprite.get_anim().unsync();
        hSprite.posChanged = true;
        hSprite.scaleX = 0.8;
        hSprite.posChanged = true;
        hSprite.scaleY = 0.8;
        hSprite.posChanged = true;
        hSprite.x = var157;
        hSprite.posChanged = true;
        hSprite.y = var159;
        this.arMandible.push(hSprite);
        hSprite.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite.get_anim();
        var rseed2: Rand = this.rseed;
        var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var20;
        var var28: Float = 0.2 + ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28 * (this.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.leftMandible1 = hSprite;
        var var189: Float = -this.radius * 0.75;
        var var191: Float = this.radius * 0.25;
        var get3: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var196: Null<Float> = 0.5;
        var var48: Null<Float> = cast 0;
        var contMandible3: h2d.Layers = this.contMandible;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var196 == null) {
            var196 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(get3, "giggle", 0, null);
        if (contMandible3 != null) {
            contMandible3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var196, Float);
        pivot3.centerFactorY = cast(var48, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        (cast hSprite2.addShader(new DirLighted()) : DirLighted);
        (cast hSprite2.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        hSprite2.get_anim().unsync();
        hSprite2.posChanged = true;
        hSprite2.scaleX = 1.0;
        hSprite2.posChanged = true;
        hSprite2.scaleY = 1.0;
        hSprite2.posChanged = true;
        hSprite2.x = var189;
        hSprite2.posChanged = true;
        hSprite2.y = var191;
        this.arMandible.push(hSprite2);
        hSprite2.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite2.get_anim();
        var rseed2: Rand = this.rseed;
        var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var20;
        var var28: Float = 0.2 + ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28 * (this.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.leftMandible2 = hSprite2;
        var var240: Float = -this.radius * 0.55;
        var var242: Float = this.radius * 0.5;
        var get4: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var247: Null<Float> = 0.5;
        var var59: Null<Float> = cast 0;
        var contMandible4: h2d.Layers = this.contMandible;
        if (var59 == null) {
            var59 = 0.0;
        }
        if (var247 == null) {
            var247 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(get4, "giggle", 0, null);
        if (contMandible4 != null) {
            contMandible4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var247, Float);
        pivot4.centerFactorY = cast(var59, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        (cast hSprite3.addShader(new DirLighted()) : DirLighted);
        (cast hSprite3.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        hSprite3.get_anim().unsync();
        hSprite3.posChanged = true;
        hSprite3.scaleX = 0.6;
        hSprite3.posChanged = true;
        hSprite3.scaleY = 0.6;
        hSprite3.posChanged = true;
        hSprite3.x = var240;
        hSprite3.posChanged = true;
        hSprite3.y = var242;
        this.arMandible.push(hSprite3);
        hSprite3.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite3.get_anim();
        var rseed2: Rand = this.rseed;
        var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var20;
        var var28: Float = 0.2 + ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28 * (this.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.leftMandible3 = hSprite3;
        var var290: Float = this.radius * 0.9;
        var var292: Float = this.radius * 0.15;
        var get5: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var297: Null<Float> = 0.5;
        var var70: Null<Float> = cast 0;
        var contMandible5: h2d.Layers = this.contMandible;
        if (var70 == null) {
            var70 = 0.0;
        }
        if (var297 == null) {
            var297 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(get5, "giggle", 0, null);
        if (contMandible5 != null) {
            contMandible5.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var297, Float);
        pivot5.centerFactorY = cast(var70, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        (cast hSprite4.addShader(new DirLighted()) : DirLighted);
        var normalMap: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        (cast hSprite4.addShader(normalMap) : NormalMap);
        hSprite4.get_anim().unsync();
        hSprite4.posChanged = true;
        hSprite4.scaleX = 0.8;
        hSprite4.posChanged = true;
        hSprite4.scaleY = 0.8;
        hSprite4.posChanged = true;
        hSprite4.x = var290;
        hSprite4.posChanged = true;
        hSprite4.y = var292;
        this.arMandible.push(hSprite4);
        var var331: Float = -hSprite4.scaleX;
        hSprite4.posChanged = true;
        hSprite4.scaleX = var331;
        var scale__2: h3d.Vector = normalMap.scale__;
        scale__2.x = -1.0;
        scale__2.y = 1.0;
        scale__2.z = 1.0;
        scale__2.w = 1.0;
        hSprite4.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite4.get_anim();
        var rseed2: Rand = this.rseed;
        var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var20;
        var var28: Float = 0.2 + ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28 * (this.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.rightMandible1 = hSprite4;
        var var347: Float = this.radius * 0.75;
        var var349: Float = this.radius * 0.25;
        var get6: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var354: Null<Float> = 0.5;
        var var82: Null<Float> = cast 0;
        var contMandible6: h2d.Layers = this.contMandible;
        if (var82 == null) {
            var82 = 0.0;
        }
        if (var354 == null) {
            var354 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(get6, "giggle", 0, null);
        if (contMandible6 != null) {
            contMandible6.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var354, Float);
        pivot6.centerFactorY = cast(var82, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        (cast hSprite5.addShader(new DirLighted()) : DirLighted);
        var normalMap2: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        (cast hSprite5.addShader(normalMap2) : NormalMap);
        hSprite5.get_anim().unsync();
        hSprite5.posChanged = true;
        hSprite5.scaleX = 1.0;
        hSprite5.posChanged = true;
        hSprite5.scaleY = 1.0;
        hSprite5.posChanged = true;
        hSprite5.x = var347;
        hSprite5.posChanged = true;
        hSprite5.y = var349;
        this.arMandible.push(hSprite5);
        var var388: Float = -hSprite5.scaleX;
        hSprite5.posChanged = true;
        hSprite5.scaleX = var388;
        var scale__3: h3d.Vector = normalMap2.scale__;
        scale__3.x = -1.0;
        scale__3.y = 1.0;
        scale__3.z = 1.0;
        scale__3.w = 1.0;
        hSprite5.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite5.get_anim();
        var rseed2: Rand = this.rseed;
        var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var20;
        var var28: Float = 0.2 + ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28 * (this.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.rightMandible2 = hSprite5;
        var var405: Float = this.radius * 0.55;
        var var407: Float = this.radius * 0.5;
        var get7: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var412: Null<Float> = 0.5;
        var var93: Null<Float> = cast 0;
        var contMandible7: h2d.Layers = this.contMandible;
        if (var93 == null) {
            var93 = 0.0;
        }
        if (var412 == null) {
            var412 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(get7, "giggle", 0, null);
        if (contMandible7 != null) {
            contMandible7.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(var412, Float);
        pivot7.centerFactorY = cast(var93, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (null != null) {
            hSprite6.smooth = null;
        }
        (cast hSprite6.addShader(new DirLighted()) : DirLighted);
        var normalMap3: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        (cast hSprite6.addShader(normalMap3) : NormalMap);
        hSprite6.get_anim().unsync();
        hSprite6.posChanged = true;
        hSprite6.scaleX = 0.6;
        hSprite6.posChanged = true;
        hSprite6.scaleY = 0.6;
        hSprite6.posChanged = true;
        hSprite6.x = var405;
        hSprite6.posChanged = true;
        hSprite6.y = var407;
        this.arMandible.push(hSprite6);
        var var446: Float = -hSprite6.scaleX;
        hSprite6.posChanged = true;
        hSprite6.scaleX = var446;
        var scale__4: h3d.Vector = normalMap3.scale__;
        scale__4.x = -1.0;
        scale__4.y = 1.0;
        scale__4.z = 1.0;
        scale__4.w = 1.0;
        hSprite6.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite6.get_anim();
        var rseed2: Rand = this.rseed;
        var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var20;
        var var28: Float = 0.2 + ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var28 * (this.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.rightMandible3 = hSprite6;
        var lib: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(lib, "bodyNaked", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.cont = new h2d.Layers(null);
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_MAIN);
        var var483: Null<Float> = 0.5;
        var var485: Null<Float> = 0.5;
        var cont2: h2d.Layers = this.cont;
        if (var485 == null) {
            var485 = 0.0;
        }
        if (var483 == null) {
            var483 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(lib, "carapace", 0, null);
        if (cont2 != null) {
            cont2.addChild(hSprite7);
        }
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(var483, Float);
        pivot8.centerFactorY = cast(var485, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (null != null) {
            hSprite7.smooth = null;
        }
        this.shell = hSprite7;
        var shell2: HSprite = this.shell;
        shell2.posChanged = true;
        shell2.y = -60.0;
        this.contEye = new h2d.Object<Dynamic>(this.cont);
        var var504: Null<Float> = 0.5;
        var var110: Null<Float> = 0.5;
        var contEye2: h2d.Object<Dynamic> = this.contEye;
        if (var110 == null) {
            var110 = 0.0;
        }
        if (var504 == null) {
            var504 = 0.0;
        }
        var hSprite12: HSprite = new HSprite(lib, "globe", 0, null);
        if (contEye2 != null) {
            contEye2.addChild(hSprite12);
        }
        var pivot9: SpritePivot = hSprite12.pivot;
        pivot9.centerFactorX = cast(var504, Float);
        pivot9.centerFactorY = cast(var110, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (null != null) {
            hSprite12.smooth = null;
        }
        this.orbit = hSprite12;
        var var519: Null<Float> = 0.5;
        var var115: Null<Float> = 0.5;
        var contEye3: h2d.Object<Dynamic> = this.contEye;
        if (var115 == null) {
            var115 = 0.0;
        }
        if (var519 == null) {
            var519 = 0.0;
        }
        var hSprite8: HSprite = new HSprite(lib, "iris", 0, null);
        if (contEye3 != null) {
            contEye3.addChild(hSprite8);
        }
        var pivot10: SpritePivot = hSprite8.pivot;
        pivot10.centerFactorX = cast(var519, Float);
        pivot10.centerFactorY = cast(var115, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (null != null) {
            hSprite8.smooth = null;
        }
        this.eye = hSprite8;
        var var533: Null<Float> = 0.5;
        var var121: Null<Float> = 0.5;
        var contEye4: h2d.Object<Dynamic> = this.contEye;
        if (var121 == null) {
            var121 = 0.0;
        }
        if (var533 == null) {
            var533 = 0.0;
        }
        var hSprite9: HSprite = new HSprite(lib, "reflet", 0, null);
        if (contEye4 != null) {
            contEye4.addChild(hSprite9);
        }
        var pivot11: SpritePivot = hSprite9.pivot;
        pivot11.centerFactorX = cast(var533, Float);
        pivot11.centerFactorY = cast(var121, Float);
        pivot11.usingFactor = true;
        pivot11.isUndefined = false;
        if (null != null) {
            hSprite9.smooth = null;
        }
        this.eyeReflect = hSprite9;
        var var547: Null<Float> = 0.5;
        var var127: Null<Float> = 0.5;
        var contEye5: h2d.Object<Dynamic> = this.contEye;
        if (var127 == null) {
            var127 = 0.0;
        }
        if (var547 == null) {
            var547 = 0.0;
        }
        var hSprite10: HSprite = new HSprite(lib, "peaupiere", 0, null);
        if (contEye5 != null) {
            contEye5.addChild(hSprite10);
        }
        var pivot12: SpritePivot = hSprite10.pivot;
        pivot12.centerFactorX = cast(var547, Float);
        pivot12.centerFactorY = cast(var127, Float);
        pivot12.usingFactor = true;
        pivot12.isUndefined = false;
        if (null != null) {
            hSprite10.smooth = null;
        }
        this.eyelid = hSprite10;
        var var561: Null<Float> = 0.5;
        var var133: Null<Float> = 0.5;
        var cont3: h2d.Layers = this.cont;
        if (var133 == null) {
            var133 = 0.0;
        }
        if (var561 == null) {
            var561 = 0.0;
        }
        var hSprite11: HSprite = new HSprite(lib, "mouth", 0, null);
        if (cont3 != null) {
            cont3.addChild(hSprite11);
        }
        var pivot13: SpritePivot = hSprite11.pivot;
        pivot13.centerFactorX = cast(var561, Float);
        pivot13.centerFactorY = cast(var133, Float);
        pivot13.usingFactor = true;
        pivot13.isUndefined = false;
        if (null != null) {
            hSprite11.smooth = null;
        }
        this.mouth = hSprite11;
        var mouth2: HSprite = this.mouth;
        mouth2.posChanged = true;
        mouth2.y = 65.0;
        (cast this.shell.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        (cast this.orbit.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        (cast this.eye.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        (cast this.eyelid.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        (cast this.mouth.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        (cast this.shell.addShader(new DirLighted()) : DirLighted);
        (cast this.orbit.addShader(new DirLighted()) : DirLighted);
        (cast this.eye.addShader(new DirLighted()) : DirLighted);
        (cast this.eyelid.addShader(new DirLighted()) : DirLighted);
        (cast this.mouth.addShader(new DirLighted()) : DirLighted);
        super.set_easeSpritePos(true);
        var get8: LibGroup = lib.groups.get("beholderChain");
        if (get8 == null) {
            var151 = null;
        } else {
            var151 = get8.frames[0];
        }
        this.heiChain = var151.hei;
        this.contChainTop = new h2d.Object<Dynamic>(this.cont);
        this.contChainLeft = new h2d.Object<Dynamic>(this.cont);
        var contChainLeft2: h2d.Object<Dynamic> = this.contChainLeft;
        contChainLeft2.posChanged = true;
        contChainLeft2.rotation = 1.57;
        this.contChainRight = new h2d.Object<Dynamic>(this.cont);
        var contChainRight2: h2d.Object<Dynamic> = this.contChainRight;
        contChainRight2.posChanged = true;
        contChainRight2.rotation = -1.57;
        this.chainTop = ([] : Array<HSprite>);
        this.chainLeft = ([] : Array<HSprite>);
        this.chainRight = ([] : Array<HSprite>);
        this.anchorLeft = new Anchor(this, Direction.Left);
        this.anchorRight = new Anchor(this, Direction.Right);
        this.anchorTop = new Anchor(this, Direction.Up);
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return super.getMobSprites().concat([this.leftMandible1, this.leftMandible2, this.leftMandible3, this.rightMandible1, this.rightMandible2, this.rightMandible3, this.shell, this.eyelid, this.mouth]);
    }

    public override function setSpriteParent(parent: h2d.Object<Dynamic>): Void {
        parent.addChild(this.contMandible);
        super.setSpriteParent(parent);
        parent.addChild(this.cont);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        var anim: AnimManager;
        var rseed2: Rand;
        var seed2: Float;
        var var24: Float;
        var var31: Float;
        super.onAffectChange(x, isActive);
        if (x == 24) {
            for (m in this.arMandible) {
                anim = m.get_anim();
                rseed2 = this.rseed;
                seed2 = rseed2.seed;
                var24 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var24;
                var31 = ((Std.int(var24) & 1073741823) : Int) % 10007 / 10007.0;
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = (0.2 + var31 * 0.8) * (isActive ? 0.05 : 1.0);
                }
            }
        }
        if (isActive && (x == 8 || x == 23)) {
            this.onStun();
        }
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        var anim: AnimManager;
        var rseed2: Rand;
        var seed2: Float;
        var var28: Float;
        var var40: Float;
        super.setAffectS(x, sec, val, ignoreResist);
        if (x == 133) {
            for (m in this.arMandible) {
                anim = m.get_anim();
                rseed2 = this.rseed;
                seed2 = rseed2.seed;
                var28 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var28;
                var40 = (0.2 + ((Std.int(var28) & 1073741823) : Int) % 10007 / 10007.0 * 0.8) * super.get_slowFactor();
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = var40;
                }
            }
        }
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        if (super.canBeGrabbedByHomunculus()) {
            return !super.canBeHit();
        }
        return false;
    }

    public function onStun(): Void {
        var pivot2: SpritePivot;
        var var70: LibGroup;
        var var72: LibGroup;
        var var75: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var162: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var167: LibGroup;
        var var170: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var272: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var277: LibGroup;
        var var280: FrameData;
        var var43: (Void -> Float);
        var var45: ((Float) -> Void);
        var eye2: HSprite = this.eye;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                eye2.groupName = null;
                eye2.group = null;
                eye2.frameData = null;
            }
            if (eye2.allocated && eye2.lib != null) {
                eye2.lib.removeChild(eye2);
            }
            eye2.lib = null;
            if (eye2.allocated) {
                eye2.lib.addChild(eye2);
            }
            if (eye2.pivot.isUndefined) {
                pivot2 = eye2.pivot;
                pivot2.centerFactorX = eye2.lib.defaultCenterX;
                pivot2.centerFactorY = eye2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (null != null && eye2.groupName != null) {
            eye2.groupName = null;
        }
        if (!eye2.destroyed && eye2.lib != null && eye2.groupName != null) {
            var lib3: SpriteLib = eye2.lib;
            var groupName2: String = eye2.groupName;
            if (groupName2 == null) {
                var70 = lib3.currentGroup;
            } else {
                var70 = lib3.groups.get(groupName2);
            }
            eye2.group = var70;
            var lib2: SpriteLib = eye2.lib;
            var groupName3: String = eye2.groupName;
            if (groupName3 == null) {
                var72 = lib2.currentGroup;
            } else {
                var72 = lib2.groups.get(groupName3);
            }
            if (var72 == null) {
                var75 = null;
            } else {
                var75 = var72.frames[0];
            }
            eye2.frameData = var75;
            if (eye2.frameData == null) {
                throw 'Unknown frame: ${eye2.groupName}(${0})';
            }
            if (eye2.rawTile == null) {
                eye2.rawTile = eye2.lib.pages[eye2.frameData.page].clone();
            } else {
                eye2.rawTile.setTexture(eye2.lib.pages[eye2.frameData.page].innerTex);
            }
            if (eye2.lastPage != eye2.frameData.page && eye2.onPageChange != null) {
                eye2.onPageChange();
            }
            eye2.lastPage = eye2.frameData.page;
            eye2.setFrame(0);
        } else {
            eye2.setEmptyTexture();
        }
        if (this.dashAtk != null) {
            this.dashAtk.interrupt();
        }
        if (this.speedDash != null) {
            this.endDash(true);
        }
        if (this.shootSpikesAtk != null) {
            this.shootSpikesAtk.interrupt();
        }
        if (this.cd.fastCheck.exists(-1660944384)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1660944384);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.isAttacking = false;
            var eye3: HSprite = this.eye;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (null == null) {
                    eye3.groupName = null;
                    eye3.group = null;
                    eye3.frameData = null;
                }
                if (eye3.allocated && eye3.lib != null) {
                    eye3.lib.removeChild(eye3);
                }
                eye3.lib = null;
                if (eye3.allocated) {
                    eye3.lib.addChild(eye3);
                }
                if (eye3.pivot.isUndefined) {
                    pivot3 = eye3.pivot;
                    pivot3.centerFactorX = eye3.lib.defaultCenterX;
                    pivot3.centerFactorY = eye3.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (null != null && eye3.groupName != null) {
                eye3.groupName = null;
            }
            if (!eye3.destroyed && eye3.lib != null && eye3.groupName != null) {
                lib4 = eye3.lib;
                groupName4 = eye3.groupName;
                if (groupName4 == null) {
                    var162 = lib4.currentGroup;
                } else {
                    var162 = lib4.groups.get(groupName4);
                }
                eye3.group = var162;
                lib5 = eye3.lib;
                groupName5 = eye3.groupName;
                if (groupName5 == null) {
                    var167 = lib5.currentGroup;
                } else {
                    var167 = lib5.groups.get(groupName5);
                }
                if (var167 == null) {
                    var170 = null;
                } else {
                    var170 = var167.frames[0];
                }
                eye3.frameData = var170;
                if (eye3.frameData == null) {
                    throw 'Unknown frame: ${eye3.groupName}(${0})';
                }
                if (eye3.rawTile == null) {
                    eye3.rawTile = eye3.lib.pages[eye3.frameData.page].clone();
                } else {
                    eye3.rawTile.setTexture(eye3.lib.pages[eye3.frameData.page].innerTex);
                }
                if (eye3.lastPage != eye3.frameData.page && eye3.onPageChange != null) {
                    eye3.onPageChange();
                }
                eye3.lastPage = eye3.frameData.page;
                eye3.setFrame(0);
            } else {
                eye3.setEmptyTexture();
            }
            this.shootSpikesAtk.startCooldown(null);
            this.setGlobalCD();
        }
        if (this.megaShootSpikesAtk != null) {
            this.megaShootSpikesAtk.interrupt();
        }
        if (this.cd.fastCheck.exists(-1671430144)) {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1671430144);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            this.megaShootSpikesAtk.startCooldown(null);
            this.isAttacking = false;
            var eye4: HSprite = this.eye;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (null == null) {
                    eye4.groupName = null;
                    eye4.group = null;
                    eye4.frameData = null;
                }
                if (eye4.allocated && eye4.lib != null) {
                    eye4.lib.removeChild(eye4);
                }
                eye4.lib = null;
                if (eye4.allocated) {
                    eye4.lib.addChild(eye4);
                }
                if (eye4.pivot.isUndefined) {
                    pivot4 = eye4.pivot;
                    pivot4.centerFactorX = eye4.lib.defaultCenterX;
                    pivot4.centerFactorY = eye4.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if (null != null && eye4.groupName != null) {
                eye4.groupName = null;
            }
            if (!eye4.destroyed && eye4.lib != null && eye4.groupName != null) {
                lib6 = eye4.lib;
                groupName6 = eye4.groupName;
                if (groupName6 == null) {
                    var272 = lib6.currentGroup;
                } else {
                    var272 = lib6.groups.get(groupName6);
                }
                eye4.group = var272;
                lib7 = eye4.lib;
                groupName7 = eye4.groupName;
                if (groupName7 == null) {
                    var277 = lib7.currentGroup;
                } else {
                    var277 = lib7.groups.get(groupName7);
                }
                if (var277 == null) {
                    var280 = null;
                } else {
                    var280 = var277.frames[0];
                }
                eye4.frameData = var280;
                if (eye4.frameData == null) {
                    throw 'Unknown frame: ${eye4.groupName}(${0})';
                }
                if (eye4.rawTile == null) {
                    eye4.rawTile = eye4.lib.pages[eye4.frameData.page].clone();
                } else {
                    eye4.rawTile.setTexture(eye4.lib.pages[eye4.frameData.page].innerTex);
                }
                if (eye4.lastPage != eye4.frameData.page && eye4.onPageChange != null) {
                    eye4.onPageChange();
                }
                eye4.lastPage = eye4.frameData.page;
                eye4.setFrame(0);
            } else {
                eye4.setEmptyTexture();
            }
            this.setGlobalCD();
            this.setPlatformsState(false);
            this._level.viewport.track(this._level.game.hero, null);
            var viewport2: Viewport = this._level.viewport;
            var defaultZoom2: Float = this.defaultZoom;
            var tw2: Tweenie = viewport2.tw;
            var var42: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var42 == null) {
                var43 = null;
            } else {
                var43 = () -> cast(var42(), Float);
            }
            var var44: ((Dynamic) -> Void) = (eye2) -> viewport2.set_zoom(cast(eye2, Float));
            var45 = var44;
            tw2.create_(var43, var45, null, defaultZoom2, null, 500.0).update(viewport2.updateSizes);
        }
        if (this.shockAtk != null) {
            this.shockAtk.interrupt();
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(-1654652928);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        for (s in this.oldSkills) {
            if (s.isReady()) {
                s.startCooldown(null);
            }
        }
        this.setGlobalCD();
    }

    public override function set_sprAlpha(v: Float): Float {
        if (this.cont != null) {
            this.cont.alpha = v;
        }
        if (this.contMandible != null) {
            this.contMandible.alpha = v;
        }
        return super.set_sprAlpha(v);
    }

    public override function initSkills(): Void {
        var var111: Float;
        super.initSkills();
        var destX: Array<Float> = [0.0];
        var destY: Array<Float> = [0.0];
        var spotDest: Array<tool.CPoint> = [null];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dash");
        this.dashAtk = super.createOldSkill("dash", null);
        this.dashAtk.setTimers(inf.charge, inf.coolDown, null);
        this.dashAtk.useSoundsFromMob(inf);
        this.dashAtk.dynOnChargeStart = () -> {
        var cx3: Float;
        var cy3: Float;
        var var151: Float;
        var cx4: Float;
        var cy4: Float;
        var var36: Bool;
        var pivot2: SpritePivot;
        var var276: LibGroup;
        var var279: LibGroup;
        var var282: FrameData;
        this.move.stop();
        this.lastSkillUsed = this.dashAtk;
        var heroCx: Int = this._level.game.hero.cx;
        var heroCy: Int = this._level.game.hero.cy;
        var gameHero2: en.Hero = this._level.game.hero;
        var gameHero: en.Hero = this._level.game.hero;
        var var117: Float = Math.atan2((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (gameHero.cx + gameHero.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var var129: Float = Math.cos(var117) * 50.0;
        var var131: Int = Std.int(cx2 + var129);
        var var134: Float = Math.sin(var117) * 50.0;
        var var137: Int = Std.int(cy2 + var134);
        var var23: tool.CPoint = null;
        for (var28 in this.availableSquares) {
            if (var23 != null) {
                cx3 = var28.cx;
                cy3 = var28.cy;
                var151 = Math.sqrt((cx3 - var131) * (cx3 - var131) + (cy3 - var137) * (cy3 - var137));
                cx4 = var23.cx;
                cy4 = var23.cy;
                var36 = var151 < Math.sqrt((cx4 - var131) * (cx4 - var131) + (cy4 - var137) * (cy4 - var137));
            } else {
                var36 = true;
            }
            if (var36) {
                var23 = var28;
            }
        }
        var var27: Array<tool.CPoint> = spotDest;
        var27[0] = var23;
        var var41: Array<Float> = destX;
        var var170: tool.CPoint = spotDest[0];
        var41[0] = (var170.cx + 0.5) * 24.0;
        var var182: Array<Float> = destY;
        var var187: tool.CPoint = spotDest[0];
        var182[0] = (var187.cy + 0.5) * 24.0;
        var ang: Float = Math.atan2(destY[0] - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), destX[0] - (this.cx + this.xr) * 24.0);
        var eye2: HSprite = this.eye;
        var var241: Float = Math.cos(ang) * this.radius;
        var var247: Float = Math.sin(ang) * this.radius;
        eye2.posChanged = true;
        eye2.x = var241 * 0.2;
        eye2.posChanged = true;
        eye2.y = var247 * 0.2;
        var eye3: HSprite = this.eye;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                eye3.groupName = null;
                eye3.group = null;
                eye3.frameData = null;
            }
            if (eye3.allocated && eye3.lib != null) {
                eye3.lib.removeChild(eye3);
            }
            eye3.lib = null;
            if (eye3.allocated) {
                eye3.lib.addChild(eye3);
            }
            if (eye3.pivot.isUndefined) {
                pivot2 = eye3.pivot;
                pivot2.centerFactorX = eye3.lib.defaultCenterX;
                pivot2.centerFactorY = eye3.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (null != null && eye3.groupName != null) {
            eye3.groupName = null;
        }
        if (!eye3.destroyed && eye3.lib != null && eye3.groupName != null) {
            var lib3: SpriteLib = eye3.lib;
            var groupName2: String = eye3.groupName;
            if (groupName2 == null) {
                var276 = lib3.currentGroup;
            } else {
                var276 = lib3.groups.get(groupName2);
            }
            eye3.group = var276;
            var lib2: SpriteLib = eye3.lib;
            var groupName3: String = eye3.groupName;
            if (groupName3 == null) {
                var279 = lib2.currentGroup;
            } else {
                var279 = lib2.groups.get(groupName3);
            }
            if (var279 == null) {
                var282 = null;
            } else {
                var282 = var279.frames[1];
            }
            eye3.frameData = var282;
            if (eye3.frameData == null) {
                throw 'Unknown frame: ${eye3.groupName}(${1})';
            }
            if (eye3.rawTile == null) {
                eye3.rawTile = eye3.lib.pages[eye3.frameData.page].clone();
            } else {
                eye3.rawTile.setTexture(eye3.lib.pages[eye3.frameData.page].innerTex);
            }
            if (eye3.lastPage != eye3.frameData.page && eye3.onPageChange != null) {
                eye3.onPageChange();
            }
            eye3.lastPage = eye3.frameData.page;
            eye3.setFrame(1);
        } else {
            eye3.setEmptyTexture();
        }
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, null, null);
        this.dashAtk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        this.dashAtk.dynOnCharging = (__anon_29005).bind(__ClosureCtx_14472.Ctx(destX, destY, this), _);
        this.dashAtk.dynOnExecute = (__anon_29006).bind(__ClosureCtx_14474.Ctx(destX, destY, inf, this), _);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spikesShoot");
        this.shootSpikesAtk = super.createOldSkill("spikesShoot", null);
        this.shootSpikesAtk.setTimers(inf1.charge, inf1.coolDown, null);
        this.shootSpikesAtk.useSoundsFromMob(inf1);
        this.shootSpikesAtk.dynOnChargeStart = function() {
        this.move.stop();
        this.lastSkillUsed = this.shootSpikesAtk;
        this.isAttacking = true;
        this.curNumShootSpikes = this.numShootSpikes;
        this.shootSpikesAtk.playChargeSfx(null, null, false, 0.0, null);
    };
        this.shootSpikesAtk.dynOnCharging = function(r: Float) {
        var var7: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        if (arg0Cd.fastCheck.exists(-1650458624)) {
            var7 = true;
        } else {
            var var19: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1650458624);
            if (get2 == null || var19 >= get2.frames || !false) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1650458624, var19);
                        arg0Cd.fastCheck.set(-1650458624, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var7 = false;
        }
        if (!var7) {
            this._level.fx.chargeDashBeholder(this, r, this.radius * 2.0, 1826069);
        }
    };
        this.shootSpikesAtk.dynOnExecute = (_arg) -> this.shootSpikes();
        this.shootSpikesAtk.dynOnInterrupt = (r) -> this.isAttacking = false;
        var tentaclesInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("tentacles");
        this.tentaclesAtk = super.createOldSkill("tentacles", null);
        this.tentaclesAtk.setTimers(tentaclesInf.charge, tentaclesInf.coolDown, null);
        this.tentaclesAtk.ignoreInterrupt = true;
        this.tentaclesAtk.dynOnExecute = function(_arg: Float) {
        var nb: Int = 1;
        if (this.tentaclesAtk.data != null) {
            nb = cast(this.tentaclesAtk.data, Int);
        }
        var hasSweep: Bool = nb > 3;
        this.createTentacles(nb, hasSweep);
    };
        var numTime: Int = 20;
        inf = super.getOldSkillInfos("megaSpikesShoot");
        this.megaShootSpikesAtk = super.createOldSkill("megaSpikesShoot", null);
        this.megaShootSpikesAtk.setTimers(inf.charge, inf.coolDown, null);
        this.megaShootSpikesAtk.useSoundsFromMob(inf);
        this.megaShootSpikesAtk.dynOnExecute = (__anon_29013).bind(__ClosureCtx_14478.Ctx(this, numTime), _);
        this.megaShootSpikesAtk.dynOnInterrupt = (r) -> this.setPlatformsState(false);
        if (this.bossLevel < 3) {
            return;
        }
        inf = super.getOldSkillInfos("shock");
        this.shockArea = new tool.Area(this.radius + inf.radius * 24.0, null);
        this.shockArea.setRelativePos(this, 0.0, 0.0);
        this.shockAtk = super.createOldSkill("shock", null);
        var shockAtk2: OldSkill = this.shockAtk;
        var infCharge: Float = inf.charge;
        var infCoolDown: Float = inf.coolDown;
        if (this.bossRushModifiers.enabled) {
            var111 = this.bossRushModifiers.shockAtkMult;
        } else {
            var111 = 1.0;
        }
        shockAtk2.setTimers(infCharge, infCoolDown * var111, null);
        this.shockAtk.useSoundsFromMob(inf);
        this.shockAtk.dynOnChargeStart = () -> {
        this.move.stop();
        this.shockAtk.playChargeSfx(null, null, false, 0.0, null);
        this.lastSkillUsed = this.shockAtk;
        this._level.fx.warningShockBeholder((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius + inf.radius * 1.1 * 24.0, 15466502);
        return;
    };
        this.shockAtk.dynOnExecute = (__anon_29018).bind(__ClosureCtx_14480.Ctx(this, inf), _);
    }

    public function spikesAreaTouched(): Array<Entity> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var15: Float;
        var relativeTo2: Entity;
        var var62: Float;
        var relativeTo3: Entity;
        var var20: Bool;
        var var93: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var24: Bool;
        var var151: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var32: Bool;
        var var213: Float;
        var relativeTo8: Entity;
        var var239: Float;
        var relativeTo9: Entity;
        var var264: Bool;
        var var266: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var319: Bool;
        var var321: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var14: Float;
        var relativeTo14: Entity;
        var var394: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var436: Float;
        var var446: Float;
        var var474: Float;
        var relativeTo17: Entity;
        var var504: Float;
        var relativeTo18: Entity;
        var var532: Bool;
        var var535: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var590: Bool;
        var var593: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var ar: Array<Entity> = ([] : Array<Entity>);
        if (this._team == null) {
            e = null;
        } else {
            var var27: tool.Team = this._team;
            e = var27.opponentsIterator.reset(var27);
        }
        while (e.hasNext()) {
            e1 = e.next();
            var shockArea2: tool.Area = this.shockArea;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (shockArea2.isCircle) {
                        if (shockArea2.relativeTo == null) {
                            var15 = shockArea2.x;
                        } else {
                            relativeTo2 = shockArea2.relativeTo;
                            var15 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                        }
                        if (var15 >= (e1.cx + e1.xr) * 24.0 - e1.radius - shockArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (shockArea2.relativeTo == null) {
                                var62 = shockArea2.x;
                            } else {
                                relativeTo3 = shockArea2.relativeTo;
                                var62 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                            }
                            var20 = var62 < (e1.cx + e1.xr) * 24.0 + e1.radius + shockArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            if (shockArea2.relativeTo == null) {
                                var93 = shockArea2.y;
                            } else {
                                if (shockArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = shockArea2.relativeTo;
                                    var93 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                                } else {
                                    relativeTo5 = shockArea2.relativeTo;
                                    var93 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + shockArea2.y;
                                }
                            }
                            var24 = var93 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - shockArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            if (shockArea2.relativeTo == null) {
                                var151 = shockArea2.y;
                            } else {
                                if (shockArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = shockArea2.relativeTo;
                                    var151 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                                } else {
                                    relativeTo7 = shockArea2.relativeTo;
                                    var151 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + shockArea2.y;
                                }
                            }
                            var32 = var151 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + shockArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var32 = false;
                        }
                    } else {
                        if (shockArea2.relativeTo == null) {
                            var213 = shockArea2.x;
                        } else {
                            relativeTo8 = shockArea2.relativeTo;
                            var213 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                        }
                        if (var213 >= (e1.cx + e1.xr) * 24.0 - e1.radius - shockArea2.widPx * 0.5) {
                            if (shockArea2.relativeTo == null) {
                                var239 = shockArea2.x;
                            } else {
                                relativeTo9 = shockArea2.relativeTo;
                                var239 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                            }
                            var264 = var239 < (e1.cx + e1.xr) * 24.0 + e1.radius + shockArea2.widPx * 0.5;
                        } else {
                            var264 = false;
                        }
                        if (var264) {
                            if (shockArea2.relativeTo == null) {
                                var266 = shockArea2.y;
                            } else {
                                if (shockArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = shockArea2.relativeTo;
                                    var266 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                                } else {
                                    relativeTo11 = shockArea2.relativeTo;
                                    var266 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + shockArea2.y;
                                }
                            }
                            var319 = var266 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - shockArea2.heiPx * 0.5;
                        } else {
                            var319 = false;
                        }
                        if (var319) {
                            if (shockArea2.relativeTo == null) {
                                var321 = shockArea2.y;
                            } else {
                                if (shockArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = shockArea2.relativeTo;
                                    var321 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                                } else {
                                    relativeTo13 = shockArea2.relativeTo;
                                    var321 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + shockArea2.y;
                                }
                            }
                            var32 = var321 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + shockArea2.heiPx * 0.5;
                        } else {
                            var32 = false;
                        }
                    }
                } else {
                    if (shockArea2.isCircle) {
                        if (shockArea2.relativeTo == null) {
                            var14 = shockArea2.x;
                        } else {
                            relativeTo14 = shockArea2.relativeTo;
                            var14 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                        }
                        if (shockArea2.relativeTo == null) {
                            var394 = shockArea2.y;
                        } else {
                            if (shockArea2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = shockArea2.relativeTo;
                                var394 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                            } else {
                                relativeTo16 = shockArea2.relativeTo;
                                var394 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + shockArea2.y;
                            }
                        }
                        var436 = (e1.cx + e1.xr) * 24.0;
                        var446 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var32 = (var14 - var436) * (var14 - var436) + (var394 - var446) * (var394 - var446) <= (shockArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (shockArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        if (shockArea2.relativeTo == null) {
                            var474 = shockArea2.x;
                        } else {
                            relativeTo17 = shockArea2.relativeTo;
                            var474 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                        }
                        if ((e1.cx + e1.xr) * 24.0 >= var474 - shockArea2.widPx * 0.5 - e1.radius * 0.75) {
                            if (shockArea2.relativeTo == null) {
                                var504 = shockArea2.x;
                            } else {
                                relativeTo18 = shockArea2.relativeTo;
                                var504 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + shockArea2.x * shockArea2.relativeTo.dir;
                            }
                            var532 = (e1.cx + e1.xr) * 24.0 < var504 + shockArea2.widPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var532 = false;
                        }
                        if (var532) {
                            if (shockArea2.relativeTo == null) {
                                var535 = shockArea2.y;
                            } else {
                                if (shockArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = shockArea2.relativeTo;
                                    var535 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                                } else {
                                    relativeTo20 = shockArea2.relativeTo;
                                    var535 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + shockArea2.y;
                                }
                            }
                            var590 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var535 - shockArea2.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            var590 = false;
                        }
                        if (var590) {
                            if (shockArea2.relativeTo == null) {
                                var593 = shockArea2.y;
                            } else {
                                if (shockArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = shockArea2.relativeTo;
                                    var593 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - shockArea2.relativeTo.hei * 0.5 + shockArea2.y;
                                } else {
                                    relativeTo22 = shockArea2.relativeTo;
                                    var593 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + shockArea2.y;
                                }
                            }
                            var32 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var593 + shockArea2.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            var32 = false;
                        }
                    }
                }
            } else {
                var32 = false;
            }
            if (var32) {
                ar.push(e1);
            }
        }
        return ar;
    }

    public function deleteAllSpikes(): Void {
        for (sp in (cast pr.Level.inlineL41(this._level.entitiesByClass, 39940) : Array<en.bu.BeholderSpike>)) {
            sp.destroy();
        }
    }

    public function shootSpikes(): Void {
        var atk: tool.atk.AttackData;
        var var73: Float;
        var var80: Float;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var110: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var113: LibGroup;
        var var116: FrameData;
        var cdInst: tool.Cooldown.CdInst;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spikesShoot");
        this.curNumShootSpikes--;
        var hasOffset: Bool = (this.curNumShootSpikes : Int) % 2 != 0;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.x = 0.0;
        eye2.posChanged = true;
        eye2.y = 0.0;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_shot.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        var num: Int = this.numSpikesThrowed * 2;
        for (i in 0...num) {
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var73 = Math.PI * 2.0 / num * i;
            if (hasOffset) {
                var80 = Math.PI * 2.0 / num / 2.0;
            } else {
                var80 = 0.0;
            }
            (new en.bu.BeholderSpike(this, atk, var73 + var80)).init();
        }
        if (this.curNumShootSpikes == 0) {
            super.lockAiS(inf.lockAiAfter);
            this.isAttacking = false;
            var eye3: HSprite = this.eye;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (null == null) {
                    eye3.groupName = null;
                    eye3.group = null;
                    eye3.frameData = null;
                }
                if (eye3.allocated && eye3.lib != null) {
                    eye3.lib.removeChild(eye3);
                }
                eye3.lib = null;
                if (eye3.allocated) {
                    eye3.lib.addChild(eye3);
                }
                if (eye3.pivot.isUndefined) {
                    pivot2 = eye3.pivot;
                    pivot2.centerFactorX = eye3.lib.defaultCenterX;
                    pivot2.centerFactorY = eye3.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (null != null && eye3.groupName != null) {
                eye3.groupName = null;
            }
            if (!eye3.destroyed && eye3.lib != null && eye3.groupName != null) {
                lib3 = eye3.lib;
                groupName2 = eye3.groupName;
                if (groupName2 == null) {
                    var110 = lib3.currentGroup;
                } else {
                    var110 = lib3.groups.get(groupName2);
                }
                eye3.group = var110;
                lib2 = eye3.lib;
                groupName3 = eye3.groupName;
                if (groupName3 == null) {
                    var113 = lib2.currentGroup;
                } else {
                    var113 = lib2.groups.get(groupName3);
                }
                if (var113 == null) {
                    var116 = null;
                } else {
                    var116 = var113.frames[0];
                }
                eye3.frameData = var116;
                if (eye3.frameData == null) {
                    throw 'Unknown frame: ${eye3.groupName}(${0})';
                }
                if (eye3.rawTile == null) {
                    eye3.rawTile = eye3.lib.pages[eye3.frameData.page].clone();
                } else {
                    eye3.rawTile.setTexture(eye3.lib.pages[eye3.frameData.page].innerTex);
                }
                if (eye3.lastPage != eye3.frameData.page && eye3.onPageChange != null) {
                    eye3.onPageChange();
                }
                eye3.lastPage = eye3.frameData.page;
                eye3.setFrame(0);
            } else {
                eye3.setEmptyTexture();
            }
            this.shootSpikesAtk.startCooldown(null);
            this.setGlobalCD();
        } else {
            var cd2: tool.Cooldown = this.cd;
            var var162: Float = Math.ffloor(cast(inf.props.triggerDelay, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1660944384);
            if (get2 == null || var162 >= get2.frames || !false) {
                if (var162 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var162;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1660944384, var162);
                        cd2.fastCheck.set(-1660944384, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function shootSpikesMega(): Void {
        var atk: tool.atk.AttackData;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var113: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var116: LibGroup;
        var var119: FrameData;
        var var56: (Void -> Float);
        var var58: ((Float) -> Void);
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var214: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var219: LibGroup;
        var var222: FrameData;
        var cdInst: tool.Cooldown.CdInst;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("megaSpikesShoot");
        this.curNumShootSpikes--;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_shot.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        var numSpikesThrowed2: Int = this.numSpikesThrowed;
        for (i in 0...numSpikesThrowed2) {
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            (new en.bu.BeholderSpike(this, atk, Math.PI / (this.numSpikesThrowed + 1) * (i + 1))).init();
        }
        if (this.curNumShootSpikes == 0) {
            this.megaShootSpikesAtk.startCooldown(null);
            this.isAttacking = false;
            var eye2: HSprite = this.eye;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (null == null) {
                    eye2.groupName = null;
                    eye2.group = null;
                    eye2.frameData = null;
                }
                if (eye2.allocated && eye2.lib != null) {
                    eye2.lib.removeChild(eye2);
                }
                eye2.lib = null;
                if (eye2.allocated) {
                    eye2.lib.addChild(eye2);
                }
                if (eye2.pivot.isUndefined) {
                    pivot2 = eye2.pivot;
                    pivot2.centerFactorX = eye2.lib.defaultCenterX;
                    pivot2.centerFactorY = eye2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (null != null && eye2.groupName != null) {
                eye2.groupName = null;
            }
            if (!eye2.destroyed && eye2.lib != null && eye2.groupName != null) {
                lib3 = eye2.lib;
                groupName2 = eye2.groupName;
                if (groupName2 == null) {
                    var113 = lib3.currentGroup;
                } else {
                    var113 = lib3.groups.get(groupName2);
                }
                eye2.group = var113;
                lib2 = eye2.lib;
                groupName3 = eye2.groupName;
                if (groupName3 == null) {
                    var116 = lib2.currentGroup;
                } else {
                    var116 = lib2.groups.get(groupName3);
                }
                if (var116 == null) {
                    var119 = null;
                } else {
                    var119 = var116.frames[0];
                }
                eye2.frameData = var119;
                if (eye2.frameData == null) {
                    throw 'Unknown frame: ${eye2.groupName}(${0})';
                }
                if (eye2.rawTile == null) {
                    eye2.rawTile = eye2.lib.pages[eye2.frameData.page].clone();
                } else {
                    eye2.rawTile.setTexture(eye2.lib.pages[eye2.frameData.page].innerTex);
                }
                if (eye2.lastPage != eye2.frameData.page && eye2.onPageChange != null) {
                    eye2.onPageChange();
                }
                eye2.lastPage = eye2.frameData.page;
                eye2.setFrame(0);
            } else {
                eye2.setEmptyTexture();
            }
            this.setGlobalCD();
            this.setPlatformsState(false);
            this._level.viewport.track(this._level.game.hero, null);
            var viewport2: Viewport = this._level.viewport;
            var defaultZoom2: Float = this.defaultZoom;
            var tw2: Tweenie = viewport2.tw;
            var var55: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var55 == null) {
                var56 = null;
            } else {
                var56 = () -> cast(var55(), Float);
            }
            var var57: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var58 = var57;
            tw2.create_(var56, var58, null, defaultZoom2, null, 500.0).update(viewport2.updateSizes);
        } else {
            var var167: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            for (var67 in this.availableSquares) {
                if (this.initialY / 24.0 - 5.0 >= var67.cy) {
                    var167.push(var67);
                }
            }
            var spotDest: tool.CPoint = this.rseed.arrayPick((cast var167 : Array<Dynamic>));
            this.isAttacking = true;
            var eye3: HSprite = this.eye;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (null == null) {
                    eye3.groupName = null;
                    eye3.group = null;
                    eye3.frameData = null;
                }
                if (eye3.allocated && eye3.lib != null) {
                    eye3.lib.removeChild(eye3);
                }
                eye3.lib = null;
                if (eye3.allocated) {
                    eye3.lib.addChild(eye3);
                }
                if (eye3.pivot.isUndefined) {
                    pivot3 = eye3.pivot;
                    pivot3.centerFactorX = eye3.lib.defaultCenterX;
                    pivot3.centerFactorY = eye3.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (null != null && eye3.groupName != null) {
                eye3.groupName = null;
            }
            if (!eye3.destroyed && eye3.lib != null && eye3.groupName != null) {
                lib4 = eye3.lib;
                groupName4 = eye3.groupName;
                if (groupName4 == null) {
                    var214 = lib4.currentGroup;
                } else {
                    var214 = lib4.groups.get(groupName4);
                }
                eye3.group = var214;
                lib5 = eye3.lib;
                groupName5 = eye3.groupName;
                if (groupName5 == null) {
                    var219 = lib5.currentGroup;
                } else {
                    var219 = lib5.groups.get(groupName5);
                }
                if (var219 == null) {
                    var222 = null;
                } else {
                    var222 = var219.frames[2];
                }
                eye3.frameData = var222;
                if (eye3.frameData == null) {
                    throw 'Unknown frame: ${eye3.groupName}(${2})';
                }
                if (eye3.rawTile == null) {
                    eye3.rawTile = eye3.lib.pages[eye3.frameData.page].clone();
                } else {
                    eye3.rawTile.setTexture(eye3.lib.pages[eye3.frameData.page].innerTex);
                }
                if (eye3.lastPage != eye3.frameData.page && eye3.onPageChange != null) {
                    eye3.onPageChange();
                }
                eye3.lastPage = eye3.frameData.page;
                eye3.setFrame(2);
            } else {
                eye3.setEmptyTexture();
            }
            var destX: Int = spotDest.cx;
            var destY: Int = spotDest.cy;
            this.dashTo(destX * 24, destY * 24, cast(inf.props.triggerDelay, Float), null);
            var cd2: tool.Cooldown = this.cd;
            var var287: Float = Math.ffloor(cast(inf.props.triggerDelay, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1671430144);
            if (get2 == null || var287 >= get2.frames || !false) {
                if (var287 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var287;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1671430144, var287);
                        cd2.fastCheck.set(-1671430144, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function dashTo(destX: Float, destY: Float, speed: Float, cb: (Void -> Void)): Void {
        this.move.stop();
        this.angDash = Math.atan2(destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), destX - (this.cx + this.xr) * 24.0);
        this.tX = destX;
        this.tY = destY;
        this.speedDash = speed;
        this.onEndDash = cb;
    }

    public function endDash(aborted: Bool): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var17: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var64: LibGroup;
        var var22: FrameData;
        var cdInst: tool.Cooldown.CdInst;
        var pivot3: SpritePivot;
        var var175: LibGroup;
        var var180: LibGroup;
        var var183: FrameData;
        if (aborted) {
            this.hasSpikesOut = false;
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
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
            if (spr2.groupName != "bodyNaked") {
                spr2.groupName = "bodyNaked";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var17 = lib3.currentGroup;
                } else {
                    var17 = lib3.groups.get(groupName2);
                }
                spr2.group = var17;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var64 = lib2.currentGroup;
                } else {
                    var64 = lib2.groups.get(groupName3);
                }
                if (var64 == null) {
                    var22 = null;
                } else {
                    var22 = var64.frames[0];
                }
                spr2.frameData = var22;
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
        } else {
            this._level.viewport.shakeS(Math.abs(Math.cos(Math.atan2(this.dy + this.bdy, this.dx + this.bdx))), Math.abs(Math.sin(Math.atan2(this.dy + this.bdy, this.dx + this.bdx))), 1.0);
            var cd2: tool.Cooldown = this.cd;
            var var124: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1656750080);
            if (get2 == null || var124 >= get2.frames || !false) {
                if (var124 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var124;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1656750080, var124);
                        cd2.fastCheck.set(-1656750080, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        this.dx = this.dy = 0.0;
        this.speedDash = null;
        var eye2: HSprite = this.eye;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                eye2.groupName = null;
                eye2.group = null;
                eye2.frameData = null;
            }
            if (eye2.allocated && eye2.lib != null) {
                eye2.lib.removeChild(eye2);
            }
            eye2.lib = null;
            if (eye2.allocated) {
                eye2.lib.addChild(eye2);
            }
            if (eye2.pivot.isUndefined) {
                pivot3 = eye2.pivot;
                pivot3.centerFactorX = eye2.lib.defaultCenterX;
                pivot3.centerFactorY = eye2.lib.defaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (null != null && eye2.groupName != null) {
            eye2.groupName = null;
        }
        if (!eye2.destroyed && eye2.lib != null && eye2.groupName != null) {
            var lib4: SpriteLib = eye2.lib;
            var groupName4: String = eye2.groupName;
            if (groupName4 == null) {
                var175 = lib4.currentGroup;
            } else {
                var175 = lib4.groups.get(groupName4);
            }
            eye2.group = var175;
            var lib5: SpriteLib = eye2.lib;
            var groupName5: String = eye2.groupName;
            if (groupName5 == null) {
                var180 = lib5.currentGroup;
            } else {
                var180 = lib5.groups.get(groupName5);
            }
            if (var180 == null) {
                var183 = null;
            } else {
                var183 = var180.frames[0];
            }
            eye2.frameData = var183;
            if (eye2.frameData == null) {
                throw 'Unknown frame: ${eye2.groupName}(${0})';
            }
            if (eye2.rawTile == null) {
                eye2.rawTile = eye2.lib.pages[eye2.frameData.page].clone();
            } else {
                eye2.rawTile.setTexture(eye2.lib.pages[eye2.frameData.page].innerTex);
            }
            if (eye2.lastPage != eye2.frameData.page && eye2.onPageChange != null) {
                eye2.onPageChange();
            }
            eye2.lastPage = eye2.frameData.page;
            eye2.setFrame(0);
        } else {
            eye2.setEmptyTexture();
        }
    }

    public function setGlobalCD(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor((cast 1) * this.multGlobalCD * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1665138688);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1665138688, var20);
                    cd2.fastCheck.set(-1665138688, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.get_mvFly().onTargetReached = function() {
        var cdInst: tool.Cooldown.CdInst;
        var var20: Float = this.dy * 5.0;
        var arg0DxChainLR: Float = this.dxChainLR;
        if ((arg0DxChainLR < 0.0 ? -arg0DxChainLR : arg0DxChainLR) < (var20 < 0.0 ? -var20 : var20)) {
            this.dxChainLR = this.dy * 5.0;
        }
        var var28: Float = this.dx * 5.0;
        var arg0DxChainTop: Float = this.dxChainTop;
        if ((arg0DxChainTop < 0.0 ? -arg0DxChainTop : arg0DxChainTop) < (var28 < 0.0 ? -var28 : var28)) {
            this.dxChainTop = this.dx * 5.0;
        }
        this.move.stop();
        var arg0Cd: tool.Cooldown = this.cd;
        var var54: Float = Math.ffloor((this.bossLevel == 1 ? 2.0 : (this.bossLevel != 2 && this.bossLevel != 3 ? (this.bossLevel != 4 && this.bossLevel != 5 ? (this.bossLevel != 6 && this.bossLevel != 7 ? 2.0 : 1.25) : 1.5) : 1.75)) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1663041536);
        if (get2 == null || var54 >= get2.frames || !false) {
            if (var54 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var54;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1663041536, var54);
                    arg0Cd.fastCheck.set(-1663041536, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    };
    }

    public override function behaviourAi(): Void {
        var var77: Float;
        var var83: Float;
        var var87: Float;
        var var90: Float;
        var var104: Array<tool.CPoint>;
        var var114: Float;
        var var122: Float;
        var var126: Float;
        var var130: Float;
        var destMove: tool.CPoint;
        var rseed2: Rand;
        var var159: Float;
        var var172: Float;
        var rseed5: Rand;
        var var226: Float;
        var rseed4: Rand;
        var var204: Float;
        var rseed3: Rand;
        var var182: Float;
        var var249: Bool;
        var cd2: tool.Cooldown;
        var var267: Float;
        var var32: Bool;
        var var275: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var342: Array<tool.CPoint>;
        var gameHero: en.Hero;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var354: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var358: Float;
        var hei2: Float;
        var var362: Float;
        var var366: Float;
        var var370: Float;
        var spotDest: tool.CPoint;
        var destX: Float;
        var destY: Float;
        var ang: Float;
        var eye2: HSprite;
        var var414: Float;
        var var419: Float;
        var eye3: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var448: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var451: LibGroup;
        var var454: FrameData;
        super.setAttackTarget(this.nemesisTarget);
        if (this.isDying || this.life <= 0 || this.speedDash != null || this.bHidden || super.hasSkillCharging() || this.hasSpikesOut || this.isAttacking || this.cd.fastCheck.exists(-1654652928)) {
            return;
        }
        if (!super.get_mvFly().hasTarget() && !this.cd.fastCheck.exists(-1663041536)) {
            var var12: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            for (var18 in this.availableSquares) {
                var77 = this.cx + this.xr;
                var83 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var87 = var18.cx + 0.5;
                var90 = var18.cy + 0.5;
                if (Math.sqrt((var77 - var87) * (var77 - var87) + (var83 - var90) * (var83 - var90)) >= 5.0) {
                    var12.push(var18);
                }
            }
            if (var12.length == 0) {
                var104 = ([] : Array<tool.CPoint>);
                for (var108 in this.availableSquares) {
                    var114 = this.cx + this.xr;
                    var122 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var126 = var108.cx + 0.5;
                    var130 = var108.cy + 0.5;
                    if (Math.sqrt((var114 - var126) * (var114 - var126) + (var122 - var130) * (var122 - var130)) >= 2.5) {
                        var104.push(var108);
                    }
                }
                if (var104.length == 0) {
                    destMove = this.getSquareRandom(1.25);
                } else {
                    destMove = this.rseed.arrayPick((cast var104 : Array<Dynamic>));
                }
            } else {
                destMove = this.rseed.arrayPick((cast var12 : Array<Dynamic>));
            }
            super.get_mvFly().goto(destMove.cx, destMove.cy);
            if (this.bossLevel == 1) {
                rseed2 = this.rseed;
                var159 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var159;
                var172 = 3.0 + ((Std.int(var159) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            } else {
                if (this.bossLevel != 2 && this.bossLevel != 3) {
                    if (this.bossLevel != 4 && this.bossLevel != 5) {
                        if (this.bossLevel != 6 && this.bossLevel != 7) {
                            var172 = 3.0;
                        } else {
                            rseed5 = this.rseed;
                            var226 = (rseed5.seed * 16807.0) % 2147483647.0;
                            rseed5.seed = var226;
                            var172 = 6.0 + ((Std.int(var226) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
                        }
                    } else {
                        rseed4 = this.rseed;
                        var204 = (rseed4.seed * 16807.0) % 2147483647.0;
                        rseed4.seed = var204;
                        var172 = 5.0 + ((Std.int(var204) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
                    }
                } else {
                    rseed3 = this.rseed;
                    var182 = (rseed3.seed * 16807.0) % 2147483647.0;
                    rseed3.seed = var182;
                    var172 = 4.0 + ((Std.int(var182) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
                }
            }
            var moveSpeedMul: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = var172 * moveSpeedMul;
        }
        if (this.bossRushModifiers.moreTentacles > 0) {
            if (this.bossRushModifiers.enabled) {
                var249 = this.bossLevel == 4;
            } else {
                var249 = this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6;
            }
            if (!var249 && (pr.Level.inlineL41(this._level.entitiesByClass, 31357) : Array<Dynamic>).length < this.bossRushModifiers.moreTentacles) {
                cd2 = this.cd;
                var267 = this.bossRushModifiers.ttclCooldown * this.cd.baseFps;
                if (cd2.fastCheck.exists(-1648361472)) {
                    var32 = true;
                } else {
                    var275 = Math.ffloor(var267 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1648361472);
                    if (get2 == null || var275 >= get2.frames || !false) {
                        if (var275 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var275;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1648361472, var275);
                                cd2.fastCheck.set(-1648361472, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var32 = false;
                }
            } else {
                var32 = false;
            }
        } else {
            var32 = false;
        }
        if (var32) {
            this.tentaclesAtk.prepare(null);
        }
        if (!this.cd.fastCheck.exists(-1665138688)) {
            if (this.affects[23].length <= 0) {
                if (this.affects[8].length <= 0) {
                    if (this.shockAtk != null && this.shockAtk.isReady() && this.spikesAreaTouched().length > 0 && this.lastSkillUsed != this.shockAtk && this.bossLevel >= 3) {
                        this.shockAtk.prepare(null);
                    } else {
                        if (this.megaShootSpikesAtk != null && this.megaShootSpikesAtk.isReady() && this.lastSkillUsed != this.megaShootSpikesAtk && (this.bossLevel >= 5 || this.nextIsMegaShoot)) {
                            this.prepareMegaShoot();
                        } else {
                            if (this.shootSpikesAtk != null && this.shootSpikesAtk.isReady() && this.lastSkillUsed != this.shootSpikesAtk) {
                                var342 = ([] : Array<tool.CPoint>);
                                for (var347 in this.availableSquares) {
                                    gameHero = this._level.game.hero;
                                    cx2 = gameHero.cx;
                                    cx3 = gameHero.cx;
                                    xr2 = gameHero.xr;
                                    var354 = cx3 + gameHero.xr;
                                    cy2 = gameHero.cy;
                                    cy3 = gameHero.cy;
                                    yr2 = gameHero.yr;
                                    var358 = cy3 + gameHero.yr;
                                    hei2 = gameHero.hei;
                                    var362 = var358 - 0.020833333333333332 * gameHero.hei;
                                    var366 = var347.cx + 0.5;
                                    var370 = var347.cy + 0.5;
                                    if (Math.sqrt((var354 - var366) * (var354 - var366) + (var362 - var370) * (var362 - var370)) > 10.0) {
                                        var342.push(var347);
                                    }
                                }
                                spotDest = this.rseed.arrayPick((cast var342 : Array<Dynamic>));
                                destX = (spotDest.cx + 0.5) * 24.0;
                                destY = (spotDest.cy + 0.5) * 24.0;
                                ang = Math.atan2(destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), destX - (this.cx + this.xr) * 24.0);
                                eye2 = this.eye;
                                var414 = Math.cos(ang) * this.radius;
                                var419 = Math.sin(ang) * this.radius;
                                eye2.posChanged = true;
                                eye2.x = var414 * 0.2;
                                eye2.posChanged = true;
                                eye2.y = var419 * 0.2;
                                eye3 = this.eye;
                                if (null != null) {
                                    if (null.pages == null || null.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (null == null) {
                                        eye3.groupName = null;
                                        eye3.group = null;
                                        eye3.frameData = null;
                                    }
                                    if (eye3.allocated && eye3.lib != null) {
                                        eye3.lib.removeChild(eye3);
                                    }
                                    eye3.lib = null;
                                    if (eye3.allocated) {
                                        eye3.lib.addChild(eye3);
                                    }
                                    if (eye3.pivot.isUndefined) {
                                        pivot2 = eye3.pivot;
                                        pivot2.centerFactorX = eye3.lib.defaultCenterX;
                                        pivot2.centerFactorY = eye3.lib.defaultCenterY;
                                        pivot2.usingFactor = true;
                                        pivot2.isUndefined = false;
                                    }
                                }
                                if (null != null && eye3.groupName != null) {
                                    eye3.groupName = null;
                                }
                                if (!eye3.destroyed && eye3.lib != null && eye3.groupName != null) {
                                    lib3 = eye3.lib;
                                    groupName2 = eye3.groupName;
                                    if (groupName2 == null) {
                                        var448 = lib3.currentGroup;
                                    } else {
                                        var448 = lib3.groups.get(groupName2);
                                    }
                                    eye3.group = var448;
                                    lib2 = eye3.lib;
                                    groupName3 = eye3.groupName;
                                    if (groupName3 == null) {
                                        var451 = lib2.currentGroup;
                                    } else {
                                        var451 = lib2.groups.get(groupName3);
                                    }
                                    if (var451 == null) {
                                        var454 = null;
                                    } else {
                                        var454 = var451.frames[2];
                                    }
                                    eye3.frameData = var454;
                                    if (eye3.frameData == null) {
                                        throw 'Unknown frame: ${eye3.groupName}(${2})';
                                    }
                                    if (eye3.rawTile == null) {
                                        eye3.rawTile = eye3.lib.pages[eye3.frameData.page].clone();
                                    } else {
                                        eye3.rawTile.setTexture(eye3.lib.pages[eye3.frameData.page].innerTex);
                                    }
                                    if (eye3.lastPage != eye3.frameData.page && eye3.onPageChange != null) {
                                        eye3.onPageChange();
                                    }
                                    eye3.lastPage = eye3.frameData.page;
                                    eye3.setFrame(2);
                                } else {
                                    eye3.setEmptyTexture();
                                }
                                this.dashTo(destX, destY, 0.5, () -> this.shootSpikesAtk.prepare(null));
                            } else {
                                if (this.dashAtk != null && this.dashAtk.isReady() && this.lastSkillUsed != this.dashAtk) {
                                    this.dashAtk.prepare(null);
                                }
                            }
                        }
                    }
                    return;
                }
            }
        }
    }

    public function prepareMegaShoot(): Void {
        this.setPlatformsState(true);
        this.nextIsMegaShoot = false;
        var var5: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (var12 in this.availableSquares) {
            if (this.initialY / 24.0 - 5.0 >= var12.cy) {
                var5.push(var12);
            }
        }
        var spotDest: tool.CPoint = this.rseed.arrayPick((cast var5 : Array<Dynamic>));
        var destX: Int = spotDest.cx;
        var destY: Int = spotDest.cy;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.x = 0.0;
        eye2.posChanged = true;
        eye2.y = 0.0;
        this.dashTo(destX * 24, destY * 24, 0.5, () -> this.megaShootSpikesAtk.prepare(null));
    }

    public override function canBeDetected(): Bool {
        if (super.canBeDetected()) {
            return !this.bHidden;
        }
        return false;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.isSuccess()) {
            var play2: AnimManager = this.eyelid.get_anim().play("peaupiere", null, null);
            var rseed2: Rand = this.rseed;
            var var26: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var26;
            var var34: Float = 0.25 + ((Std.int(var26) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var34;
            }
            play2.onEnd(function() {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        var arg0Eyelid: HSprite = this.eyelid;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (arg0Eyelid.allocated && arg0Eyelid.lib != null) {
                arg0Eyelid.lib.removeChild(arg0Eyelid);
            }
            arg0Eyelid.lib = null;
            if (arg0Eyelid.allocated) {
                arg0Eyelid.lib.addChild(arg0Eyelid);
            }
            if (arg0Eyelid.pivot.isUndefined) {
                pivot2 = arg0Eyelid.pivot;
                pivot2.centerFactorX = arg0Eyelid.lib.defaultCenterX;
                pivot2.centerFactorY = arg0Eyelid.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (arg0Eyelid.groupName != "peaupiere") {
            arg0Eyelid.groupName = "peaupiere";
        }
        if (!arg0Eyelid.destroyed && arg0Eyelid.lib != null && arg0Eyelid.groupName != null) {
            var lib3: SpriteLib = arg0Eyelid.lib;
            var groupName2: String = arg0Eyelid.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            arg0Eyelid.group = var16;
            var lib2: SpriteLib = arg0Eyelid.lib;
            var groupName3: String = arg0Eyelid.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            arg0Eyelid.frameData = var21;
            if (arg0Eyelid.frameData == null) {
                throw 'Unknown frame: ${arg0Eyelid.groupName}(${0})';
            }
            if (arg0Eyelid.rawTile == null) {
                arg0Eyelid.rawTile = arg0Eyelid.lib.pages[arg0Eyelid.frameData.page].clone();
            } else {
                arg0Eyelid.rawTile.setTexture(arg0Eyelid.lib.pages[arg0Eyelid.frameData.page].innerTex);
            }
            if (arg0Eyelid.lastPage != arg0Eyelid.frameData.page && arg0Eyelid.onPageChange != null) {
                arg0Eyelid.onPageChange();
            }
            arg0Eyelid.lastPage = arg0Eyelid.frameData.page;
            arg0Eyelid.setFrame(0);
        } else {
            arg0Eyelid.setEmptyTexture();
        }
    });
        }
    }

    public override function getAdjustedWeightFactor(against: Entity): Float {
        return 99999.0;
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (!this.bHidden && super.canBeHitBy(by)) {
            return !this.isDying;
        }
        return false;
    }

    public function toggleVisibility(show: Bool = true): Void {
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        var var45: (Void -> Float);
        var var47: ((Float) -> Void);
        this.bHidden = !show;
        if (this.bHidden) {
            en.loot.Ammo.dropFromEntity(this, null, null);
            this.setAffectS(5, 99999.0, 0.0, null);
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var14: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var14 == null) {
                var15 = null;
            } else {
                var15 = () -> cast(var14(), Float);
            }
            var var16: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var17 = var16;
            tw2.create_(var15, var17, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        } else {
            if (this.bossLevel != 1) {
                super.lockAiS(2.0);
                this._level.viewport.track(this, null);
                this.delayer.addS(null, () -> this._level.viewport.track(this._level.game.hero, null), 2.0);
            }
            super.removeAllAffects(5);
            var viewport3: Viewport = this._level.viewport;
            var defaultZoom2: Float = this.defaultZoom;
            var tw3: Tweenie = viewport3.tw;
            var var44: (Void -> Dynamic) = () -> viewport3.zoom;
            if (var44 == null) {
                var45 = null;
            } else {
                var45 = () -> cast(var44(), Float);
            }
            var var46: ((Dynamic) -> Void) = (var1) -> viewport3.set_zoom(cast(var1, Float));
            var47 = var46;
            tw3.create_(var45, var47, null, defaultZoom2, null, 500.0).update(viewport3.updateSizes);
        }
        this.hasEntityTouchChecks = !this.bHidden;
        this.setPlatformsState(this.bHidden);
    }

    public function onTtclDeath(ttcl: en.mob.boss.BeholderTtcl): Void {
        var var30: Bool;
        var var73: Bool;
        var alive: Int = 0;
        if (ttcl.hurtParent > 0.0) {
            super.removeAllAffects(5);
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(null, ttcl.hurtParent, null, this);
            if (this.bossRushModifiers.enabled) {
                var30 = this.bossLevel == 4;
            } else {
                var30 = this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6;
            }
            if (var30) {
                this.setAffectS(5, 99999.0, 0.0, null);
            } else {
                this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (ttcl.cx + ttcl.xr) * 24.0, (ttcl.cy + ttcl.yr) * 24.0, 0.0, 2739096, 12536545, null, true, null);
            }
        }
        if (this.bossRushModifiers.enabled) {
            var73 = this.bossLevel == 4;
        } else {
            var73 = this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6;
        }
        if (var73) {
            for (ttcl2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 31357) : Array<en.mob.boss.BeholderTtcl>)) {
                if (ttcl2.life > 0 && !ttcl2.destroyed) {
                    alive++;
                    ttcl2.levelUp();
                }
            }
            if (alive == 0) {
                super.bossLevelUp();
            } else {
                if (this.life > 0 && !this.destroyed) {
                    this.onScream();
                }
            }
        }
    }

    public override function canLevelUp(): Bool {
        if (!this.bHidden && this.speedDash == null) {
            return super.canLevelUp();
        }
        return false;
    }

    public override function prepareLevelUp(): Void {
        if (this.bHidden) {
            return;
        }
        super.removeAllAffects(133);
        super.removeAllAffects(23);
        super.removeAllAffects(8);
        super.removeAllAffects(15);
        super.cleanDOT();
        this.onStun();
        this.setAffectS(5, 99999.0, 0.0, null);
        this.dashTo(this.initialX, this.initialY, 0.25, () -> this.bossLevelUp());
    }

    public override function onBossLevelUp(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var68: Int;
        var var107: Int;
        var var162: Int;
        var var218: Int;
        var var263: Int;
        super.onBossLevelUp();
        this.hasSpikesOut = false;
        this.isAttacking = false;
        this.lastSkillUsed = null;
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.radius;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.radius = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(tw2, var7, var9, null, 24.0 * this.radiusC, 200.0);
        if (this.bossLevel != 1) {
            this._level.viewport.track(this, null);
            this._level.game.hero.setAffectS(5, 1.1, 0.0, null);
            this.delayer.addS(null, () -> this._level.viewport.track(this._level.game.hero, null), 1.0);
        }
        if (this.bossLevel == 1) {
            this.toggleVisibility(true);
            this.numSpikesThrowed = 4;
            this.numShootSpikes = 1;
            this.speedBreathing = 10;
        } else {
            if (this.bossLevel == 2 && !this.bossRushModifiers.enabled) {
                this.toggleVisibility(false);
                this.tentaclesAtk.resetCoolDown();
                this.tentaclesAtk.prepare(3);
                var68 = this.chainLeft.length * 5;
                for (i in 0...var68) {
                    this._level.fx.chainDestroy((this.cx + this.xr) * 24.0 - i * (this.heiChain / 5.0) + this.contChainLeft.x, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                }
                for (c in this.chainLeft) {
                    if (c != null && c.parent != null) {
                        c.parent.removeChild(c);
                    }
                }
                this.chainLeft = null;
            } else {
                if (this.bossLevel == 2 && this.bossRushModifiers.enabled) {
                    super.removeAllAffects(5);
                    var107 = this.chainLeft.length * 5;
                    for (i in 0...var107) {
                        this._level.fx.chainDestroy((this.cx + this.xr) * 24.0 - i * (this.heiChain / 5.0) + this.contChainLeft.x, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    }
                    for (c in this.chainLeft) {
                        if (c != null && c.parent != null) {
                            c.parent.removeChild(c);
                        }
                    }
                    this.chainLeft = null;
                    this.nextIsMegaShoot = true;
                } else {
                    if (this.bossLevel == 3) {
                        this.toggleVisibility(true);
                        this.numSpikesThrowed = 4;
                        this.numShootSpikes = 2;
                        this.speedBreathing = 8;
                    } else {
                        if (this.bossLevel == 4) {
                            this.toggleVisibility(false);
                            this.tentaclesAtk.resetCoolDown();
                            this.tentaclesAtk.prepare(4);
                            var162 = this.chainRight.length * 5;
                            for (i in 0...var162) {
                                this._level.fx.chainDestroy((this.cx + this.xr) * 24.0 + i * (this.heiChain / 5.0) + this.contChainRight.x, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                            }
                            for (c in this.chainRight) {
                                if (c != null && c.parent != null) {
                                    c.parent.removeChild(c);
                                }
                            }
                            this.chainRight = null;
                        } else {
                            if (this.bossLevel == 5) {
                                this.toggleVisibility(true);
                                this.numSpikesThrowed = 5;
                                this.numShootSpikes = 3;
                                this.speedBreathing = 6;
                            } else {
                                if (this.bossLevel == 6 && !this.bossRushModifiers.enabled) {
                                    this.toggleVisibility(false);
                                    this.tentaclesAtk.resetCoolDown();
                                    this.tentaclesAtk.prepare(5);
                                    var218 = this.chainTop.length * 5;
                                    for (i in 0...var218) {
                                        this._level.fx.chainDestroy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - i * (this.heiChain / 5.0) + this.contChainTop.y);
                                    }
                                    for (c in this.chainTop) {
                                        if (c != null && c.parent != null) {
                                            c.parent.removeChild(c);
                                        }
                                    }
                                    this.chainTop = null;
                                } else {
                                    if (this.bossLevel == 6 && this.bossRushModifiers.enabled) {
                                        super.removeAllAffects(5);
                                        var263 = this.chainTop.length * 5;
                                        for (i in 0...var263) {
                                            this._level.fx.chainDestroy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - i * (this.heiChain / 5.0) + this.contChainTop.y);
                                        }
                                        for (c in this.chainTop) {
                                            if (c != null && c.parent != null) {
                                                c.parent.removeChild(c);
                                            }
                                        }
                                        this.chainTop = null;
                                        this.nextIsMegaShoot = true;
                                    } else {
                                        if (this.bossLevel == 7) {
                                            this.toggleVisibility(true);
                                            this.numSpikesThrowed = 6;
                                            this.numShootSpikes = 4;
                                            this.speedBreathing = 3;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        this.cameraTrackingDisabled = this.bHidden;
        this.multGlobalCD = (this.bossLevel == 7 ? 3.0 : 4.0) * this.bossRushModifiers.cdMod;
        this.setGlobalCD();
        for (s in this.oldSkills) {
            s.startCooldown(null);
        }
        if ((this.bossLevel == 2 || this.bossLevel == 6) && this.bossRushModifiers.enabled) {
            this.megaShootSpikesAtk.resetCoolDown();
        }
        if (this.bossLevel == 0) {
            this.tentaclesAtk.resetCoolDown();
        }
        this.initMove();
    }

    public function createTentacles(n: Int, hasSweep: Bool): Void {
        var tentacle: en.mob.boss.BeholderTtcl;
        var var55: Bool;
        var yTtcl: Int = this.bossRoom.getMarker("BossDoor", null).cy + this.bossRoom.y;
        var carriedInfectionNumber: Int = super.countAffect(115);
        var i: Int = 0;
        while (i < n) {
            i++;
            var beholderTtcl: en.mob.boss.BeholderTtcl = new en.mob.boss.BeholderTtcl(this._level, this.cx, yTtcl, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
            beholderTtcl.init();
            tentacle = beholderTtcl;
            tentacle.bldr = this;
            var i1: Int = 0;
            while (i1 < carriedInfectionNumber) {
                i1++;
                tentacle.setAffectS(115, 99999.0, cast 0, null);
            }
        }
        var tentacles: Array<en.mob.boss.BeholderTtcl> = pr.Level.inlineL41(this._level.entitiesByClass, 31357);
        var dividedDamage: Float = 0.0;
        if (this.bossRushModifiers.enabled) {
            var55 = this.bossLevel == 4;
        } else {
            var55 = this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6;
        }
        if (var55 || this.bossRushModifiers.moreTentacles > 0) {
            var totalDamage: Float = this.maxLife * 0.03 * n;
            dividedDamage = totalDamage / tentacles.length;
        }
        for (tentacle in tentacles) {
            tentacle.hurtParent = dividedDamage;
            if (hasSweep) {
                tentacle.enableSweep();
            }
        }
    }

    public override function onLand(floors: Float): Void {
    }

    public override function onStep(): Void {
        var e: tool.Team.TeamIterator;
        var var35: tool.Team;
        var e1: Entity;
        var var7: Float;
        var var42: Float;
        var var50: Float;
        var var56: Float;
        var var64: Float;
        var e1Cd: tool.Cooldown;
        var var84: Float;
        var var19: Bool;
        var var91: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var107: Bool;
        super.onStep();
        if (this.hasSpikesOut) {
            if (this._team == null) {
                e = null;
            } else {
                var35 = this._team;
                e = var35.opponentsIterator.reset(var35);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1 == null) {
                    var7 = 99999.0;
                } else {
                    var42 = (this.cx + this.xr) * 24.0;
                    var50 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var56 = (e1.cx + e1.xr) * 24.0;
                    var64 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var7 = (var42 - var56) * (var42 - var56) + (var50 - var64) * (var50 - var64);
                }
                if ((e1.radius + this.radius * 0.75) * (e1.radius + this.radius * 0.75) >= var7) {
                    e1Cd = e1.cd;
                    var84 = 0.25 * e1.cd.baseFps;
                    if (e1Cd.fastCheck.exists(-1646264320)) {
                        var19 = true;
                    } else {
                        var91 = Math.ffloor(var84 * 1000.0) / 1000.0;
                        get2 = e1Cd.fastCheck.get(-1646264320);
                        if (get2 == null || var91 >= get2.frames || !false) {
                            if (var91 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var91;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-1646264320, var91);
                                    e1Cd.fastCheck.set(-1646264320, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var19 = false;
                    }
                    var107 = !var19;
                } else {
                    var107 = false;
                }
                if (var107 && tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("dash").power, null, e1).isSuccess()) {
                    e1.bumpAwayFrom(this, null, null);
                    if (Std.is(e1, en.Hero)) {
                        Boot.ME.slowMo(0.35, 0.3, true, null);
                        this.endDash(true);
                    }
                }
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var cont2: h2d.Layers = this.cont;
        if (cont2 != null && cont2.parent != null) {
            cont2.parent.removeChild(cont2);
        }
        this.cont.removeChildren();
        var contMandible2: h2d.Layers = this.contMandible;
        if (contMandible2 != null && contMandible2.parent != null) {
            contMandible2.parent.removeChild(contMandible2);
        }
        this.contMandible.removeChildren();
        Assets.disposeAtlas(DynamicLoadAtlas.FxBeholder);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this.isDying = true;
        super.interruptSkills();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1660944384);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1671430144);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        super.cleanDOT();
        this.setAffectS(5, 99999.0, 0.0, null);
        super.get_mvFly().stop();
        if (this.speedDash != null) {
            this.endDash(true);
        }
        for (ttcl in (cast pr.Level.inlineL41(this._level.entitiesByClass, 31357) : Array<en.mob.boss.BeholderTtcl>)) {
            ttcl.kill();
        }
        new BeholderDeath(this);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        var m: Marker = this.bossRoom.getMarker("BossSpot", null);
        var lastStablePt2: tool.CPoint = this.lastStablePt;
        var bossRoomX: Int = this.bossRoom.x;
        var mCx: Int = m.cx;
        lastStablePt2.cx = bossRoomX + mCx;
        var bossRoomY: Int = this.bossRoom.y;
        var mCy: Int = m.cy;
        lastStablePt2.cy = bossRoomY + mCy;
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e.openAndUnlock();
            }
            super.giveAchievements();
        }
        for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 31357) : Array<en.mob.boss.BeholderTtcl>)) {
            if (e1.life > 0 && !e1.destroyed) {
                e1.destroy();
            }
        }
        this._level.game.hero.noDamageDuringBossBattle = null;
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var26: Bool;
        var var143: Float;
        var var27: CdInst;
        var var164: CdInst;
        var ad: tool.atk.AttackData;
        var var45: Bool;
        var var200: Float;
        var var203: CdInst;
        var var224: CdInst;
        this.bdx = this.bdy = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var var49: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(335544320);
        if (get2 == null || var49 >= get2.frames || !false) {
            if (var49 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var49;
                } else {
                    cdInst = new tool.Cooldown.CdInst(335544320, var49);
                    cd2.fastCheck.set(335544320, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.speedDash != null) {
            var var67: Float = (this.cx + this.xr) * 24.0;
            var var76: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var tX2: Float = this.tX;
            if ((var67 - tX2) * (var67 - tX2) + (var76 - this.tY) * (var76 - this.tY) <= 1296.0) {
                this.speedDash = null;
                if (this.onEndDash != null) {
                    this.onEndDash();
                }
                this.onEndDash = null;
            } else {
                if (!super.moveBlocked()) {
                    this.angDash = Math.atan2(this.tY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), this.tX - (this.cx + this.xr) * 24.0);
                    this.dx += cast(this.speedDash, Float) * Math.cos(this.angDash) * super.getMoveSpeedMul();
                    this.dy += cast(this.speedDash, Float) * Math.sin(this.angDash) * super.getMoveSpeedMul();
                }
            }
        }
        super.fixedUpdate();
        if (!this.ready) {
            return;
        }
        if (this.cd.fastCheck.exists(-1654652928)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shock");
            var cd3: Cooldown = this._level.cd;
            var var134: Float = 0.2 * this._level.cd.baseFps;
            if (cd3.fastCheck.exists(775946240)) {
                var26 = true;
            } else {
                var143 = Math.ffloor(var134 * 1000.0) / 1000.0;
                var27 = cd3._getCdObject(775946240);
                if (var27 == null || var143 >= var27.frames || !false) {
                    if (var143 <= 0.0) {
                        if (var27 != null) {
                            cd3.cdList.remove(var27);
                            var27.frames = 0.0;
                            var27.cb = null;
                            cd3.fastCheck.remove(var27.k);
                        }
                    } else {
                        cd3.fastCheck.set(775946240, true);
                        if (var27 != null) {
                            var27.frames = var143;
                        } else {
                            cd3.cdList.push(new CdInst(775946240, var143));
                        }
                    }
                    if (null != null) {
                        if (var143 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var164 = cd3._getCdObject(775946240);
                            if (var164 == null) {
                                throw 'cannot bind onComplete(${775946240}): cooldown ${775946240} isn\'t running';
                            }
                            var164.cb = null;
                        }
                    }
                }
                var26 = false;
            }
            if (!var26) {
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.shockArea, null);
                }
                for (e in this.spikesAreaTouched()) {
                    ad = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    ad.addTag(7);
                    tool.atk.AttackUtils.hit(ad, e);
                }
            }
            var cd4: Cooldown = this._level.cd;
            var var191: Float = 0.2 * this._level.cd.baseFps;
            if (cd4.fastCheck.exists(780140544)) {
                var45 = true;
            } else {
                var200 = Math.ffloor(var191 * 1000.0) / 1000.0;
                var203 = cd4._getCdObject(780140544);
                if (var203 == null || var200 >= var203.frames || !false) {
                    if (var200 <= 0.0) {
                        if (var203 != null) {
                            cd4.cdList.remove(var203);
                            var203.frames = 0.0;
                            var203.cb = null;
                            cd4.fastCheck.remove(var203.k);
                        }
                    } else {
                        cd4.fastCheck.set(780140544, true);
                        if (var203 != null) {
                            var203.frames = var200;
                        } else {
                            cd4.cdList.push(new CdInst(780140544, var200));
                        }
                    }
                    if (null != null) {
                        if (var200 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var224 = cd4._getCdObject(780140544);
                            if (var224 == null) {
                                throw 'cannot bind onComplete(${780140544}): cooldown ${780140544} isn\'t running';
                            }
                            var224.cb = null;
                        }
                    }
                }
                var45 = false;
            }
            if (!var45) {
                this._level.fx.shockBeholder((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius + inf.radius * 24.0, 15601937, 14970921);
            }
        }
        if (this.bHidden) {
            return;
        }
        super.preventBossFightEscape();
    }

    public override function postUpdate(): Void {
        var var103: Float;
        var var112: Float;
        var chainLeft2: Array<HSprite>;
        var var32: Int;
        var get2: SpriteLib;
        var var37: Null<Int>;
        var var38: Null<Float>;
        var var39: Null<Float>;
        var contChainLeft2: h2d.Object<Dynamic>;
        var hSprite: HSprite;
        var pivot3: SpritePivot;
        var normalMap: NormalMap;
        var scale__2: h3d.Vector;
        var var56: Int;
        var chainLeft3: Array<HSprite>;
        var chainLeft4: Array<HSprite>;
        var pop2: HSprite;
        var var367: Float;
        var var368: Float;
        var var370: pr.Game;
        var ftime2: Float;
        var var374: Float;
        var var375: Float;
        var dxChainLR2: Float;
        var var377: Float;
        var var383: HSprite;
        var var389: HSprite;
        var y2: Float;
        var var394: Float;
        var x2: Float;
        var var398: Float;
        var chainRight2: Array<HSprite>;
        var get4: SpriteLib;
        var var470: Null<Int>;
        var var472: Null<Float>;
        var var474: Null<Float>;
        var contChainRight2: h2d.Object<Dynamic>;
        var hSprite2: HSprite;
        var pivot4: SpritePivot;
        var normalMap2: NormalMap;
        var scale__3: h3d.Vector;
        var chainRight3: Array<HSprite>;
        var chainRight4: Array<HSprite>;
        var pop3: HSprite;
        var var531: Float;
        var var532: Float;
        var var534: pr.Game;
        var ftime3: Float;
        var var540: Float;
        var var541: Float;
        var dxChainLR3: Float;
        var var543: Float;
        var var549: HSprite;
        var var556: HSprite;
        var y3: Float;
        var var561: Float;
        var x3: Float;
        var var565: Float;
        var get5: SpriteLib;
        var var635: Null<Int>;
        var var637: Null<Float>;
        var var639: Null<Float>;
        var contChainTop2: h2d.Object<Dynamic>;
        var hSprite3: HSprite;
        var pivot5: SpritePivot;
        var normalMap3: NormalMap;
        var scale__4: h3d.Vector;
        var heiChain2: Int;
        var chainTop2: Array<HSprite>;
        var chainTop3: Array<HSprite>;
        var pop4: HSprite;
        var var700: Float;
        var var701: Float;
        var var703: pr.Game;
        var ftime4: Float;
        var var709: Float;
        var var710: Float;
        var dxChainTop2: Float;
        var var712: Float;
        var var719: HSprite;
        var var726: HSprite;
        var y4: Float;
        var var731: Float;
        var x4: Float;
        var var735: Float;
        var var69: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var78: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var ang: Float;
        var var1013: Bool;
        var cd6: tool.Cooldown;
        var var1026: Float;
        var var83: Bool;
        var var1034: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var eye3: HSprite;
        var var1072: Float;
        var var1077: Float;
        var var1084: en.Hero;
        var var1085: Float;
        var var1120: HSprite;
        var var1123: Float;
        var var1128: Float;
        var var1145: Float;
        var var1147: Float;
        var var1157: Float;
        var var1172: Float;
        var isZoomed2: Bool;
        var viewport2: Viewport;
        var defaultZoom2: Float;
        var tw2: Tweenie;
        var var88: (Void -> Dynamic);
        var var89: (Void -> Float);
        var var90: ((Dynamic) -> Void);
        var var91: ((Float) -> Void);
        var gameHero2: en.Hero;
        var var1194: Float;
        var var1196: Float;
        var var1206: Float;
        var var1220: Float;
        var viewport3: Viewport;
        var tw3: Tweenie;
        var var1233: (Void -> Dynamic);
        var var1234: (Void -> Float);
        var var1235: ((Dynamic) -> Void);
        var var1236: ((Float) -> Void);
        if (this.canBreath) {
            if (this.affects[23].length <= 0) {
                var103 = super.get_tmod() * Math.cos(Std.int(pr.Game.ME.ftime) / this.speedBreathing) * 0.02;
                var112 = (this.affects[24].length > 0 ? 0.05 : 1.0);
                this.sprScaleX = this.sprScaleY = 1.0 + var103 * var112;
            }
        }
        var eyeReflect2: HSprite = this.eyeReflect;
        eyeReflect2.posChanged = true;
        eyeReflect2.x = this.eye.x;
        eyeReflect2.posChanged = true;
        eyeReflect2.y = this.eye.y;
        super.postUpdate();
        if (this.life > 0 && !super.moveBlocked()) {
            this.xr += Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.015 * (this.affects[24].length > 0 ? 0.05 : 1.0) * super.get_tmod();
            this.yr += Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.012 * (this.affects[24].length > 0 ? 0.05 : 1.0) * super.get_tmod();
        }
        var contMandible2: h2d.Layers = this.contMandible;
        contMandible2.posChanged = true;
        contMandible2.x = this.spr.x;
        contMandible2.posChanged = true;
        contMandible2.y = this.spr.y;
        var contMandible3: h2d.Layers = this.contMandible;
        contMandible3.posChanged = true;
        contMandible3.x = this.spr.x;
        contMandible3.posChanged = true;
        contMandible3.y = this.spr.y + (this.sprScaleY - 1.0) * 250.0;
        var cont2: h2d.Layers = this.cont;
        cont2.posChanged = true;
        cont2.x = this.spr.x;
        cont2.posChanged = true;
        cont2.y = this.spr.y;
        if (this.affects[23].length <= 0) {
            var mouth2: HSprite = this.mouth;
            var var232: Float = 1.0 + super.get_tmod() * Math.cos(Std.int(pr.Game.ME.ftime) / (this.speedBreathing * 2)) * 0.05 * (this.affects[24].length > 0 ? 0.05 : 1.0);
            mouth2.posChanged = true;
            mouth2.scaleX = var232;
            mouth2.posChanged = true;
            mouth2.scaleY = var232;
        }
        var shell2: HSprite = this.shell;
        shell2.posChanged = true;
        shell2.y = -60.0 - (this.sprScaleY - 1.0) * 100.0;
        this.eyelid.set_colorMatrix(this.spr.get_colorMatrix());
        this.mouth.set_colorMatrix(this.spr.get_colorMatrix());
        this.shell.set_colorMatrix(this.spr.get_colorMatrix());
        if (this.bHidden) {
            this._level.fx.shieldBeholder(this);
        }
        var var259: Float = this.dxChainTop * (this.dx != 0.0 ? 0.95 : 0.98);
        this.dxChainTop = var259;
        if ((var259 < 0.0 ? -var259 : var259) <= 0.01) {
            this.dxChainTop = 0.0;
        }
        var var268: Float = this.dxChainLR * (this.dy != 0.0 ? 0.95 : 0.98);
        this.dxChainLR = var268;
        if ((var268 < 0.0 ? -var268 : var268) <= 0.01) {
            this.dxChainLR = 0.0;
        }
        if (this.bossLevel <= 1) {
            var sprX: Float = this.anchorLeft.spr.x;
            var sprY: Float = this.anchorLeft.spr.y;
            var var287: Float = (this.cx + this.xr) * 24.0 + this.contChainLeft.x;
            var var298: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.contChainLeft.y;
            var var310: Int = Std.int(Math.sqrt((sprX - var287) * (sprX - var287) + (sprY - var298) * (sprY - var298)) / this.heiChain) + 1;
            if (this.spr.x - this.anchorLeft.spr.x + this.contChainLeft.x < 0.0) {
                var310 = 0;
            }
            for (var30 in 0...var310) {
                chainLeft2 = cast this.chainLeft;
                var32 = chainLeft2.length;
                if (chainLeft2[var30] == null) {
                    get2 = Assets.lib.get("atlas/beholder.atlas");
                    var37 = 0;
                    var38 = 0.5;
                    var39 = cast 0;
                    contChainLeft2 = this.contChainLeft;
                    if (var39 == null) {
                        var39 = 0.0;
                    }
                    if (var38 == null) {
                        var38 = 0.0;
                    }
                    if (var37 == null) {
                        var37 = 0;
                    }
                    hSprite = new HSprite(get2, "beholderChain", var37, null);
                    if (contChainLeft2 != null) {
                        contChainLeft2.addChild(hSprite);
                    }
                    pivot3 = hSprite.pivot;
                    pivot3.centerFactorX = cast(var38, Float);
                    pivot3.centerFactorY = cast(var39, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    if (null != null) {
                        hSprite.smooth = null;
                    }
                    (cast hSprite.addShader(new DirLighted()) : DirLighted);
                    normalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
                    scale__2 = normalMap.scale__;
                    scale__2.x = -1.0;
                    scale__2.y = 1.0;
                    scale__2.z = 1.0;
                    scale__2.w = 1.0;
                    (cast hSprite.addShader(normalMap) : NormalMap);
                    hSprite.posChanged = true;
                    var56 = this.heiChain;
                    hSprite.y = var30 * var56;
                    var32 = this.chainLeft.push(hSprite);
                }
            }
            while (true) {
                chainLeft3 = cast this.chainLeft;
                if (var310 >= this.chainLeft.length) {
                    break;
                }
                chainLeft4 = cast this.chainLeft;
                pop2 = this.chainLeft.pop();
                if (pop2 != null && pop2.parent != null) {
                    pop2.parent.removeChild(pop2);
                }
            }
            var var356: Int = 0;
            for (var359 in this.chainLeft) {
                var367 = Math.sin(1.57 * var356 * 0.5);
                var368 = 10.0 * var367;
                var370 = pr.Game.ME;
                ftime2 = var370.ftime;
                var374 = Math.sin(Std.int(var370.ftime) * 0.5);
                var375 = var368 * var374;
                dxChainLR2 = this.dxChainLR;
                var377 = var375 * this.dxChainLR;
                var359.posChanged = true;
                var359.x = var377;
                var356++;
            }
            var chainLeftLength: Int = this.chainLeft.length;
            for (var32 in 0...chainLeftLength) {
                var383 = this.chainLeft[var32];
                var56 = var32 + 1;
                var389 = this.chainLeft[var56];
                if (var389 == null) {
                    continue;
                }
                y2 = var389.y;
                var394 = var383.y - var389.y;
                x2 = var389.x;
                var398 = Math.atan2(var394, var383.x - var389.x);
                var383.posChanged = true;
                var383.rotation = var398 - 1.57075 + 3.1415;
            }
            this.anchorLeft.update();
        }
        if (this.bossLevel <= 3) {
            var sprX2: Float = this.anchorRight.spr.x;
            var sprY2: Float = this.anchorRight.spr.y;
            var var421: Float = (this.cx + this.xr) * 24.0 + this.contChainRight.x;
            var var434: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.contChainRight.y;
            var var447: Int = Std.int(Math.sqrt((sprX2 - var421) * (sprX2 - var421) + (sprY2 - var434) * (sprY2 - var434)) / this.heiChain) + 1;
            if (this.spr.x - this.anchorRight.spr.x + this.contChainRight.x > 0.0) {
                var447 = 0;
            }
            for (var461 in 0...var447) {
                chainRight2 = cast this.chainRight;
                var56 = chainRight2.length;
                if (chainRight2[var461] == null) {
                    get4 = Assets.lib.get("atlas/beholder.atlas");
                    var470 = 0;
                    var472 = 0.5;
                    var474 = cast 0;
                    contChainRight2 = this.contChainRight;
                    if (var474 == null) {
                        var474 = 0.0;
                    }
                    if (var472 == null) {
                        var472 = 0.0;
                    }
                    if (var470 == null) {
                        var470 = 0;
                    }
                    hSprite2 = new HSprite(get4, "beholderChain", var470, null);
                    if (contChainRight2 != null) {
                        contChainRight2.addChild(hSprite2);
                    }
                    pivot4 = hSprite2.pivot;
                    pivot4.centerFactorX = cast(var472, Float);
                    pivot4.centerFactorY = cast(var474, Float);
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    if (null != null) {
                        hSprite2.smooth = null;
                    }
                    (cast hSprite2.addShader(new DirLighted()) : DirLighted);
                    normalMap2 = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
                    scale__3 = normalMap2.scale__;
                    scale__3.x = 1.0;
                    scale__3.y = -1.0;
                    scale__3.z = 1.0;
                    scale__3.w = 1.0;
                    (cast hSprite2.addShader(normalMap2) : NormalMap);
                    hSprite2.posChanged = true;
                    hSprite2.y = var461 * this.heiChain;
                    var56 = this.chainRight.push(hSprite2);
                }
            }
            while (true) {
                chainRight3 = cast this.chainRight;
                if (var447 >= this.chainRight.length) {
                    break;
                }
                chainRight4 = cast this.chainRight;
                pop3 = this.chainRight.pop();
                if (pop3 != null && pop3.parent != null) {
                    pop3.parent.removeChild(pop3);
                }
            }
            var var519: Int = 0;
            for (var522 in this.chainRight) {
                var531 = Math.sin(1.57 * var519 * 0.5);
                var532 = 10.0 * var531;
                var534 = pr.Game.ME;
                ftime3 = var534.ftime;
                var540 = Math.sin(Std.int(var534.ftime) * 0.5);
                var541 = var532 * var540;
                dxChainLR3 = this.dxChainLR;
                var543 = var541 * this.dxChainLR;
                var522.posChanged = true;
                var522.x = var543;
                var519++;
            }
            var chainRightLength: Int = this.chainRight.length;
            for (var56 in 0...chainRightLength) {
                var549 = this.chainRight[var56];
                var556 = this.chainRight[var56 + 1];
                if (var556 == null) {
                    continue;
                }
                y3 = var556.y;
                var561 = var549.y - var556.y;
                x3 = var556.x;
                var565 = Math.atan2(var561, var549.x - var556.x);
                var549.posChanged = true;
                var549.rotation = var565 - 1.57075 + 3.1415;
            }
            this.anchorRight.update();
        }
        if (this.bossLevel <= 5) {
            var sprX3: Float = this.anchorTop.spr.x;
            var sprY3: Float = this.anchorTop.spr.y;
            var var585: Float = (this.cx + this.xr) * 24.0;
            var var598: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.contChainTop.y;
            var var611: Int = Std.int(Math.sqrt((sprX3 - var585) * (sprX3 - var585) + (sprY3 - var598) * (sprY3 - var598)) / this.heiChain) + 1;
            if (this.spr.y - this.anchorTop.spr.y + this.contChainTop.y < 0.0) {
                var611 = 0;
            }
            for (var625 in 0...var611) {
                if (this.chainTop[var625] == null) {
                    get5 = Assets.lib.get("atlas/beholder.atlas");
                    var635 = 0;
                    var637 = 0.5;
                    var639 = cast 0;
                    contChainTop2 = this.contChainTop;
                    if (var639 == null) {
                        var639 = 0.0;
                    }
                    if (var637 == null) {
                        var637 = 0.0;
                    }
                    if (var635 == null) {
                        var635 = 0;
                    }
                    hSprite3 = new HSprite(get5, "beholderChain", var635, null);
                    if (contChainTop2 != null) {
                        contChainTop2.addChild(hSprite3);
                    }
                    pivot5 = hSprite3.pivot;
                    pivot5.centerFactorX = cast(var637, Float);
                    pivot5.centerFactorY = cast(var639, Float);
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                    if (null != null) {
                        hSprite3.smooth = null;
                    }
                    (cast hSprite3.addShader(new DirLighted()) : DirLighted);
                    normalMap3 = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
                    scale__4 = normalMap3.scale__;
                    scale__4.x = -1.0;
                    scale__4.y = -1.0;
                    scale__4.z = 1.0;
                    scale__4.w = 1.0;
                    (cast hSprite3.addShader(normalMap3) : NormalMap);
                    hSprite3.posChanged = true;
                    heiChain2 = this.heiChain;
                    hSprite3.y = var625 * this.heiChain;
                    this.chainTop.push(hSprite3);
                }
            }
            while (true) {
                chainTop2 = cast this.chainTop;
                if (var611 >= this.chainTop.length) {
                    break;
                }
                chainTop3 = cast this.chainTop;
                pop4 = this.chainTop.pop();
                if (pop4 != null && pop4.parent != null) {
                    pop4.parent.removeChild(pop4);
                }
            }
            var var686: Int = 0;
            for (var691 in this.chainTop) {
                var700 = Math.sin(1.57 * var686 * 0.5);
                var701 = 10.0 * var700;
                var703 = pr.Game.ME;
                ftime4 = var703.ftime;
                var709 = Math.sin(Std.int(var703.ftime) * 0.5);
                var710 = var701 * var709;
                dxChainTop2 = this.dxChainTop;
                var712 = var710 * this.dxChainTop;
                var691.posChanged = true;
                var691.x = var712;
                var686++;
            }
            var chainTopLength: Int = this.chainTop.length;
            for (var717 in 0...chainTopLength) {
                var719 = this.chainTop[var717];
                var726 = this.chainTop[var717 + 1];
                if (var726 == null) {
                    continue;
                }
                y4 = var726.y;
                var731 = var719.y - var726.y;
                x4 = var726.x;
                var735 = Math.atan2(var731, var719.x - var726.x);
                var719.posChanged = true;
                var719.rotation = var735 - 1.57075 + 3.1415;
            }
            this.anchorTop.update();
        }
        var contChainTop3: h2d.Object<Dynamic> = this.contChainTop;
        contChainTop3.posChanged = true;
        contChainTop3.y = -115.0 - (this.sprScaleX - 1.0) * 150.0;
        var contChainLeft3: h2d.Object<Dynamic> = this.contChainLeft;
        contChainLeft3.posChanged = true;
        contChainLeft3.x = -120.0 - (this.sprScaleX - 1.0) * 150.0;
        var contChainRight3: h2d.Object<Dynamic> = this.contChainRight;
        contChainRight3.posChanged = true;
        contChainRight3.x = 120.0 + (this.sprScaleX - 1.0) * 150.0;
        var contChainLeft4: h2d.Object<Dynamic> = this.contChainLeft;
        var contChainRight4: h2d.Object<Dynamic> = this.contChainRight;
        contChainRight4.posChanged = true;
        contChainLeft4.posChanged = true;
        contChainLeft4.y = contChainRight4.y = this.y_offsetChainLR;
        var contChainLeft5: h2d.Object<Dynamic> = this.contChainLeft;
        var var794: Float = Math.atan2(this.spr.y - this.anchorLeft.spr.y + this.contChainLeft.y, this.spr.x - this.anchorLeft.spr.x + this.contChainLeft.x);
        contChainLeft5.posChanged = true;
        contChainLeft5.rotation = var794 + 1.57;
        var contChainRight5: h2d.Object<Dynamic> = this.contChainRight;
        var var817: Float = Math.atan2(this.spr.y - this.anchorRight.spr.y + this.contChainRight.y, this.spr.x - this.anchorRight.spr.x + this.contChainRight.x);
        contChainRight5.posChanged = true;
        contChainRight5.rotation = var817 + 1.57;
        var contChainTop4: h2d.Object<Dynamic> = this.contChainTop;
        var var837: Float = Math.atan2(this.spr.y - this.anchorTop.spr.y + this.contChainTop.y, this.spr.x - this.anchorTop.spr.x);
        contChainTop4.posChanged = true;
        contChainTop4.rotation = var837 + 1.57;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var rseed2: Rand = this.rseed;
        var var845: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var845;
        var var859: Float = (2.0 + ((Std.int(var845) & 1073741823) : Int) % 10007 / 10007.0 * 2.0) * cd3.baseFps;
        if (cd2.fastCheck.exists(1514143744)) {
            var69 = true;
        } else {
            var var866: Float = Math.ffloor(var859 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1514143744);
            if (get3 == null || var866 >= get3.frames || !false) {
                if (var866 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var866;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1514143744, var866);
                        cd2.fastCheck.set(1514143744, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var69 = false;
        }
        if (!var69) {
            var play2: AnimManager = this.eyelid.get_anim().play("peaupiere", null, null);
            var rseed3: Rand = this.rseed;
            var var893: Float = (rseed3.seed * 16807.0) % 2147483647.0;
            rseed3.seed = var893;
            var var905: Float = 0.25 + ((Std.int(var893) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var905;
            }
            play2.onEnd(function() {
        var pivot2: SpritePivot;
        var eyeReflect2: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        var arg0Eyelid: HSprite = this.eyelid;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (arg0Eyelid.allocated && arg0Eyelid.lib != null) {
                arg0Eyelid.lib.removeChild(arg0Eyelid);
            }
            arg0Eyelid.lib = null;
            if (arg0Eyelid.allocated) {
                arg0Eyelid.lib.addChild(arg0Eyelid);
            }
            if (arg0Eyelid.pivot.isUndefined) {
                pivot2 = arg0Eyelid.pivot;
                pivot2.centerFactorX = arg0Eyelid.lib.defaultCenterX;
                pivot2.centerFactorY = arg0Eyelid.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (arg0Eyelid.groupName != "peaupiere") {
            arg0Eyelid.groupName = "peaupiere";
        }
        if (!arg0Eyelid.destroyed && arg0Eyelid.lib != null && arg0Eyelid.groupName != null) {
            var lib3: SpriteLib = arg0Eyelid.lib;
            var groupName2: String = arg0Eyelid.groupName;
            if (groupName2 == null) {
                eyeReflect2 = lib3.currentGroup;
            } else {
                eyeReflect2 = lib3.groups.get(groupName2);
            }
            arg0Eyelid.group = eyeReflect2;
            var lib2: SpriteLib = arg0Eyelid.lib;
            var groupName3: String = arg0Eyelid.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            arg0Eyelid.frameData = var21;
            if (arg0Eyelid.frameData == null) {
                throw 'Unknown frame: ${arg0Eyelid.groupName}(${0})';
            }
            if (arg0Eyelid.rawTile == null) {
                arg0Eyelid.rawTile = arg0Eyelid.lib.pages[arg0Eyelid.frameData.page].clone();
            } else {
                arg0Eyelid.rawTile.setTexture(arg0Eyelid.lib.pages[arg0Eyelid.frameData.page].innerTex);
            }
            if (arg0Eyelid.lastPage != arg0Eyelid.frameData.page && arg0Eyelid.onPageChange != null) {
                arg0Eyelid.onPageChange();
            }
            arg0Eyelid.lastPage = arg0Eyelid.frameData.page;
            arg0Eyelid.setFrame(0);
        } else {
            arg0Eyelid.setEmptyTexture();
        }
    });
        }
        var cd4: tool.Cooldown = this.cd;
        var cd5: tool.Cooldown = this.cd;
        var rseed4: Rand = this.rseed;
        var var922: Float = (rseed4.seed * 16807.0) % 2147483647.0;
        rseed4.seed = var922;
        var var934: Float = (1.0 + ((Std.int(var922) & 1073741823) : Int) % 10007 / 10007.0) * cd5.baseFps;
        if (cd4.fastCheck.exists(-1644167168)) {
            var78 = true;
        } else {
            var var942: Float = Math.ffloor(var934 * 1000.0) / 1000.0;
            var get6: tool.Cooldown.CdInst = cd4.fastCheck.get(-1644167168);
            if (get6 == null || var942 >= get6.frames || !false) {
                if (var942 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd4.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd4.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = var942;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1644167168, var942);
                        cd4.fastCheck.set(-1644167168, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            var78 = false;
        }
        if (!var78) {
            this._level.fx.slimeBeholder(this);
        }
        if (!super.isReady() || this.life <= 0 || this.isDying) {
            return;
        }
        if (this.affects[8].length > 0) {
            this.angDizzy += 0.2 * super.get_tmod();
            var eye2: HSprite = this.eye;
            var var985: Float = Math.cos(this.angDizzy) * this.radius;
            var var991: Float = Math.sin(this.angDizzy) * this.radius;
            eye2.posChanged = true;
            eye2.x = var985 * 0.2;
            eye2.posChanged = true;
            eye2.y = var991 * 0.2;
        } else {
            if (!super.hasSkillCharging() && !this.hasSpikesOut && !this.isScreaming && !this.isAttacking) {
                ang = 0.0;
                if (this._level.game.hero.affects[48].length > 0) {
                    if (this.bossRushModifiers.enabled) {
                        var1013 = this.bossLevel == 4;
                    } else {
                        var1013 = this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6;
                    }
                    if (var1013) {
                        cd6 = this.cd;
                        var1026 = (0.3 + Math.random() / 4.0) * this.cd.baseFps;
                        if (cd6.fastCheck.exists(-1642070016)) {
                            var83 = true;
                        } else {
                            var1034 = Math.ffloor(var1026 * 1000.0) / 1000.0;
                            get7 = cd6.fastCheck.get(-1642070016);
                            if (get7 == null || var1034 >= get7.frames || !false) {
                                if (var1034 <= 0.0 && get7 != null) {
                                    if (get7 != null) {
                                        cd6.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        cd6.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var1034;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(-1642070016, var1034);
                                        cd6.fastCheck.set(-1642070016, cdInst3);
                                        cd6.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var83 = false;
                        }
                        if (!var83) {
                            ang = Math.random() * (Math.PI * 0.2 - Math.PI * 0.8) + Math.PI * 0.8;
                            eye3 = this.eye;
                            var1072 = Math.cos(ang) * this.radius;
                            var1077 = Math.sin(ang) * this.radius;
                            eye3.posChanged = true;
                            eye3.x = var1072 * 0.2;
                            eye3.posChanged = true;
                            eye3.y = var1077 * 0.2;
                        }
                    } else {
                        var1084 = this._level.game.hero;
                        if (var1084 == null) {
                            var1085 = 0.0;
                        } else {
                            var1085 = Math.atan2((var1084.cy + var1084.yr) * 24.0 - var1084.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (var1084.cx + var1084.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                        }
                        ang = var1085;
                        var1120 = this.eye;
                        var1123 = Math.cos(ang) * this.radius;
                        var1128 = Math.sin(ang) * this.radius;
                        var1120.posChanged = true;
                        var1120.x = var1123 * 0.2;
                        var1120.posChanged = true;
                        var1120.y = var1128 * 0.2;
                    }
                } else {
                    var1084 = this._level.game.hero;
                    if (var1084 == null) {
                        var1085 = 0.0;
                    } else {
                        var1085 = Math.atan2((var1084.cy + var1084.yr) * 24.0 - var1084.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (var1084.cx + var1084.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                    }
                    ang = var1085;
                    var1120 = this.eye;
                    var1123 = Math.cos(ang) * this.radius;
                    var1128 = Math.sin(ang) * this.radius;
                    var1120.posChanged = true;
                    var1120.x = var1123 * 0.2;
                    var1120.posChanged = true;
                    var1120.y = var1128 * 0.2;
                }
            }
        }
        var eyeReflect3: HSprite = this.eyeReflect;
        eyeReflect3.posChanged = true;
        eyeReflect3.x = this.eye.x;
        eyeReflect3.posChanged = true;
        eyeReflect3.y = this.eye.y;
        if (!this.isAttacking) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var1145 = 99999.0;
            } else {
                if (gameHero == null) {
                    var1147 = 99999.0;
                } else {
                    var1157 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var1172 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var1147 = var1157 * var1157 + var1172 * var1172;
                }
                var1145 = Math.sqrt(var1147);
            }
            if (var1145 < 13.0) {
                isZoomed2 = cast(this.isZoomed, Bool);
                if (!isZoomed2) {
                    this.isZoomed = true;
                    viewport2 = this._level.viewport;
                    defaultZoom2 = this.defaultZoom;
                    tw2 = viewport2.tw;
                    var88 = () -> viewport2.zoom;
                    if (var88 == null) {
                        var89 = null;
                    } else {
                        var89 = () -> cast(var88(), Float);
                    }
                    var90 = (var1) -> viewport2.set_zoom(cast(var1, Float));
                    var91 = var90;
                    tw2.create_(var89, var91, null, defaultZoom2, null, cast 2000).update(viewport2.updateSizes);
                }
            } else {
                gameHero2 = this._level.game.hero;
                if (gameHero2 == null) {
                    var1194 = 99999.0;
                } else {
                    if (gameHero2 == null) {
                        var1196 = 99999.0;
                    } else {
                        var1206 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                        var1220 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                        var1196 = var1206 * var1206 + var1220 * var1220;
                    }
                    var1194 = Math.sqrt(var1196);
                }
                if (var1194 > 20.0 && cast(this.isZoomed, Bool)) {
                    this.isZoomed = false;
                    viewport3 = this._level.viewport;
                    tw3 = viewport3.tw;
                    var1233 = () -> viewport3.zoom;
                    if (var1233 == null) {
                        var1234 = null;
                    } else {
                        var1234 = () -> cast(var1233(), Float);
                    }
                    var1235 = (var1) -> viewport3.set_zoom(cast(var1, Float));
                    var1236 = var1235;
                    tw3.create_(var1234, var1236, null, 0.5, null, cast 2000).update(viewport3.updateSizes);
                }
            }
        }
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.max != null) {
            this.bossRushModifiers.moreTentacles = Std.int(cast(bossRushProps.max, Float));
        }
        if (bossRushProps.delay != null) {
            this.bossRushModifiers.ttclCooldown = cast(bossRushProps.delay, Float);
        }
        if (bossRushProps.cd != null) {
            this.bossRushModifiers.cdMod = cast(bossRushProps.cd, Float);
        }
        if (bossRushProps.mul != null) {
            this.bossRushModifiers.shockAtkMult = cast(bossRushProps.mul, Float);
        }
        for (s in this.oldSkills) {
            s.setCooldownMul(1.5);
        }
        super.removeAllLevelUpSteps();
        super.initLife(this.maxLife * 0.85 * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        this.bossLevel = 1;
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.9, cond: null });
        this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.7, cond: null });
        this.levelUpSteps.push(cast { curLB: 3, lifeStep: 0.5, cond: null });
        this.levelUpSteps.push(cast { curLB: 4, lifeStep: 0.4, cond: null });
        this.levelUpSteps.push(cast { curLB: 5, lifeStep: 0.3, cond: null });
        this.levelUpSteps.push(cast { curLB: 6, lifeStep: 0.15, cond: null });
    }

    public override function getCLID(): Int {
        return en.mob.boss.Beholder.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out10: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out11: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out12: haxe.io.BytesBuffer;
        var out38: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out39: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var out40: haxe.io.BytesBuffer;
        var bytesAlignBuffer7: hl.Bytes;
        var out43: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var out44: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var out45: haxe.io.BytesBuffer;
        var bytesAlignBuffer8: hl.Bytes;
        var bytesAlignBuffer9: hl.Bytes;
        super.serialize(__ctx);
        var var3: Int = (this.bHidden ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var radiusC2: Float = this.radiusC;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), radiusC2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, radiusC2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var radiusMega2: Int = this.radiusMega;
        if (radiusMega2 >= 0 && radiusMega2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = radiusMega2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), radiusMega2);
            @:privateAccess out6.pos += 4;
        }
        var initialX2: Float = this.initialX;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), initialX2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, initialX2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var initialY2: Float = this.initialY;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), initialY2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, initialY2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var availableSquares2: Array<tool.CPoint> = cast this.availableSquares;
        if (availableSquares2 == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var144: Int = availableSquares2.length + 1;
            if (var144 >= 0 && var144 < 128) {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b6 = (@:privateAccess out10.b);
                pos6 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos6 + 1;
                b6[pos6] = var144;
            } else {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b7 = (@:privateAccess out11.b);
                pos7 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos7 + 1;
                b7[pos7] = 128;
                out12 = __ctx.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var144);
                @:privateAccess out12.pos += 4;
            }
            for (var15 in availableSquares2) {
                __ctx.addKnownRef(var15);
            }
        }
        var defaultZoom2: Float = this.defaultZoom;
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
            (@:privateAccess out13.__expand(0));
        }
        if ((@:privateAccess out13.pos) & 3 == 0) {
            (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), defaultZoom2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, defaultZoom2);
            ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out13.pos += 4;
        var var206: Int = (this.canBreath ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out14.b);
        var pos8: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos8 + 1;
        b8[pos8] = var206;
        var var216: Int = (this.isDying ? 1 : 0);
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
            (@:privateAccess out15.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out15.b);
        var pos9: Int = (@:privateAccess out15.pos);
        @:privateAccess out15.pos = pos9 + 1;
        b9[pos9] = var216;
        var dxChainLR2: Float = this.dxChainLR;
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
            (@:privateAccess out16.__expand(0));
        }
        if ((@:privateAccess out16.pos) & 3 == 0) {
            (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), dxChainLR2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, dxChainLR2);
            ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out16.pos += 4;
        var dxChainTop2: Float = this.dxChainTop;
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
            (@:privateAccess out17.__expand(0));
        }
        if ((@:privateAccess out17.pos) & 3 == 0) {
            (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), dxChainTop2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, dxChainTop2);
            ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out17.pos += 4;
        var y_offsetChainLR2: Int = this.y_offsetChainLR;
        if (y_offsetChainLR2 >= 0 && y_offsetChainLR2 < 128) {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out18.b);
            var pos10: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos10 + 1;
            b10[pos10] = y_offsetChainLR2;
        } else {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out19.b);
            var pos11: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos11 + 1;
            b11[pos11] = 128;
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                (@:privateAccess out20.__expand(0));
            }
            (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), y_offsetChainLR2);
            @:privateAccess out20.pos += 4;
        }
        if (this.isZoomed == null) {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out21.b);
            var pos12: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos12 + 1;
            b12[pos12] = 0;
        } else {
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                (@:privateAccess out22.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out22.b);
            var pos13: Int = (@:privateAccess out22.pos);
            @:privateAccess out22.pos = pos13 + 1;
            b13[pos13] = 1;
            var var330: Int = (cast(this.isZoomed, Bool) ? 1 : 0);
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out23.b);
            var pos14: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos14 + 1;
            b14[pos14] = var330;
        }
        var speedBreathing2: Int = this.speedBreathing;
        if (speedBreathing2 >= 0 && speedBreathing2 < 128) {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out24.b);
            var pos15: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos15 + 1;
            b15[pos15] = speedBreathing2;
        } else {
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out25.b);
            var pos16: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos16 + 1;
            b16[pos16] = 128;
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                (@:privateAccess out26.__expand(0));
            }
            (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), speedBreathing2);
            @:privateAccess out26.pos += 4;
        }
        var numSpikesThrowed2: Int = this.numSpikesThrowed;
        if (numSpikesThrowed2 >= 0 && numSpikesThrowed2 < 128) {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out27.b);
            var pos17: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos17 + 1;
            b17[pos17] = numSpikesThrowed2;
        } else {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out28.b);
            var pos18: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos18 + 1;
            b18[pos18] = 128;
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                (@:privateAccess out29.__expand(0));
            }
            (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), numSpikesThrowed2);
            @:privateAccess out29.pos += 4;
        }
        var numShootSpikes2: Int = this.numShootSpikes;
        if (numShootSpikes2 >= 0 && numShootSpikes2 < 128) {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out30.b);
            var pos19: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos19 + 1;
            b19[pos19] = numShootSpikes2;
        } else {
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out31.b);
            var pos20: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos20 + 1;
            b20[pos20] = 128;
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                (@:privateAccess out32.__expand(0));
            }
            (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), numShootSpikes2);
            @:privateAccess out32.pos += 4;
        }
        var curNumShootSpikes2: Int = this.curNumShootSpikes;
        if (curNumShootSpikes2 >= 0 && curNumShootSpikes2 < 128) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out33.b);
            var pos21: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos21 + 1;
            b21[pos21] = curNumShootSpikes2;
        } else {
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out34.b);
            var pos22: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos22 + 1;
            b22[pos22] = 128;
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                (@:privateAccess out35.__expand(0));
            }
            (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), curNumShootSpikes2);
            @:privateAccess out35.pos += 4;
        }
        var var464: Int = (this.nextIsMegaShoot ? 1 : 0);
        var out36: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
            (@:privateAccess out36.__expand(0));
        }
        var b23: hl.Bytes = (@:privateAccess out36.b);
        var pos23: Int = (@:privateAccess out36.pos);
        @:privateAccess out36.pos = pos23 + 1;
        b23[pos23] = var464;
        var v: { var cdMod: Float; var enabled: Bool; var moreTentacles: Int; var shockAtkMult: Float; var ttclCooldown: Float; } = this.bossRushModifiers;
        if (v == null) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out37.b);
            var pos24: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos24 + 1;
            b24[pos24] = 0;
        } else {
            var fbits: Int = 0;
            var var483: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out38 = __ctx.out;
                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                    (@:privateAccess out38.__expand(0));
                }
                b25 = (@:privateAccess out38.b);
                pos25 = (@:privateAccess out38.pos);
                @:privateAccess out38.pos = pos25 + 1;
                b25[pos25] = var483;
            } else {
                out39 = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                b26 = (@:privateAccess out39.b);
                pos26 = (@:privateAccess out39.pos);
                @:privateAccess out39.pos = pos26 + 1;
                b26[pos26] = 128;
                out40 = __ctx.out;
                if ((@:privateAccess out40.size) < (@:privateAccess out40.pos) + 4) {
                    (@:privateAccess out40.__expand(0));
                }
                (@:privateAccess out40.b).setI32((@:privateAccess out40.pos), var483);
                @:privateAccess out40.pos += 4;
            }
            var vCdMod: Float = v.cdMod;
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                (@:privateAccess out41.__expand(0));
            }
            if ((@:privateAccess out41.pos) & 3 == 0) {
                (@:privateAccess out41.b).setF32((@:privateAccess out41.pos), vCdMod);
            } else {
                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer7.setF32(0, vCdMod);
                ((@:privateAccess out41.b)).blit((@:privateAccess out41.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out41.pos += 4;
            var var541: Int = (v.enabled ? 1 : 0);
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out42.b);
            var pos27: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos27 + 1;
            b27[pos27] = var541;
            var vMoreTentacles: Int = v.moreTentacles;
            if (vMoreTentacles >= 0 && vMoreTentacles < 128) {
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                b28 = (@:privateAccess out43.b);
                pos28 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos28 + 1;
                b28[pos28] = vMoreTentacles;
            } else {
                out44 = __ctx.out;
                if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                    (@:privateAccess out44.__expand(0));
                }
                b29 = (@:privateAccess out44.b);
                pos29 = (@:privateAccess out44.pos);
                @:privateAccess out44.pos = pos29 + 1;
                b29[pos29] = 128;
                out45 = __ctx.out;
                if ((@:privateAccess out45.size) < (@:privateAccess out45.pos) + 4) {
                    (@:privateAccess out45.__expand(0));
                }
                (@:privateAccess out45.b).setI32((@:privateAccess out45.pos), vMoreTentacles);
                @:privateAccess out45.pos += 4;
            }
            var vShockAtkMult: Float = v.shockAtkMult;
            var out46: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                (@:privateAccess out46.__expand(0));
            }
            if ((@:privateAccess out46.pos) & 3 == 0) {
                (@:privateAccess out46.b).setF32((@:privateAccess out46.pos), vShockAtkMult);
            } else {
                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer8.setF32(0, vShockAtkMult);
                ((@:privateAccess out46.b)).blit((@:privateAccess out46.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out46.pos += 4;
            var vTtclCooldown: Float = v.ttclCooldown;
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                (@:privateAccess out47.__expand(0));
            }
            if ((@:privateAccess out47.pos) & 3 == 0) {
                (@:privateAccess out47.b).setF32((@:privateAccess out47.pos), vTtclCooldown);
            } else {
                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer9.setF32(0, vTtclCooldown);
                ((@:privateAccess out47.b)).blit((@:privateAccess out47.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out47.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bHidden");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("radiusC");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("radiusMega");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("initialX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("initialY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("availableSquares");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.CPoint") : Dynamic)));
        schema.fieldsNames.push("defaultZoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("canBreath");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isDying");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dxChainLR");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dxChainTop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("y_offsetChainLR");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isZoomed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("speedBreathing");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numSpikesThrowed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("numShootSpikes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curNumShootSpikes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("nextIsMegaShoot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(5);
        var7[0] = cast { name: "cdMod", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "moreTentacles", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[3] = cast { name: "shockAtkMult", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[4] = cast { name: "ttclCooldown", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.Beholder.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.radiusMega = 5;
        this.defaultZoom = 0.75;
        this.dxChainLR = 0.0;
        this.dxChainTop = 0.0;
        this.y_offsetChainLR = 20;
        this.angDizzy = 0.0;
        this.nextIsMegaShoot = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var14: Array<tool.CPoint>;
        var e0: tool.CPoint;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.bHidden = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.radiusC = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var45: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var47: Int = input3.get(inPos3);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.radiusMega = var47;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.initialX = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.initialY = float3;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var66: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var68: Int = input4.get(inPos4);
        if (var68 == 128) {
            var68 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var68 == 0) {
            var14 = null;
        } else {
            var14 = ([] : Array<tool.CPoint>);
            var var79: Int = var68 - 1;
            for (var17 in 0...var79) {
                e0 = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
                var14[var17] = e0;
            }
        }
        this.availableSquares = var14;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.defaultZoom = float4;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.canBreath = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.isDying = input6.get(inPos6) != 0;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dxChainLR = float5;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dxChainTop = float6;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var112: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var114: Int = input7.get(inPos7);
        if (var114 == 128) {
            var114 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.y_offsetChainLR = var114;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var124: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var get2: Int = input8.get(inPos8);
        if (get2 == 0) {
            this.isZoomed = null;
        } else {
            var input9: haxe.io.Bytes = __ctx.input;
            var inPos9: Int = __ctx.inPos;
            __ctx.inPos = inPos9 + 1;
            this.isZoomed = input9.get(inPos9) != 0;
        }
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var138: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var140: Int = input10.get(inPos10);
        if (var140 == 128) {
            var140 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.speedBreathing = var140;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var150: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var152: Int = input11.get(inPos11);
        if (var152 == 128) {
            var152 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numSpikesThrowed = var152;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var162: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var164: Int = input12.get(inPos12);
        if (var164 == 128) {
            var164 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.numShootSpikes = var164;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var174: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var176: Int = input13.get(inPos13);
        if (var176 == 128) {
            var176 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.curNumShootSpikes = var176;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        __ctx.inPos = inPos14 + 1;
        this.nextIsMegaShoot = input14.get(inPos14) != 0;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var193: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var195: Int = input15.get(inPos15);
        if (var195 == 128) {
            var195 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var195;
        if (var195 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var cdMod: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input16: haxe.io.Bytes = __ctx.input;
            var inPos16: Int = __ctx.inPos;
            __ctx.inPos = inPos16 + 1;
            var enabled: Bool = input16.get(inPos16) != 0;
            var input17: haxe.io.Bytes = __ctx.input;
            var inPos17: Int = __ctx.inPos;
            var var215: Int = inPos17;
            __ctx.inPos = inPos17 + 1;
            var moreTentacles: Int = input17.get(inPos17);
            if (moreTentacles == 128) {
                moreTentacles = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var shockAtkMult: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var ttclCooldown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.bossRushModifiers = { cdMod: cdMod, enabled: enabled, moreTentacles: moreTentacles, shockAtkMult: shockAtkMult, ttclCooldown: ttclCooldown };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Beholder.__eclids;
    }

    public static function __anon_28993(arg0: __ClosureCtx_14458): Void {
        var var42: Int;
        var pivot2: SpritePivot;
        var var65: LibGroup;
        var var67: LibGroup;
        var var70: FrameData;
        var eye2: HSprite = (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).eye;
        if ((switch (arg0) { case __ClosureCtx_14458.Ctx(_, _, __param): __param; }) == (switch (arg0) { case __ClosureCtx_14458.Ctx(_, __param, _): __param; }) - 1) {
            var42 = 0;
        } else {
            var42 = ((switch (arg0) { case __ClosureCtx_14458.Ctx(_, _, __param): __param; }) : Int) % 3;
        }
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                eye2.groupName = null;
                eye2.group = null;
                eye2.frameData = null;
            }
            if (eye2.allocated && eye2.lib != null) {
                eye2.lib.removeChild(eye2);
            }
            eye2.lib = null;
            if (eye2.allocated) {
                eye2.lib.addChild(eye2);
            }
            if (eye2.pivot.isUndefined) {
                pivot2 = eye2.pivot;
                pivot2.centerFactorX = eye2.lib.defaultCenterX;
                pivot2.centerFactorY = eye2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (null != null && eye2.groupName != null) {
            eye2.groupName = null;
        }
        if (!eye2.destroyed && eye2.lib != null && eye2.groupName != null) {
            var lib3: SpriteLib = eye2.lib;
            var groupName2: String = eye2.groupName;
            if (groupName2 == null) {
                var65 = lib3.currentGroup;
            } else {
                var65 = lib3.groups.get(groupName2);
            }
            eye2.group = var65;
            var lib2: SpriteLib = eye2.lib;
            var groupName3: String = eye2.groupName;
            if (groupName3 == null) {
                var67 = lib2.currentGroup;
            } else {
                var67 = lib2.groups.get(groupName3);
            }
            if (var67 == null) {
                var70 = null;
            } else {
                var70 = var67.frames[var42];
            }
            eye2.frameData = var70;
            if (eye2.frameData == null) {
                throw 'Unknown frame: ${eye2.groupName}($var42)';
            }
            if (eye2.rawTile == null) {
                eye2.rawTile = eye2.lib.pages[eye2.frameData.page].clone();
            } else {
                eye2.rawTile.setTexture(eye2.lib.pages[eye2.frameData.page].innerTex);
            }
            if (eye2.lastPage != eye2.frameData.page && eye2.onPageChange != null) {
                eye2.onPageChange();
            }
            eye2.lastPage = eye2.frameData.page;
            eye2.setFrame(var42);
        } else {
            eye2.setEmptyTexture();
        }
        if (((switch (arg0) { case __ClosureCtx_14458.Ctx(_, _, __param): __param; }) : Int) % 3 == 0) {
            (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; })._level.fx.dispShockWave(((switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).hei * 0.5, (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).radius, null, null);
        }
        var rseed2: Rand = (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).rseed;
        var var135: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var135;
        var ang: Float = ((Std.int(var135) & 1073741823) : Int) % 10007 / 10007.0 * 6.28;
        if ((switch (arg0) { case __ClosureCtx_14458.Ctx(_, _, __param): __param; }) == (switch (arg0) { case __ClosureCtx_14458.Ctx(_, __param, _): __param; }) - 1) {
            (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).isScreaming = false;
            var eye3: HSprite = (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).eye;
            eye3.posChanged = true;
            eye3.x = 0.0;
            eye3.posChanged = true;
            eye3.y = 0.0;
        } else {
            var eye4: HSprite = (switch (arg0) { case __ClosureCtx_14458.Ctx(__param, _, _): __param; }).eye;
            var var161: Float = Math.cos(ang) * 7.0;
            var var163: Float = Math.sin(ang) * 7.0;
            eye4.posChanged = true;
            eye4.x = var161;
            eye4.posChanged = true;
            eye4.y = var163;
        }
    }

    public static function __anon_29005(destX: __ClosureCtx_14472, destY: Float): Void {
        var var15: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var ang: Float = Math.atan2((switch (destX) { case __ClosureCtx_14472.Ctx(_, __param, _): __param; })[0] - (((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cy + (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).hei * 0.5), (switch (destX) { case __ClosureCtx_14472.Ctx(__param, _, _): __param; })[0] - ((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cx + (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).xr) * 24.0);
        var cd2: tool.Cooldown = (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cd;
        if (cd2.fastCheck.exists(-1652555776)) {
            var15 = true;
        } else {
            var var66: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1652555776);
            if (get2 == null || var66 >= get2.frames || !false) {
                if (var66 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var66;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1652555776, var66);
                        cd2.fastCheck.set(-1652555776, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var15 = false;
        }
        if (!var15) {
            (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; })._level.fx.chargeDashBeholder((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }), destY, (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).radius * 2.0, 16711680);
            var var95: Float = ((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cx + (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).xr) * 24.0;
            var var107: Float = ((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cy + (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).hei * 0.5;
            (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; })._level.fx.linePreview(((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cx + (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).cy + (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (destX) { case __ClosureCtx_14472.Ctx(_, _, __param): __param; }).hei * 0.5, ang, Math.sqrt((var95 - (switch (destX) { case __ClosureCtx_14472.Ctx(__param, _, _): __param; })[0]) * (var95 - (switch (destX) { case __ClosureCtx_14472.Ctx(__param, _, _): __param; })[0]) + (var107 - (switch (destX) { case __ClosureCtx_14472.Ctx(_, __param, _): __param; })[0]) * (var107 - (switch (destX) { case __ClosureCtx_14472.Ctx(_, __param, _): __param; })[0])), 0.2, 16711680, null);
        }
    }

    public static function __anon_29006(destX: __ClosureCtx_14474, destY: Float): Void {
        var pivot2: SpritePivot;
        var var18: LibGroup;
        var var66: LibGroup;
        var var23: FrameData;
        (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; }).hasSpikesOut = true;
        var spr2: HSprite = (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; }).spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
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
        if (spr2.groupName != "body") {
            spr2.groupName = "body";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var18 = lib3.currentGroup;
            } else {
                var18 = lib3.groups.get(groupName2);
            }
            spr2.group = var18;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var66 = lib2.currentGroup;
            } else {
                var66 = lib2.groups.get(groupName3);
            }
            if (var66 == null) {
                var23 = null;
            } else {
                var23 = var66.frames[0];
            }
            spr2.frameData = var23;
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
        (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; }).dashTo((switch (destX) { case __ClosureCtx_14474.Ctx(__param, _, _, _): __param; })[0], (switch (destX) { case __ClosureCtx_14474.Ctx(_, __param, _, _): __param; })[0], 1.0, function() {
        (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; }).endDash(false);
        (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; }).lockAiS((switch (destX) { case __ClosureCtx_14474.Ctx(_, _, __param, _): __param; }).lockAiAfter);
        (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; }).setGlobalCD();
    });
        (switch (destX) { case __ClosureCtx_14474.Ctx(_, _, _, __param): __param; })._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_charge1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
    }

    public static function __anon_29013(arg0: __ClosureCtx_14478, numTime: Float): Void {
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var pivot2: SpritePivot;
        var var95: LibGroup;
        var var97: LibGroup;
        var var100: FrameData;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).move.stop();
        (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).lastSkillUsed = (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).megaShootSpikesAtk;
        var eye2: HSprite = (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).eye;
        eye2.posChanged = true;
        eye2.x = 0.0;
        eye2.posChanged = true;
        eye2.y = 0.0;
        (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; })._level.viewport.goTo((switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).initialX, (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).initialY, null);
        var viewport2: Viewport = (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; })._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var16: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var19 = var18;
        tw2.create_(var17, var19, null, 0.5, null, 500.0).update(viewport2.updateSizes);
        (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).isAttacking = true;
        var eye3: HSprite = (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).eye;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (null == null) {
                eye3.groupName = null;
                eye3.group = null;
                eye3.frameData = null;
            }
            if (eye3.allocated && eye3.lib != null) {
                eye3.lib.removeChild(eye3);
            }
            eye3.lib = null;
            if (eye3.allocated) {
                eye3.lib.addChild(eye3);
            }
            if (eye3.pivot.isUndefined) {
                pivot2 = eye3.pivot;
                pivot2.centerFactorX = eye3.lib.defaultCenterX;
                pivot2.centerFactorY = eye3.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (null != null && eye3.groupName != null) {
            eye3.groupName = null;
        }
        if (!eye3.destroyed && eye3.lib != null && eye3.groupName != null) {
            var lib3: SpriteLib = eye3.lib;
            var groupName2: String = eye3.groupName;
            if (groupName2 == null) {
                var95 = lib3.currentGroup;
            } else {
                var95 = lib3.groups.get(groupName2);
            }
            eye3.group = var95;
            var lib2: SpriteLib = eye3.lib;
            var groupName3: String = eye3.groupName;
            if (groupName3 == null) {
                var97 = lib2.currentGroup;
            } else {
                var97 = lib2.groups.get(groupName3);
            }
            if (var97 == null) {
                var100 = null;
            } else {
                var100 = var97.frames[2];
            }
            eye3.frameData = var100;
            if (eye3.frameData == null) {
                throw 'Unknown frame: ${eye3.groupName}(${2})';
            }
            if (eye3.rawTile == null) {
                eye3.rawTile = eye3.lib.pages[eye3.frameData.page].clone();
            } else {
                eye3.rawTile.setTexture(eye3.lib.pages[eye3.frameData.page].innerTex);
            }
            if (eye3.lastPage != eye3.frameData.page && eye3.onPageChange != null) {
                eye3.onPageChange();
            }
            eye3.lastPage = eye3.frameData.page;
            eye3.setFrame(2);
        } else {
            eye3.setEmptyTexture();
        }
        (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).curNumShootSpikes = (switch (arg0) { case __ClosureCtx_14478.Ctx(_, __param): __param; });
        (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).megaShootSpikesAtk.playChargeSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).cd;
        var var153: Float = Math.ffloor(0.05 * (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1671430144);
        if (get2 == null || var153 >= get2.frames || !false) {
            if (var153 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var153;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1671430144, var153);
                    cd2.fastCheck.set(-1671430144, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).cd;
        var var181: Float = Math.ffloor(3.5 * (switch (arg0) { case __ClosureCtx_14478.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1669332992);
        if (get3 == null || var181 >= get3.frames || !false) {
            if (var181 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var181;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1669332992, var181);
                    cd3.fastCheck.set(-1669332992, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
    }

    public static function __anon_29018(arg0: __ClosureCtx_14480, inf: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14480.Ctx(__param, _): __param; }).cd;
        var var29: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_14480.Ctx(_, __param): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14480.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1654652928);
        if (get2 == null || var29 >= get2.frames || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1654652928, var29);
                    cd2.fastCheck.set(-1654652928, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_14480.Ctx(__param, _): __param; }).shockAtk.playReleaseSfx(null, null, false, 0.0, null);
    }
}

private class Anchor {
    public var spr: HSprite;
    public var b: en.mob.boss.Beholder;
    public var pos: Direction;
    public var dx: Float;
    public var dy: Float;

    public function new(b: en.mob.boss.Beholder, pos: Direction) {
        this.b = b;
        this.pos = pos;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var10: Null<Int> = 0;
        var var12: Null<Float> = 0.5;
        var var13: Null<Float> = 0.5;
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var10 == null) {
            var10 = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "chainAnchor", var10, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var12, Float);
        pivot2.centerFactorY = cast(var13, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.spr = hSprite;
        this.spr.get_anim().play("chainAnchor", null, null).loop(null);
        b._level.scroller.addChildAt(this.spr, Const.DP_FOREGROUND);
        switch (pos) {
            case Up:
                var spr2: HSprite = this.spr;
                spr2.posChanged = true;
                spr2.rotation = 3.142;
            case Left:
                var spr3: HSprite = this.spr;
                spr3.posChanged = true;
                spr3.rotation = 1.57;
            case Right:
                var spr4: HSprite = this.spr;
                spr4.posChanged = true;
                spr4.rotation = -1.57;
            default:
        }
        switch (pos) {
            case Up:
                var spr5: HSprite = this.spr;
                var var63: Float = b.cx + b.xr;
                var var72: Int = this.b._level.map.getCeilY(b.cx, b.cy, true, null) * 24;
                spr5.posChanged = true;
                spr5.x = var63 * 24.0;
                spr5.posChanged = true;
                spr5.y = var72;
            case Left:
                var spr6: HSprite = this.spr;
                var var86: Int = this.b._level.map.getLeftWall(b.cx, b.cy, true) * 24;
                spr6.posChanged = true;
                spr6.x = var86;
                spr6.posChanged = true;
                spr6.y = (b.cy + b.yr) * 24.0 + b.y_offsetChainLR;
            case Right:
                var spr7: HSprite = this.spr;
                var var110: Int = (this.b._level.map.getRightWall(b.cx, b.cy, true) + 1) * 24;
                spr7.posChanged = true;
                spr7.x = var110;
                spr7.posChanged = true;
                spr7.y = (b.cy + b.yr) * 24.0 + b.y_offsetChainLR;
            default:
        }
        this.dx = this.dy = 0.0;
    }

    public function update(): Void {
        var map2: LevelMap;
        var var63: Int;
        var var68: Int;
        var map3: LevelMap;
        var var86: Int;
        var var92: Int;
        var var21: Bool;
        var map4: LevelMap;
        var var119: Int;
        var var126: Int;
        var map5: LevelMap;
        var var151: Int;
        var var158: Int;
        var var24: Bool;
        var map6: LevelMap;
        var var197: Int;
        var var204: Int;
        var map7: LevelMap;
        var var231: Int;
        var var238: Int;
        var var255: Bool;
        var map8: LevelMap;
        var var266: Int;
        var var273: Int;
        var map9: LevelMap;
        var var300: Int;
        var var307: Int;
        var var324: Bool;
        var var361: Float;
        var var375: Bool;
        var var388: Bool;
        var var392: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var405: Bool;
        var var2: Int = Type.enumIndex(this.pos);
        switch (var2) {
            case 0:
                this.dx = (this.b.spr.x - this.spr.x) * 0.15;
            case 2:
                this.dy = (this.b.spr.y + this.b.y_offsetChainLR - this.spr.y) * 0.15;
                if (this.dy > 0.0) {
                    map2 = this.b._level.map;
                    var63 = Std.int(this.spr.x / 24.0) - 1;
                    var68 = Std.int(this.spr.y / 24.0) + 2;
                    if (var63 < 0 || var63 >= map2.wid || var68 < 0 || var68 >= map2.hei || map2.collisions[var63 + var68 * map2.wid] & 225 == 1) {
                        map3 = this.b._level.map;
                        var86 = Std.int(this.spr.x / 24.0);
                        var92 = Std.int(this.spr.y / 24.0) + 2;
                        var21 = var86 < 0 || var86 >= map3.wid || var92 < 0 || var92 >= map3.hei || map3.collisions[var86 + var92 * map3.wid] & 225 == 1;
                    } else {
                        var21 = true;
                    }
                } else {
                    var21 = false;
                }
                if (var21) {
                    this.dy = 0.0;
                }
                if (this.dy < 0.0) {
                    map4 = this.b._level.map;
                    var119 = Std.int(this.spr.x / 24.0) - 1;
                    var126 = Std.int(this.spr.y / 24.0) - 2;
                    if (var119 < 0 || var119 >= map4.wid || var126 < 0 || var126 >= map4.hei || map4.collisions[var119 + var126 * map4.wid] & 225 == 1) {
                        map5 = this.b._level.map;
                        var151 = Std.int(this.spr.x / 24.0);
                        var158 = Std.int(this.spr.y / 24.0) - 2;
                        var24 = var151 < 0 || var151 >= map5.wid || var158 < 0 || var158 >= map5.hei || map5.collisions[var151 + var158 * map5.wid] & 225 == 1;
                    } else {
                        var24 = true;
                    }
                } else {
                    var24 = false;
                }
                if (var24) {
                    this.dy = 0.0;
                }
            case 3:
                this.dy = (this.b.spr.y + this.b.y_offsetChainLR - this.spr.y) * 0.15;
                if (this.dy > 0.0) {
                    map6 = this.b._level.map;
                    var197 = Std.int(this.spr.x / 24.0);
                    var204 = Std.int(this.spr.y / 24.0) + 2;
                    if (var197 < 0 || var197 >= map6.wid || var204 < 0 || var204 >= map6.hei || map6.collisions[var197 + var204 * map6.wid] & 225 == 1) {
                        map7 = this.b._level.map;
                        var231 = Std.int(this.spr.x / 24.0) - 1;
                        var238 = Std.int(this.spr.y / 24.0) + 2;
                        var255 = var231 < 0 || var231 >= map7.wid || var238 < 0 || var238 >= map7.hei || map7.collisions[var231 + var238 * map7.wid] & 225 == 1;
                    } else {
                        var255 = true;
                    }
                } else {
                    var255 = false;
                }
                if (var255) {
                    this.dy = 0.0;
                }
                if (this.dy < 0.0) {
                    map8 = this.b._level.map;
                    var266 = Std.int(this.spr.x / 24.0);
                    var273 = Std.int(this.spr.y / 24.0) - 2;
                    if (var266 < 0 || var266 >= map8.wid || var273 < 0 || var273 >= map8.hei || map8.collisions[var266 + var273 * map8.wid] & 225 == 1) {
                        map9 = this.b._level.map;
                        var300 = Std.int(this.spr.x / 24.0) - 1;
                        var307 = Std.int(this.spr.y / 24.0) - 2;
                        var324 = var300 < 0 || var300 >= map9.wid || var307 < 0 || var307 >= map9.hei || map9.collisions[var300 + var307 * map9.wid] & 225 == 1;
                    } else {
                        var324 = true;
                    }
                } else {
                    var324 = false;
                }
                if (var324) {
                    this.dy = 0.0;
                }
        }
        this.dx *= 0.3;
        this.dy *= 0.3;
        var dx2: Float = this.dx;
        if ((dx2 < 0.0 ? -dx2 : dx2) <= 0.01) {
            this.dx = 0.0;
        }
        var dy2: Float = this.dy;
        if ((dy2 < 0.0 ? -dy2 : dy2) <= 0.01) {
            this.dy = 0.0;
        }
        var spr2: HSprite = this.spr;
        var var348: Float = spr2.x + this.dx * this.b.get_tmod();
        spr2.posChanged = true;
        spr2.x = var348;
        var spr3: HSprite = this.spr;
        var var356: Float = spr3.y + this.dy * this.b.get_tmod();
        spr3.posChanged = true;
        spr3.y = var356;
        var anim: AnimManager = this.spr.get_anim();
        if (this.pos == Direction.Up) {
            var dx3: Float = this.dx;
            var361 = (dx3 < 0.0 ? -dx3 : dx3);
        } else {
            var dy3: Float = this.dy;
            var361 = (dy3 < 0.0 ? -dy3 : dy3);
        }
        anim.genSpeed = var361 * 0.25;
        var dx4: Float = this.dx;
        if (!(2.0 < (dx4 < 0.0 ? -dx4 : dx4))) {
            var dy4: Float = this.dy;
            var375 = (dy4 < 0.0 ? -dy4 : dy4) > 2.0;
        } else {
            var375 = true;
        }
        if (var375) {
            var bCd: tool.Cooldown = this.b.cd;
            var var382: Int = -1658847232 | (Type.enumIndex(this.pos) & 2097151);
            var var386: Float = 0.03 * this.b.cd.baseFps;
            if (bCd.fastCheck.exists(var382)) {
                var388 = true;
            } else {
                var392 = Math.ffloor(var386 * 1000.0) / 1000.0;
                get2 = bCd.fastCheck.get(var382);
                if (get2 == null || var392 >= get2.frames || !false) {
                    if (var392 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            bCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            bCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var392;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var382, var392);
                            bCd.fastCheck.set(var382, cdInst);
                            bCd.cdList.push(cdInst);
                        }
                    }
                }
                var388 = false;
            }
            var405 = !var388;
        } else {
            var405 = false;
        }
        if (var405) {
            this.b._level.fx.beholderAnchor(this.spr.x, this.spr.y, this.pos, (this.pos == Direction.Up ? (this.dx > 0.0 ? 1 : -1) : (this.dy > 0.0 ? 1 : -1)));
        }
    }
}
