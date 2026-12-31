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

class Beholder extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [63454, 44161, 32068, 38538];

    @:s public var bHidden: Bool;
    public var rseed: Rand;
    @:s public var radiusC: Float;
    @:s public var radiusMega: Int = 5;
    @:s public var initialX: Float;
    @:s public var initialY: Float;
    @:s public var availableSquares: Array<tool.CPoint>;
    @:s public var defaultZoom: Float = 0.75;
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
    public var contEye: h2d.Object;
    public var orbit: HSprite;
    public var eye: HSprite;
    public var eyelid: HSprite;
    public var eyeReflect: HSprite;
    public var mouth: HSprite;
    @:s public var canBreath: Bool;
    @:s public var isDying: Bool;
    public var heiChain: Int;
    public var chainTop: Array<HSprite>;
    public var contChainTop: h2d.Object;
    public var chainLeft: Array<HSprite>;
    public var contChainLeft: h2d.Object;
    public var chainRight: Array<HSprite>;
    public var contChainRight: h2d.Object;
    @:s public var dxChainLR: Float = 0.0;
    @:s public var dxChainTop: Float = 0.0;
    @:s public var y_offsetChainLR: Int = 20;
    public var anchorTop: Anchor;
    public var anchorLeft: Anchor;
    public var anchorRight: Anchor;
    @:s public var isZoomed: Null<Bool>;
    @:s public var speedBreathing: Int;
    public var angDizzy: Float = 0.0;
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
    @:s public var numSpikesThrowed: Int;
    @:s public var numShootSpikes: Int;
    @:s public var curNumShootSpikes: Int;
    public var hasSpikesOut: Bool;
    public var isScreaming: Bool;
    public var isAttacking: Bool;
    @:s public var nextIsMegaShoot: Bool = false;
    public var arDbg: Array<h2d.Graphics>;
    @:s public var bossRushModifiers: { var cdMod: Float; var enabled: Bool; var moreTentacles: Int; var shockAtkMult: Float; var ttclCooldown: Float; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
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
        var retractableSpikeses: Array<en.ltrap.RetractableSpikes> = ([] : Array<en.ltrap.RetractableSpikes>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19444) : Array<en.ltrap.RetractableSpikes>)) {
            if (item.ang == -Math.PI * 0.5) {
                retractableSpikeses.push(item);
            }
        }
        var leftSpikes: Array<en.ltrap.RetractableSpikes> = retractableSpikeses;
        var spike: en.ltrap.RetractableSpikes = null;
        for (spike_it in leftSpikes) {
            spike = spike_it;
            spike.onOut = function() {
        var sCd: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        for (s in (cast leftSpikes : Array<en.ltrap.RetractableSpikes>)) {
            if (s.inGround) {
                s.goOut(false, true);
                sCd = s.cd;
                sCd._unsetK(167772160);
            }
        }
    };
        }
        var retractableSpikeses2: Array<en.ltrap.RetractableSpikes> = ([] : Array<en.ltrap.RetractableSpikes>);
        for (item2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19444) : Array<en.ltrap.RetractableSpikes>)) {
            if (item2.ang == Math.PI * 0.5) {
                retractableSpikeses2.push(item2);
            }
        }
        var rightSpikes: Array<en.ltrap.RetractableSpikes> = retractableSpikeses2;
        for (spike in rightSpikes) {
            spike.onOut = function() {
        var sCd: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        for (s in (cast rightSpikes : Array<en.ltrap.RetractableSpikes>)) {
            if (s.inGround) {
                s.goOut(false, true);
                sCd = s.cd;
                sCd._unsetK(167772160);
            }
        }
    };
        }
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Beholder {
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
        var room: Room = this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy);
        for (m in room.getMarkersOfType("CustomSpot")) {
            if (m.customId != "bossZone") {
                continue;
            }
            for (x in 0...m.width) {
                for (y in 0...m.height) {
                    var px: Int = m.cx + x + (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x;
                    var py: Int = m.cy + y + (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y;
                    this.availableSquares.push(new tool.CPoint(px, py));
                }
            }
        }
    }

    public function getSquareRandom(distMin: Float): tool.CPoint {
        var ar: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (c in this.availableSquares) {
            var value: Float;
            value = this.cx + this.xr;
            var value2: Float;
            value2 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value3: Float;
            value3 = c.cx + 0.5;
            var value4: Float;
            value4 = c.cy + 0.5;
            var dist: Float;
            dist = Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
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
        var play: AnimManager = this.eyelid.get_anim().play("peaupiere", null, null);
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var speed: Float = 0.25 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = speed;
        }
        play.onEnd(function() {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var arg0Eyelid: HSprite = this.eyelid;
                arg0Eyelid.set(null, "peaupiere");
    });
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        this._level.fx.behemothScream(super.get_headX(), super.get_headY(), this.dir, cast 0);
        this.isScreaming = true;
        this.deleteAllSpikes();
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            var value: Float;
            if (h == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (h == null) {
                    value2 = 99999.0;
                } else {
                    var yOff: Float = 0.020833333333333332;
                    var value3: Float = this.cx + this.xr - (h.cx + h.xr);
                    var value4: Float = this.cy + this.yr - yOff * this.hei - (h.cy + h.yr - yOff * h.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value <= 8.0) {
                h.setAffectS(8, 1.0);
                var dir: Int = (h == null ? this.dir : ((this.cx + this.xr) * 24.0 > (h.cx + h.xr) * 24.0 ? -1 : 1));
                h.bump(dir * (0.6 + Math.random() * 0.20000000000000007), 0.0, null);
            }
        }
        var i: Int = 0;
        while (i < 30) {
            i++;
            var rseed2: Rand = this.rseed;
            var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = seed;
            this.delayer.addS(null, () -> this._level.fx.slimeBeholder(this, true), ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 1.5);
        }
        var n: Int = 30;
        for (i in 0...n) {
            this.delayer.addMs(null, function(): Void {
                var eye2: HSprite = this.eye;
                eye2.set(null, null, (i == n - 1 ? 0 : i % 3));
                if (i % 3 == 0) {
                    this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, null, null);
                }
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                var ang: Float = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 6.28;
                if (i == n - 1) {
                    this.isScreaming = false;
                    var eye3: HSprite = this.eye;
                    eye3.x = 0.0;
                    eye3.y = 0.0;
                } else {
                    var eye4: HSprite = this.eye;
                    var x: Float = Math.cos(ang) * 7.0;
                    var y: Float = Math.sin(ang) * 7.0;
                    eye4.x = x;
                    eye4.y = y;
                }
                return;
            }, 50 * i);
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_beholder_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "megaSpikesShoot":
                this.shootSpikesMega();
            case "shock":
                this.setGlobalCD();
            case "spikesIn":
                this.hasSpikesOut = false;
                var spr: HSprite = this.spr;
                                spr.set(null, "bodyNaked");
            case "spikesShoot":
                this.shootSpikes();
        }
    }

    public override function init(): Void {
        super.init();
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        var e: Event = audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_beholder_move.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.9, cond: null });
        if (this.bossRushModifiers.enabled) {
            this.levelUpSteps.push({ curLB: 2, lifeStep: 0.9, cond: null });
            this.levelUpSteps.push({ curLB: 3, lifeStep: 0.75, cond: null });
            this.levelUpSteps.push({ curLB: 4, lifeStep: 0.6, cond: null });
            this.levelUpSteps.push({ curLB: 5, lifeStep: 0.45, cond: null });
            this.levelUpSteps.push({ curLB: 6, lifeStep: 0.3, cond: null });
            this.levelUpSteps.push({ curLB: 7, lifeStep: 0.15, cond: null });
        } else {
            if (this._level.game.user.itemMeta.hasPermanentItem("BossRune1")) {
                this.levelUpSteps.push({ curLB: 3, lifeStep: 0.7, cond: null });
                this.levelUpSteps.push({ curLB: 5, lifeStep: 0.35, cond: null });
            } else {
                this.levelUpSteps.push({ curLB: 3, lifeStep: 0.63, cond: null });
                this.levelUpSteps.push({ curLB: 5, lifeStep: 0.31, cond: null });
            }
        }
        this.defeatAchievement = EAchievement.FIGHT_BEAT_BEHOLDER;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var rpOwner = this;
        Assets.loadAtlas(DynamicLoadAtlas.FxBeholder);
        this.contMandible = new h2d.Layers(null);
        this._level.scroller.addChildAt(this.contMandible, Const.DP_ROOM_MAIN);
        this.arMandible = ([] : Array<HSprite>);
        var x: Float = -this.radius * 0.9;
        var y: Float = this.radius * 0.15;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 0;
        var rpSofthSprite: Null<Bool> = null;
        var contMandible2: h2d.Object = this.contMandible;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "giggle", 0);
        if (contMandible2 != null) {
            contMandible2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rpSofthSprite != null) {
            hSprite.smooth = rpSofthSprite;
        }
        (cast hSprite.addShader(new DirLighted()) : DirLighted);
        (cast hSprite.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        hSprite.get_anim().unsync();
        hSprite.scaleX = 0.8;
        hSprite.scaleY = 0.8;
        hSprite.x = x;
        hSprite.y = y;
        this.arMandible.push(hSprite);
        hSprite.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite.get_anim();
        var rseed: Rand = rpOwner.rseed;
        var centerFactorY: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = centerFactorY;
        var value: Float = 0.2 + ((Std.int(centerFactorY) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = value * (rpOwner.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.leftMandible1 = hSprite;
        var x2: Float = -this.radius * 0.75;
        var y2: Float = this.radius * 0.25;
        var get3: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 0;
        var rpSofthSprite2: Null<Bool> = null;
        var contMandible3: h2d.Object = this.contMandible;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(get3, "giggle", 0);
        if (contMandible3 != null) {
            contMandible3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rpSofthSprite2 != null) {
            hSprite2.smooth = rpSofthSprite2;
        }
        (cast hSprite2.addShader(new DirLighted()) : DirLighted);
        (cast hSprite2.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        hSprite2.get_anim().unsync();
        hSprite2.scaleX = 1.0;
        hSprite2.scaleY = 1.0;
        hSprite2.x = x2;
        hSprite2.y = y2;
        this.arMandible.push(hSprite2);
        hSprite2.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite2.get_anim();
        var rseed: Rand = rpOwner.rseed;
        var centerFactorY: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = centerFactorY;
        var value: Float = 0.2 + ((Std.int(centerFactorY) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = value * (rpOwner.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.leftMandible2 = hSprite2;
        var x3: Float = -this.radius * 0.55;
        var y3: Float = this.radius * 0.5;
        var get4: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 0;
        var rpSofthSprite3: Null<Bool> = null;
        var contMandible4: h2d.Object = this.contMandible;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(get4, "giggle", 0);
        if (contMandible4 != null) {
            contMandible4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rpSofthSprite3 != null) {
            hSprite3.smooth = rpSofthSprite3;
        }
        (cast hSprite3.addShader(new DirLighted()) : DirLighted);
        (cast hSprite3.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        hSprite3.get_anim().unsync();
        hSprite3.scaleX = 0.6;
        hSprite3.scaleY = 0.6;
        hSprite3.x = x3;
        hSprite3.y = y3;
        this.arMandible.push(hSprite3);
        hSprite3.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite3.get_anim();
        var rseed: Rand = rpOwner.rseed;
        var centerFactorY: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = centerFactorY;
        var value: Float = 0.2 + ((Std.int(centerFactorY) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = value * (rpOwner.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.leftMandible3 = hSprite3;
        var x4: Float = this.radius * 0.9;
        var y4: Float = this.radius * 0.15;
        var get5: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = cast 0;
        var rpSofthSprite4: Null<Bool> = null;
        var contMandible5: h2d.Object = this.contMandible;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(get5, "giggle", 0);
        if (contMandible5 != null) {
            contMandible5.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (rpSofthSprite4 != null) {
            hSprite4.smooth = rpSofthSprite4;
        }
        (cast hSprite4.addShader(new DirLighted()) : DirLighted);
        var normalMap: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)));
        (cast hSprite4.addShader(normalMap) : NormalMap);
        hSprite4.get_anim().unsync();
        hSprite4.scaleX = 0.8;
        hSprite4.scaleY = 0.8;
        hSprite4.x = x4;
        hSprite4.y = y4;
        this.arMandible.push(hSprite4);
        var scaleX: Float = -hSprite4.scaleX;
        hSprite4.scaleX = scaleX;
        var scale__2: h3d.Vector = normalMap.scale;
        scale__2.x = -1.0;
        scale__2.y = 1.0;
        scale__2.z = 1.0;
        scale__2.w = 1.0;
        hSprite4.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite4.get_anim();
        var rseed: Rand = rpOwner.rseed;
        var centerFactorY: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = centerFactorY;
        var value: Float = 0.2 + ((Std.int(centerFactorY) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = value * (rpOwner.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.rightMandible1 = hSprite4;
        var x5: Float = this.radius * 0.75;
        var y5: Float = this.radius * 0.25;
        var get6: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = cast 0;
        var rpSofthSprite5: Null<Bool> = null;
        var contMandible6: h2d.Object = this.contMandible;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(get6, "giggle", 0);
        if (contMandible6 != null) {
            contMandible6.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (rpSofthSprite5 != null) {
            hSprite5.smooth = rpSofthSprite5;
        }
        (cast hSprite5.addShader(new DirLighted()) : DirLighted);
        var normalMap2: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)));
        (cast hSprite5.addShader(normalMap2) : NormalMap);
        hSprite5.get_anim().unsync();
        hSprite5.scaleX = 1.0;
        hSprite5.scaleY = 1.0;
        hSprite5.x = x5;
        hSprite5.y = y5;
        this.arMandible.push(hSprite5);
        var scaleX2: Float = -hSprite5.scaleX;
        hSprite5.scaleX = scaleX2;
        var scale__3: h3d.Vector = normalMap2.scale;
        scale__3.x = -1.0;
        scale__3.y = 1.0;
        scale__3.z = 1.0;
        scale__3.w = 1.0;
        hSprite5.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite5.get_anim();
        var rseed: Rand = rpOwner.rseed;
        var centerFactorY: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = centerFactorY;
        var value: Float = 0.2 + ((Std.int(centerFactorY) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = value * (rpOwner.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.rightMandible2 = hSprite5;
        var x6: Float = this.radius * 0.55;
        var y6: Float = this.radius * 0.5;
        var get7: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var centerFactorX6: Null<Float> = 0.5;
        var centerFactorY6: Null<Float> = cast 0;
        var rpSofthSprite6: Null<Bool> = null;
        var contMandible7: h2d.Object = this.contMandible;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(get7, "giggle", 0);
        if (contMandible7 != null) {
            contMandible7.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(centerFactorX6, Float);
        pivot7.centerFactorY = cast(centerFactorY6, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (rpSofthSprite6 != null) {
            hSprite6.smooth = rpSofthSprite6;
        }
        (cast hSprite6.addShader(new DirLighted()) : DirLighted);
        var normalMap3: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)));
        (cast hSprite6.addShader(normalMap3) : NormalMap);
        hSprite6.get_anim().unsync();
        hSprite6.scaleX = 0.6;
        hSprite6.scaleY = 0.6;
        hSprite6.x = x6;
        hSprite6.y = y6;
        this.arMandible.push(hSprite6);
        var scaleX3: Float = -hSprite6.scaleX;
        hSprite6.scaleX = scaleX3;
        var scale__4: h3d.Vector = normalMap3.scale;
        scale__4.x = -1.0;
        scale__4.y = 1.0;
        scale__4.z = 1.0;
        scale__4.w = 1.0;
        hSprite6.get_anim().play("giggle", null, null).loop(null).onEachLoop(() -> {
        var anim: AnimManager = hSprite6.get_anim();
        var rseed: Rand = rpOwner.rseed;
        var centerFactorY: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = centerFactorY;
        var value: Float = 0.2 + ((Std.int(centerFactorY) & 1073741823) : Int) % 10007 / 10007.0 * 0.8;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = value * (rpOwner.affects[24].length > 0 ? 0.05 : 1.0);
        }
        return;
    });
        this.rightMandible3 = hSprite6;
        var lib: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(lib, "bodyNaked", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.cont = new h2d.Layers(null);
        this._level.scroller.addChildAt(this.cont, Const.DP_ROOM_MAIN);
        var centerFactorX7: Null<Float> = 0.5;
        var centerFactorY7: Null<Float> = 0.5;
        var rpSofthSprite7: Null<Bool> = null;
        var cont2: h2d.Object = this.cont;
        if (centerFactorY7 == null) {
            centerFactorY7 = 0.0;
        }
        if (centerFactorX7 == null) {
            centerFactorX7 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(lib, "carapace", 0);
        if (cont2 != null) {
            cont2.addChild(hSprite7);
        }
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(centerFactorX7, Float);
        pivot8.centerFactorY = cast(centerFactorY7, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (rpSofthSprite7 != null) {
            hSprite7.smooth = rpSofthSprite7;
        }
        this.shell = hSprite7;
        var shell: HSprite = this.shell;
        shell.y = -60.0;
        this.contEye = new h2d.Object(this.cont);
        var centerFactorX8: Null<Float> = 0.5;
        var centerFactorY8: Null<Float> = 0.5;
        var rpSofthSprite12: Null<Bool> = null;
        var contEye2: h2d.Object = this.contEye;
        if (centerFactorY8 == null) {
            centerFactorY8 = 0.0;
        }
        if (centerFactorX8 == null) {
            centerFactorX8 = 0.0;
        }
        var hSprite12: HSprite = new HSprite(lib, "globe", 0);
        if (contEye2 != null) {
            contEye2.addChild(hSprite12);
        }
        var pivot9: SpritePivot = hSprite12.pivot;
        pivot9.centerFactorX = cast(centerFactorX8, Float);
        pivot9.centerFactorY = cast(centerFactorY8, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (rpSofthSprite12 != null) {
            hSprite12.smooth = rpSofthSprite12;
        }
        this.orbit = hSprite12;
        var centerFactorX9: Null<Float> = 0.5;
        var centerFactorY9: Null<Float> = 0.5;
        var rpSofthSprite8: Null<Bool> = null;
        var contEye3: h2d.Object = this.contEye;
        if (centerFactorY9 == null) {
            centerFactorY9 = 0.0;
        }
        if (centerFactorX9 == null) {
            centerFactorX9 = 0.0;
        }
        var hSprite8: HSprite = new HSprite(lib, "iris", 0);
        if (contEye3 != null) {
            contEye3.addChild(hSprite8);
        }
        var pivot10: SpritePivot = hSprite8.pivot;
        pivot10.centerFactorX = cast(centerFactorX9, Float);
        pivot10.centerFactorY = cast(centerFactorY9, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (rpSofthSprite8 != null) {
            hSprite8.smooth = rpSofthSprite8;
        }
        this.eye = hSprite8;
        var centerFactorX10: Null<Float> = 0.5;
        var centerFactorY10: Null<Float> = 0.5;
        var rpSofthSprite9: Null<Bool> = null;
        var contEye4: h2d.Object = this.contEye;
        if (centerFactorY10 == null) {
            centerFactorY10 = 0.0;
        }
        if (centerFactorX10 == null) {
            centerFactorX10 = 0.0;
        }
        var hSprite9: HSprite = new HSprite(lib, "reflet", 0);
        if (contEye4 != null) {
            contEye4.addChild(hSprite9);
        }
        var pivot11: SpritePivot = hSprite9.pivot;
        pivot11.centerFactorX = cast(centerFactorX10, Float);
        pivot11.centerFactorY = cast(centerFactorY10, Float);
        pivot11.usingFactor = true;
        pivot11.isUndefined = false;
        if (rpSofthSprite9 != null) {
            hSprite9.smooth = rpSofthSprite9;
        }
        this.eyeReflect = hSprite9;
        var centerFactorX11: Null<Float> = 0.5;
        var centerFactorY11: Null<Float> = 0.5;
        var rpSofthSprite10: Null<Bool> = null;
        var contEye5: h2d.Object = this.contEye;
        if (centerFactorY11 == null) {
            centerFactorY11 = 0.0;
        }
        if (centerFactorX11 == null) {
            centerFactorX11 = 0.0;
        }
        var hSprite10: HSprite = new HSprite(lib, "peaupiere", 0);
        if (contEye5 != null) {
            contEye5.addChild(hSprite10);
        }
        var pivot12: SpritePivot = hSprite10.pivot;
        pivot12.centerFactorX = cast(centerFactorX11, Float);
        pivot12.centerFactorY = cast(centerFactorY11, Float);
        pivot12.usingFactor = true;
        pivot12.isUndefined = false;
        if (rpSofthSprite10 != null) {
            hSprite10.smooth = rpSofthSprite10;
        }
        this.eyelid = hSprite10;
        var centerFactorX12: Null<Float> = 0.5;
        var centerFactorY12: Null<Float> = 0.5;
        var rpSofthSprite11: Null<Bool> = null;
        var cont3: h2d.Object = this.cont;
        if (centerFactorY12 == null) {
            centerFactorY12 = 0.0;
        }
        if (centerFactorX12 == null) {
            centerFactorX12 = 0.0;
        }
        var hSprite11: HSprite = new HSprite(lib, "mouth", 0);
        if (cont3 != null) {
            cont3.addChild(hSprite11);
        }
        var pivot13: SpritePivot = hSprite11.pivot;
        pivot13.centerFactorX = cast(centerFactorX12, Float);
        pivot13.centerFactorY = cast(centerFactorY12, Float);
        pivot13.usingFactor = true;
        pivot13.isUndefined = false;
        if (rpSofthSprite11 != null) {
            hSprite11.smooth = rpSofthSprite11;
        }
        this.mouth = hSprite11;
        var mouth: HSprite = this.mouth;
        mouth.y = 65.0;
        (cast this.shell.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        (cast this.orbit.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        (cast this.eye.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        (cast this.eyelid.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        (cast this.mouth.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
        (cast this.shell.addShader(new DirLighted()) : DirLighted);
        (cast this.orbit.addShader(new DirLighted()) : DirLighted);
        (cast this.eye.addShader(new DirLighted()) : DirLighted);
        (cast this.eyelid.addShader(new DirLighted()) : DirLighted);
        (cast this.mouth.addShader(new DirLighted()) : DirLighted);
        super.set_easeSpritePos(true);
        var get8: LibGroup = lib.groups.get("beholderChain");
        var frame: FrameData = (get8 == null ? null : get8.frames[0]);
        this.heiChain = frame.hei;
        this.contChainTop = new h2d.Object(this.cont);
        this.contChainLeft = new h2d.Object(this.cont);
        var contChainLeft: h2d.Object = this.contChainLeft;
        contChainLeft.rotation = 1.57;
        this.contChainRight = new h2d.Object(this.cont);
        var contChainRight: h2d.Object = this.contChainRight;
        contChainRight.rotation = -1.57;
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

    public override function setSpriteParent(parent: h2d.Object): Void {
        parent.addChild(this.contMandible);
        super.setSpriteParent(parent);
        parent.addChild(this.cont);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 24) {
            for (m in this.arMandible) {
                var anim: AnimManager;
                anim = m.get_anim();
                var rseed: Rand;
                rseed = this.rseed;
                var seed: Float;
                seed = rseed.seed;
                var seed3: Float;
                seed3 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed3;
                var value: Float;
                value = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = (0.2 + value * 0.8) * (isActive ? 0.05 : 1.0);
                }
            }
        }
        if (isActive && (x == 8 || x == 23)) {
            this.onStun();
        }
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        super.setAffectS(x, sec, val, ignoreResist);
        if (x == 133) {
            for (m in this.arMandible) {
                var anim: AnimManager;
                anim = m.get_anim();
                var rseed: Rand;
                rseed = this.rseed;
                var seed: Float;
                seed = rseed.seed;
                var seed3: Float;
                seed3 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed3;
                var speed: Float;
                speed = (0.2 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.8) * super.get_slowFactor();
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = speed;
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

    public function onStun(): Void { this.eye.set(null, null, 0); if (this.dashAtk != null) { this.dashAtk.interrupt(); } if (this.speedDash != null) { this.endDash(true); } if (this.shootSpikesAtk != null) { this.shootSpikesAtk.interrupt(); } if (this.cd.fastCheck.exists(-1660944384)) { this.cd._unsetK(-1660944384); this.isAttacking = false; this.eye.set(null, null, 0); this.shootSpikesAtk.startCooldown(null); this.setGlobalCD(); } if (this.megaShootSpikesAtk != null) { this.megaShootSpikesAtk.interrupt(); } if (this.cd.fastCheck.exists(-1671430144)) { this.cd._unsetK(-1671430144); this.megaShootSpikesAtk.startCooldown(null); this.isAttacking = false; this.eye.set(null, null, 0); this.setGlobalCD(); this.setPlatformsState(false); this._level.viewport.track(this._level.game.hero, null); var viewport: Viewport = this._level.viewport; viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, this.defaultZoom, null, 500.0).update(viewport.updateSizes); } if (this.shockAtk != null) { this.shockAtk.interrupt(); } this.cd._unsetK(-1654652928); for (s in this.oldSkills) { if (s.isReady()) { s.startCooldown(null); } } this.setGlobalCD(); }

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
        super.initSkills();
        var destX: Float = 0.0;
        var destY: Float = 0.0;
        var spotDest: tool.CPoint = null;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("dash");
        this.dashAtk = super.createOldSkill("dash", null);
        this.dashAtk.setTimers(inf.charge, inf.coolDown, null);
        this.dashAtk.useSoundsFromMob(inf);
        this.dashAtk.dynOnChargeStart = () -> {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        this.move.stop();
        this.lastSkillUsed = this.dashAtk;
        var heroCx: Int = this._level.game.hero.cx;
        var heroCy: Int = this._level.game.hero.cy;
        var gameHero2: en.Hero = this._level.game.hero;
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float = Math.atan2((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (gameHero.cx + gameHero.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var rpUid = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
            heroCx = Std.int(cx2 + Math.cos(value) * 50.0);
            heroCy = Std.int(cy2 + Math.sin(value) * 50.0);
        var available3: tool.CPoint = null;
            var index = 0;
            var available = this.availableSquares;
            while (index < available.length) {
                var available2 = available[index];
                index++;
            var flag: Bool;
            if (available3 != null) {
                var cx3: Float = available2.cx;
                var cy3: Float = available2.cy;
                var value2: Float = Math.sqrt((cx3 - heroCx) * (cx3 - heroCx) + (cy3 - heroCy) * (cy3 - heroCy));
                var cx4: Float = available3.cx;
                var cy4: Float = available3.cy;
                flag = value2 < Math.sqrt((cx4 - heroCx) * (cx4 - heroCx) + (cy4 - heroCy) * (cy4 - heroCy));
            } else {
                flag = true;
            }
            if (flag) {
                available3 = available2;
            }
        }
        spotDest = available3;
        destX = (spotDest.cx + 0.5) * 24.0;
        destY = (spotDest.cy + 0.5) * 24.0;
        var ang: Float = Math.atan2(destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), destX - (this.cx + this.xr) * 24.0);
        var eye2: HSprite = this.eye;
        var x: Float = Math.cos(ang) * this.radius * 0.2;
        var y: Float = Math.sin(ang) * this.radius * 0.2;
        eye2.x = x;
        eye2.y = y;
        var eye3: HSprite = this.eye;
                eye3.set(null, null, 1);
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, null, null);
        this.dashAtk.playChargeSfx(null, null);
        return;
    };
        this.dashAtk.dynOnCharging = function(rtLiftedArg: Float): Void {
            var ang: Float = Math.atan2(destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), destX - (this.cx + this.xr) * 24.0);
            var cd2: tool.Cooldown = this.cd;
            var flag2: Bool;
            if (cd2.fastCheck.exists(-1652555776)) {
                flag2 = true;
            } else {
                cd2._setF(-1652555776, 1.0, false);
                flag2 = false;
            }
            if (!flag2) {
                this._level.fx.chargeDashBeholder(this, rtLiftedArg, this.radius * 2.0, 16711680);
                var value3: Float = (this.cx + this.xr) * 24.0;
                var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, ang, Math.sqrt((value3 - destX) * (value3 - destX) + (value4 - destY) * (value4 - destY)), 0.2, 16711680, null);
            }
        };
        this.dashAtk.dynOnExecute = function(rtLiftedArg: Float): Void {
                this.hasSpikesOut = true;
                var spr: HSprite = this.spr;
                        spr.set(null, "body");
                this.dashTo(destX, destY, 1.0, function() {
                this.endDash(false);
                this.lockAiS(inf.lockAiAfter);
                this.setGlobalCD();
            });
                this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_beholder_charge1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("spikesShoot");
        this.shootSpikesAtk = super.createOldSkill("spikesShoot", null);
        this.shootSpikesAtk.setTimers(inf1.charge, inf1.coolDown, null);
        this.shootSpikesAtk.useSoundsFromMob(inf1);
        this.shootSpikesAtk.dynOnChargeStart = function() {
        this.move.stop();
        this.lastSkillUsed = this.shootSpikesAtk;
        this.isAttacking = true;
        this.curNumShootSpikes = this.numShootSpikes;
        this.shootSpikesAtk.playChargeSfx(null, null);
    };
        this.shootSpikesAtk.dynOnCharging = function(r: Float) {
        if (!this.cd._hasSetF(-1650458624, 1.0, false)) {
            this._level.fx.chargeDashBeholder(this, r, this.radius * 2.0, 1826069);
        }
    };
        this.shootSpikesAtk.dynOnExecute = function(_arg): Void { this.shootSpikes(); };
        this.shootSpikesAtk.dynOnInterrupt = function(r): Void { this.isAttacking = false; };
        var tentaclesInf: Rows.MobSkillRow = super.getOldSkillInfos("tentacles");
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
        var inf = super.getOldSkillInfos("megaSpikesShoot");
        this.megaShootSpikesAtk = super.createOldSkill("megaSpikesShoot", null);
        this.megaShootSpikesAtk.setTimers(inf.charge, inf.coolDown, null);
        this.megaShootSpikesAtk.useSoundsFromMob(inf);
        this.megaShootSpikesAtk.dynOnExecute = function(rtLiftedArg: Float): Void {
            this.move.stop();
            this.lastSkillUsed = this.megaShootSpikesAtk;
            var eye2: HSprite = this.eye;
            eye2.x = 0.0;
            eye2.y = 0.0;
            this._level.viewport.goTo(this.initialX, this.initialY, null);
            var viewport: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport.tw;
            tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 0.5, null, 500.0).update(viewport.updateSizes);
            this.isAttacking = true;
            var eye3: HSprite = this.eye;
                    eye3.set(null, null, 2);
            this.curNumShootSpikes = numTime;
            this.megaShootSpikesAtk.playChargeSfx(null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1671430144, 0.05 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1669332992, 3.5 * this.cd.baseFps, false);
        };
        this.megaShootSpikesAtk.dynOnInterrupt = function(r): Void { this.setPlatformsState(false); };
        if (this.bossLevel < 3) {
            return;
        }
        var inf = super.getOldSkillInfos("shock");
        this.shockArea = new tool.Area(this.radius + inf.radius * 24.0, null);
        this.shockArea.setRelativePos(this, 0.0, 0.0);
        this.shockAtk = super.createOldSkill("shock", null);
        this.shockAtk.setTimers(inf.charge, inf.coolDown * (this.bossRushModifiers.enabled ? this.bossRushModifiers.shockAtkMult : 1.0), null);
        this.shockAtk.useSoundsFromMob(inf);
        this.shockAtk.dynOnChargeStart = () -> {
        this.move.stop();
        this.shockAtk.playChargeSfx(null, null);
        this.lastSkillUsed = this.shockAtk;
        this._level.fx.warningShockBeholder((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius + inf.radius * 1.1 * 24.0, 15466502);
        return;
    };
        this.shockAtk.dynOnExecute = function(rtLiftedArg: Float): Void {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1654652928, cast(inf.props.duration, Float) * this.cd.baseFps, false);
            this.shockAtk.playReleaseSfx(null, null);
        };
    }

    public function spikesAreaTouched(): Array<Entity> {
        var ar: Array<Entity> = ([] : Array<Entity>);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var shockArea: tool.Area = this.shockArea;
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (shockArea.isCircle) {
                        var value: Float;
                        if (shockArea.relativeTo == null) {
                            value = shockArea.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = shockArea.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - shockArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (shockArea.relativeTo == null) {
                                value2 = shockArea.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = shockArea.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                            }
                            flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + shockArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (shockArea.relativeTo == null) {
                                value3 = shockArea.y;
                            } else {
                                if (shockArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = shockArea.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = shockArea.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + shockArea.y;
                                }
                            }
                            flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - shockArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (shockArea.relativeTo == null) {
                                value4 = shockArea.y;
                            } else {
                                if (shockArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = shockArea.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = shockArea.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + shockArea.y;
                                }
                            }
                            flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + shockArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (shockArea.relativeTo == null) {
                            value5 = shockArea.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = shockArea.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - shockArea.widPx * 0.5) {
                            var value6: Float;
                            if (shockArea.relativeTo == null) {
                                value6 = shockArea.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = shockArea.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                            }
                            flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + shockArea.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (shockArea.relativeTo == null) {
                                value7 = shockArea.y;
                            } else {
                                if (shockArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = shockArea.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = shockArea.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + shockArea.y;
                                }
                            }
                            flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - shockArea.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (shockArea.relativeTo == null) {
                                value8 = shockArea.y;
                            } else {
                                if (shockArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = shockArea.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = shockArea.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + shockArea.y;
                                }
                            }
                            flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + shockArea.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (shockArea.isCircle) {
                        var value9: Float;
                        if (shockArea.relativeTo == null) {
                            value9 = shockArea.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = shockArea.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                        }
                        var value10: Float;
                        if (shockArea.relativeTo == null) {
                            value10 = shockArea.y;
                        } else {
                            if (shockArea.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = shockArea.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = shockArea.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + shockArea.y;
                            }
                        }
                        var value11: Float;
                        value11 = (e1.cx + e1.xr) * 24.0;
                        var value12: Float;
                        value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (shockArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (shockArea.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                    } else {
                        var value13: Float;
                        if (shockArea.relativeTo == null) {
                            value13 = shockArea.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = shockArea.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((e1.cx + e1.xr) * 24.0 >= value13 - shockArea.widPx * 0.5 - e1.radius * 0.75) {
                            var value14: Float;
                            if (shockArea.relativeTo == null) {
                                value14 = shockArea.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = shockArea.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + shockArea.x * shockArea.relativeTo.dir;
                            }
                            flag6 = (e1.cx + e1.xr) * 24.0 < value14 + shockArea.widPx * 0.5 + e1.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (shockArea.relativeTo == null) {
                                value15 = shockArea.y;
                            } else {
                                if (shockArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = shockArea.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = shockArea.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + shockArea.y;
                                }
                            }
                            flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - shockArea.heiPx * 0.5 - e1.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (shockArea.relativeTo == null) {
                                value16 = shockArea.y;
                            } else {
                                if (shockArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = shockArea.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - shockArea.relativeTo.hei * 0.5 + shockArea.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = shockArea.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + shockArea.y;
                                }
                            }
                            flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + shockArea.heiPx * 0.5 + e1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("spikesShoot");
        this.curNumShootSpikes--;
        var hasOffset: Bool = (this.curNumShootSpikes : Int) % 2 != 0;
        var eye2: HSprite = this.eye;
        eye2.x = 0.0;
        eye2.y = 0.0;
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_beholder_shot.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        var num: Int = this.numSpikesThrowed * 2;
        for (i in 0...num) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var value: Float;
            value = Math.PI * 2.0 / num * i;
            (new en.bu.BeholderSpike(this, atk, value + ((hasOffset ? Math.PI * 2.0 / num / 2.0 : 0.0)))).init();
        }
        if (this.curNumShootSpikes == 0) {
            super.lockAiS(inf.lockAiAfter);
            this.isAttacking = false;
            var eye3: HSprite = this.eye;
                        eye3.set(null, null, 0);
            this.shootSpikesAtk.startCooldown(null);
            this.setGlobalCD();
        } else {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1660944384, cast(inf.props.triggerDelay, Float) * this.cd.baseFps, false);
        }
    }

    public function shootSpikesMega(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("megaSpikesShoot");
        this.curNumShootSpikes--;
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_beholder_shot.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        for (i in 0...(this.numSpikesThrowed)) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            (new en.bu.BeholderSpike(this, atk, Math.PI / (this.numSpikesThrowed + 1) * (i + 1))).init();
        }
        if (this.curNumShootSpikes == 0) {
            this.megaShootSpikesAtk.startCooldown(null);
            this.isAttacking = false;
            var eye2: HSprite = this.eye;
                        eye2.set(null, null, 0);
            this.setGlobalCD();
            this.setPlatformsState(false);
            this._level.viewport.track(this._level.game.hero, null);
            var viewport: Viewport = this._level.viewport;
            var defaultZoom: Float = this.defaultZoom;
            var tw2: Tweenie = viewport.tw;
            tw2.create_(function(): Dynamic {
                return viewport.zoom;
            }, function(obj: Dynamic): Void {
                viewport.set_zoom(cast(obj, Float));
            }, null, defaultZoom, null, 500.0).update(viewport.updateSizes);
        } else {
            var cPoints: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            var beholder = this;
            for (availableSquare in this.availableSquares) {
                if (availableSquare.cy <= beholder.initialY / 24.0 - 5.0) {
                    cPoints.push(availableSquare);
                }
            }
            var spotDest: tool.CPoint = this.rseed.arrayPick((cast cPoints : Array<Dynamic>));
            this.isAttacking = true;
            var eye3: HSprite = this.eye;
                        eye3.set(null, null, 2);
            var destX: Int = spotDest.cx;
            var destY: Int = spotDest.cy;
            this.dashTo(destX * 24, destY * 24, cast(inf.props.triggerDelay, Float), null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1671430144, cast(inf.props.triggerDelay, Float) * this.cd.baseFps, false);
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
        if (aborted) {
            this.hasSpikesOut = false;
            this.spr.set(null, "bodyNaked");
        } else {
            this._level.viewport.shakeS(Math.abs(Math.cos(Math.atan2(this.dy + this.bdy, this.dx + this.bdx))), Math.abs(Math.sin(Math.atan2(this.dy + this.bdy, this.dx + this.bdx))), 1.0);
            this.cd._setF(-1656750080, 0.1 * this.cd.baseFps, false);
        }
        this.dx = this.dy = 0.0;
        this.speedDash = null;
        this.eye.set(null, null, 0);
    }

    public function setGlobalCD(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1665138688, (cast 1) * this.multGlobalCD * this.cd.baseFps, false);
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.get_mvFly().onTargetReached = function() {
        var value: Float = this.dy * 5.0;
        var arg0DxChainLR: Float = this.dxChainLR;
        if ((value < 0.0 ? -value : value) > (arg0DxChainLR < 0.0 ? -arg0DxChainLR : arg0DxChainLR)) {
            this.dxChainLR = this.dy * 5.0;
        }
        var value2: Float = this.dx * 5.0;
        var arg0DxChainTop: Float = this.dxChainTop;
        if ((value2 < 0.0 ? -value2 : value2) > (arg0DxChainTop < 0.0 ? -arg0DxChainTop : arg0DxChainTop)) {
            this.dxChainTop = this.dx * 5.0;
        }
        this.move.stop();
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(-1663041536, (this.bossLevel == 1 ? 2.0 : (this.bossLevel == 2 || this.bossLevel == 3 ? 1.75 : (this.bossLevel == 4 || this.bossLevel == 5 ? 1.5 : (this.bossLevel == 6 || this.bossLevel == 7 ? 1.25 : 2.0)))) * this.cd.baseFps, false);
    };
    }

    public override function behaviourAi(): Void {
        super.setAttackTarget(this.nemesisTarget);
        if (this.isDying || this.life <= 0 || this.speedDash != null || this.bHidden || super.hasSkillCharging() || this.hasSpikesOut || this.isAttacking || this.cd.fastCheck.exists(-1654652928)) {
            return;
        }
        if (!super.get_mvFly().hasTarget() && !this.cd.fastCheck.exists(-1663041536)) {
            var cPoints: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            for (availableSquare in this.availableSquares) {
                var value: Float;
                value = this.cx + this.xr;
                var value2: Float;
                value2 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value3: Float;
                value3 = availableSquare.cx + 0.5;
                var value4: Float;
                value4 = availableSquare.cy + 0.5;
                if (Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) >= 5.0) {
                    cPoints.push(availableSquare);
                }
            }
            var destMove: tool.CPoint;
            if (cPoints.length == 0) {
                var cPoints2: Array<tool.CPoint>;
                cPoints2 = ([] : Array<tool.CPoint>);
                for (availableSquare2 in this.availableSquares) {
                    var value5: Float;
                    value5 = this.cx + this.xr;
                    var value6: Float;
                    value6 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var value7: Float;
                    value7 = availableSquare2.cx + 0.5;
                    var value8: Float;
                    value8 = availableSquare2.cy + 0.5;
                    if (Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8)) >= 2.5) {
                        cPoints2.push(availableSquare2);
                    }
                }
                if (cPoints2.length == 0) {
                    destMove = this.getSquareRandom(1.25);
                } else {
                    destMove = this.rseed.arrayPick((cast cPoints2 : Array<Dynamic>));
                }
            } else {
                destMove = this.rseed.arrayPick((cast cPoints : Array<Dynamic>));
            }
            super.get_mvFly().goto(destMove.cx, destMove.cy);
            var value9: Float;
            if (this.bossLevel == 1) {
                var rseed2: Rand = this.rseed;
                var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = seed;
                value9 = 3.0 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            } else if (this.bossLevel == 2 || this.bossLevel == 3) {
                var rseed3: Rand = this.rseed;
                var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                value9 = 4.0 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            } else if (this.bossLevel == 4 || this.bossLevel == 5) {
                var rseed4: Rand = this.rseed;
                var seed3: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = seed3;
                value9 = 5.0 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            } else if (this.bossLevel == 6 || this.bossLevel == 7) {
                var rseed5: Rand = this.rseed;
                var seed4: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = seed4;
                value9 = 6.0 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * 2.0;
            } else {
                value9 = 3.0;
            }
            var moveSpeedMul: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = value9 * moveSpeedMul;
        }
        if (this.bossRushModifiers.moreTentacles > 0 && !(this.bossRushModifiers.enabled ? this.bossLevel == 4 : this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6) && (pr.Level.inlineL41(this._level.entitiesByClass, 31357) : Array<en.mob.boss.BeholderTtcl>).length < this.bossRushModifiers.moreTentacles && this.cd._hasSetF(-1648361472, this.bossRushModifiers.ttclCooldown * this.cd.baseFps, false)) {
            this.tentaclesAtk.prepare(null);
        }
        if (!this.cd.fastCheck.exists(-1665138688)) {
            if (this.affects[23].length > 0 || this.affects[8].length > 0) {
                return;
            }
            if (this.shockAtk != null && this.shockAtk.isReady() && this.spikesAreaTouched().length > 0 && this.lastSkillUsed != this.shockAtk && this.bossLevel >= 3) {
                this.shockAtk.prepare(null);
            } else if (this.megaShootSpikesAtk != null && this.megaShootSpikesAtk.isReady() && this.lastSkillUsed != this.megaShootSpikesAtk && (this.bossLevel >= 5 || this.nextIsMegaShoot)) {
                this.prepareMegaShoot();
            } else if (this.shootSpikesAtk != null && this.shootSpikesAtk.isReady() && this.lastSkillUsed != this.shootSpikesAtk) {
                var cPoints3: Array<tool.CPoint>;
                cPoints3 = ([] : Array<tool.CPoint>);
                for (availableSquare3 in this.availableSquares) {
                    var gameHero: en.Hero = this._level.game.hero;
                    var value10: Float;
                    value10 = gameHero.cx + gameHero.xr;
                    var value11: Float;
                    value11 = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
                    var value12: Float;
                    value12 = availableSquare3.cx + 0.5;
                    var value13: Float;
                    value13 = availableSquare3.cy + 0.5;
                    if (Math.sqrt((value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13)) > 10.0) {
                        cPoints3.push(availableSquare3);
                    }
                }
                var spotDest: tool.CPoint;
                spotDest = this.rseed.arrayPick((cast cPoints3 : Array<Dynamic>));
                var destX: Float;
                destX = (spotDest.cx + 0.5) * 24.0;
                var destY: Float;
                destY = (spotDest.cy + 0.5) * 24.0;
                var ang: Float;
                ang = Math.atan2(destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), destX - (this.cx + this.xr) * 24.0);
                var eye: HSprite;
                eye = this.eye;
                var x: Float;
                x = Math.cos(ang) * this.radius * 0.2;
                var y: Float;
                y = Math.sin(ang) * this.radius * 0.2;
                eye.x = x;
                eye.y = y;
                this.eye.set(null, null, 2);
                this.dashTo(destX, destY, 0.5, function(): Void {
                    this.shootSpikesAtk.prepare(null);
                });
            } else if (this.dashAtk != null && this.dashAtk.isReady() && this.lastSkillUsed != this.dashAtk) {
                this.dashAtk.prepare(null);
            }
        }
    }

    public function prepareMegaShoot(): Void {
        this.setPlatformsState(true);
        this.nextIsMegaShoot = false;
        var beh: en.mob.boss.Beholder = this;
        var cPoints: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (availableSquare in this.availableSquares) {
            if (availableSquare.cy <= beh.initialY / 24.0 - 5.0) {
                cPoints.push(availableSquare);
            }
        }
        var spotDest: tool.CPoint = this.rseed.arrayPick((cast cPoints : Array<Dynamic>));
        var destX: Int = spotDest.cx;
        var destY: Int = spotDest.cy;
        var eye: HSprite = this.eye;
        eye.x = 0.0;
        eye.y = 0.0;
        this.dashTo(destX * 24, destY * 24, 0.5, function(): Void {
            this.megaShootSpikesAtk.prepare(null);
        });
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
            var play: AnimManager = this.eyelid.get_anim().play("peaupiere", null, null);
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            var speed: Float = 0.25 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = speed;
            }
            play.onEnd(function() {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var arg0Eyelid: HSprite = this.eyelid;
                arg0Eyelid.set(null, "peaupiere");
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
        this.bHidden = !show;
        if (this.bHidden) {
            en.loot.Ammo.dropFromEntity(this, null, null);
            this.setAffectS(5, 99999.0);
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic {
                return viewport2.zoom;
            }, function(obj: Dynamic): Void {
                viewport2.set_zoom(cast(obj, Float));
            }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        } else {
            if (this.bossLevel != 1) {
                super.lockAiS(2.0);
                this._level.viewport.track(this, null);
                this.delayer.addS(null, () -> this._level.viewport.track(this._level.game.hero, null), 2.0);
            }
            super.removeAllAffects(5);
            var viewport3: Viewport = this._level.viewport;
            var defaultZoom: Float = this.defaultZoom;
            var tw3: Tweenie = viewport3.tw;
            tw3.create_(function(): Dynamic {
                return viewport3.zoom;
            }, function(obj: Dynamic): Void {
                viewport3.set_zoom(cast(obj, Float));
            }, null, defaultZoom, null, 500.0).update(viewport3.updateSizes);
        }
        this.hasEntityTouchChecks = !this.bHidden;
        this.setPlatformsState(this.bHidden);
    }

    public function onTtclDeath(ttcl: en.mob.boss.BeholderTtcl): Void {
        var alive: Int = 0;
        if (ttcl.hurtParent > 0.0) {
            super.removeAllAffects(5);
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(null, ttcl.hurtParent, null, this);
            var flag: Bool = (this.bossRushModifiers.enabled ? this.bossLevel == 4 : this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6);
            if (flag) {
                this.setAffectS(5, 99999.0);
            } else {
                this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (ttcl.cx + ttcl.xr) * 24.0, (ttcl.cy + ttcl.yr) * 24.0, 0.0, 2739096, 12536545, null, true, null);
            }
        }
        var flag2: Bool = (this.bossRushModifiers.enabled ? this.bossLevel == 4 : this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6);
        if (flag2) {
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
        this.setAffectS(5, 99999.0);
        this.dashTo(this.initialX, this.initialY, 0.25, () -> this.bossLevelUp());
    }

    public override function onBossLevelUp(): Void {
        super.onBossLevelUp();
        this.hasSpikesOut = false;
        this.isAttacking = false;
        this.lastSkillUsed = null;
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return this.radius;
        }, function(_setV: Dynamic): Void {
            this.radius = cast(_setV, Float);
        }, null, 24.0 * this.radiusC, 200.0);
        if (this.bossLevel != 1) {
            this._level.viewport.track(this, null);
            this._level.game.hero.setAffectS(5, 1.1);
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
                var n: Int;
                n = this.chainLeft.length * 5;
                for (i in 0...n) {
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
                    var n2: Int;
                    n2 = this.chainLeft.length * 5;
                    for (i in 0...n2) {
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
                            var n3: Int;
                            n3 = this.chainRight.length * 5;
                            for (i in 0...n3) {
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
                                    var n4: Int;
                                    n4 = this.chainTop.length * 5;
                                    for (i in 0...n4) {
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
                                        var n5: Int;
                                        n5 = this.chainTop.length * 5;
                                        for (i in 0...n5) {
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
        var yTtcl: Int = this.bossRoom.getMarker("BossDoor", null).cy + this.bossRoom.y;
        var carriedInfectionNumber: Int = super.countAffect(115);
        var i: Int = 0;
        var tentacle: en.mob.boss.BeholderTtcl;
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
        var flag: Bool = (this.bossRushModifiers.enabled ? this.bossLevel == 4 : this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6);
        if (flag || this.bossRushModifiers.moreTentacles > 0) {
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
        super.onStep();
        if (this.hasSpikesOut) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (this.cx + this.xr) * 24.0;
                    var value3: Float;
                    value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                if ((e1.radius + this.radius * 0.75) * (e1.radius + this.radius * 0.75) >= value && !e1.cd._hasSetF(-1646264320, 0.25 * e1.cd.baseFps, false) && tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("dash").power, null, e1).isSuccess()) {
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
        var cont: h2d.Layers = this.cont;
        if (cont != null && cont.parent != null) {
            cont.parent.removeChild(cont);
        }
        this.cont.removeChildren();
        var contMandible: h2d.Layers = this.contMandible;
        if (contMandible != null && contMandible.parent != null) {
            contMandible.parent.removeChild(contMandible);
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
        cd2._unsetK(-1660944384);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(-1671430144);
        super.cleanDOT();
        this.setAffectS(5, 99999.0);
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
        var lastStablePt: tool.CPoint = this.lastStablePt;
        var bossRoomX: Int = this.bossRoom.x;
        var mCx: Int = m.cx;
        lastStablePt.cx = bossRoomX + mCx;
        var bossRoomY: Int = this.bossRoom.y;
        var mCy: Int = m.cy;
        lastStablePt.cy = bossRoomY + mCy;
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
        this.bdx = this.bdy = 0.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(335544320, this.cd.baseFps, false);
        if (this.speedDash != null) {
            var value: Float = (this.cx + this.xr) * 24.0;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var tX2: Float = this.tX;
            if ((value - tX2) * (value - tX2) + (value2 - this.tY) * (value2 - this.tY) <= 1296.0) {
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
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("shock");
            var cd3: Cooldown = this._level.cd;
            var value3: Float = 0.2 * this._level.cd.baseFps;
            var flag: Bool;
            if (cd3.fastCheck.exists(775946240)) {
                flag = true;
            } else {
                cd3._setCd(775946240, value3, false, null);
                flag = false;
            }
            if (!flag) {
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.shockArea, null);
                }
                for (e in this.spikesAreaTouched()) {
                    var ad: tool.atk.AttackData;
                    ad = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    ad.addTag(7);
                    tool.atk.AttackUtils.hit(ad, e);
                }
            }
            var cd4: Cooldown = this._level.cd;
            var value4: Float = 0.2 * this._level.cd.baseFps;
            var flag2: Bool;
            if (cd4.fastCheck.exists(780140544)) {
                flag2 = true;
            } else {
                cd4._setCd(780140544, value4, false, null);
                flag2 = false;
            }
            if (!flag2) {
                this._level.fx.shockBeholder((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius + inf.radius * 24.0, 15601937, 14970921);
            }
        }
        if (this.bHidden) {
            return;
        }
        super.preventBossFightEscape();
    }

    public override function postUpdate(): Void {
        if (this.canBreath) {
            if (this.affects[23].length <= 0) {
                this.sprScaleX = this.sprScaleY = 1.0 + super.get_tmod() * Math.cos(Std.int(pr.Game.ME.ftime) / this.speedBreathing) * 0.02 * (this.affects[24].length > 0 ? 0.05 : 1.0);
            }
        }
        var eyeReflect2: HSprite = this.eyeReflect;
        eyeReflect2.posChanged = true;
        @:bypassAccessor eyeReflect2.x = this.eye.x;
        eyeReflect2.posChanged = true;
        @:bypassAccessor eyeReflect2.y = this.eye.y;
        super.postUpdate();
        if (this.life > 0 && !super.moveBlocked()) {
            this.xr += Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.015 * (this.affects[24].length > 0 ? 0.05 : 1.0) * super.get_tmod();
            this.yr += Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.012 * (this.affects[24].length > 0 ? 0.05 : 1.0) * super.get_tmod();
        }
        var contMandible2: h2d.Layers = this.contMandible;
        contMandible2.posChanged = true;
        @:bypassAccessor contMandible2.x = this.spr.x;
        contMandible2.posChanged = true;
        @:bypassAccessor contMandible2.y = this.spr.y;
        var contMandible3: h2d.Layers = this.contMandible;
        contMandible3.posChanged = true;
        @:bypassAccessor contMandible3.x = this.spr.x;
        contMandible3.posChanged = true;
        @:bypassAccessor contMandible3.y = this.spr.y + (this.sprScaleY - 1.0) * 250.0;
        var cont: h2d.Layers = this.cont;
        cont.posChanged = true;
        @:bypassAccessor cont.x = this.spr.x;
        cont.posChanged = true;
        @:bypassAccessor cont.y = this.spr.y;
        if (this.affects[23].length <= 0) {
            var mouth: HSprite = this.mouth;
            var scaleX: Float = 1.0 + super.get_tmod() * Math.cos(Std.int(pr.Game.ME.ftime) / (this.speedBreathing * 2)) * 0.05 * (this.affects[24].length > 0 ? 0.05 : 1.0);
            mouth.posChanged = true;
            @:bypassAccessor mouth.scaleX = scaleX;
            mouth.posChanged = true;
            @:bypassAccessor mouth.scaleY = scaleX;
        }
        var shell: HSprite = this.shell;
        shell.posChanged = true;
        @:bypassAccessor shell.y = -60.0 - (this.sprScaleY - 1.0) * 100.0;
        this.eyelid.set_colorMatrix(this.spr.get_colorMatrix());
        this.mouth.set_colorMatrix(this.spr.get_colorMatrix());
        this.shell.set_colorMatrix(this.spr.get_colorMatrix());
        if (this.bHidden) {
            this._level.fx.shieldBeholder(this);
        }
        var value: Float = (this.dxChainTop *= (this.dx != 0.0 ? 0.95 : 0.98));
        if ((value < 0.0 ? -value : value) <= 0.01) {
            this.dxChainTop = 0.0;
        }
        var value2: Float = (this.dxChainLR *= (this.dy != 0.0 ? 0.95 : 0.98));
        if ((value2 < 0.0 ? -value2 : value2) <= 0.01) {
            this.dxChainLR = 0.0;
        }
        if (this.bossLevel <= 1) {
            var sprX: Float = this.anchorLeft.spr.x;
            var sprY: Float = this.anchorLeft.spr.y;
            var value3: Float = (this.cx + this.xr) * 24.0 + this.contChainLeft.x;
            var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.contChainLeft.y;
            var n: Int = Std.int(Math.sqrt((sprX - value3) * (sprX - value3) + (sprY - value4) * (sprY - value4)) / this.heiChain);
            n++;
            if (this.spr.x - this.anchorLeft.spr.x + this.contChainLeft.x < 0.0) {
                n = 0;
            }
            for (i in 0...n) {
                var chainLeft: Array<HSprite> = cast this.chainLeft;
                if (chainLeft[i] == null) {
                    var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
                    var n2: Null<Int> = 0;
                    var centerFactorX: Null<Float> = 0.5;
                    var centerFactorY: Null<Float> = cast 0;
                    var __dcNs: Null<Bool> = null;
                    var contChainLeft2: h2d.Object = this.contChainLeft;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    if (n2 == null) {
                        n2 = 0;
                    }
                    var hSprite: HSprite = new HSprite(get2, "beholderChain", n2);
                    if (contChainLeft2 != null) {
                        contChainLeft2.addChild(hSprite);
                    }
                    var pivot3: SpritePivot = hSprite.pivot;
                    pivot3.centerFactorX = cast(centerFactorX, Float);
                    pivot3.centerFactorY = cast(centerFactorY, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    if (__dcNs != null) {
                        hSprite.smooth = __dcNs;
                    }
                    (cast hSprite.addShader(new DirLighted()) : DirLighted);
                    var normalMap: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)));
                    var scale__2: h3d.Vector = normalMap.scale;
                    @:bypassAccessor scale__2.x = -1.0;
                    @:bypassAccessor scale__2.y = 1.0;
                    scale__2.z = 1.0;
                    scale__2.w = 1.0;
                    (cast hSprite.addShader(normalMap) : NormalMap);
                    hSprite.posChanged = true;
                    @:bypassAccessor hSprite.y = i * this.heiChain;
                    this.chainLeft.push(hSprite);
                }
            }
            while (n < this.chainLeft.length) {
                var pop2: HSprite = this.chainLeft.pop();
                if (pop2 != null && pop2.parent != null) {
                    pop2.parent.removeChild(pop2);
                }
            }
            var n3: Int = 0;
            for (item in this.chainLeft) {
                var value5: Float = 10.0 * Math.sin(1.57 * n3 * 0.5);
                var me: pr.Game = pr.Game.ME;
                var ftime2: Float = me.ftime;
                var value6: Float = Math.sin(Std.int(ftime2) * 0.5);
                var value7: Float = value5 * value6;
                var dxChainLR2: Float = this.dxChainLR;
                var x: Float = value7 * dxChainLR2;
                item.posChanged = true;
                @:bypassAccessor item.x = x;
                n3++;
            }
            for (i2 in 0...(this.chainLeft.length)) {
                var chainLeft3: HSprite = this.chainLeft[i2];
                var chainLeft4: HSprite = this.chainLeft[i2 + 1];
                if (chainLeft4 == null) {
                    continue;
                }
                var y2: Float = chainLeft4.y;
                var value8: Float = chainLeft3.y - y2;
                var x2: Float = chainLeft4.x;
                var rotation: Float = Math.atan2(value8, chainLeft3.x - x2) - 1.57075 + 3.1415;
                chainLeft3.posChanged = true;
                @:bypassAccessor chainLeft3.rotation = rotation;
            }
            this.anchorLeft.update();
        }
        if (this.bossLevel <= 3) {
            var sprX2: Float = this.anchorRight.spr.x;
            var sprY2: Float = this.anchorRight.spr.y;
            var value9: Float = (this.cx + this.xr) * 24.0 + this.contChainRight.x;
            var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.contChainRight.y;
            var n4: Int = Std.int(Math.sqrt((sprX2 - value9) * (sprX2 - value9) + (sprY2 - value10) * (sprY2 - value10)) / this.heiChain);
            n4++;
            if (this.spr.x - this.anchorRight.spr.x + this.contChainRight.x > 0.0) {
                n4 = 0;
            }
            for (i3 in 0...n4) {
                var chainRight: Array<HSprite> = cast this.chainRight;
                if (chainRight[i3] == null) {
                    var get4: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
                    var n5: Null<Int> = 0;
                    var centerFactorX2: Null<Float> = 0.5;
                    var centerFactorY2: Null<Float> = cast 0;
                    var __dcNs: Null<Bool> = null;
                    var contChainRight2: h2d.Object = this.contChainRight;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    if (n5 == null) {
                        n5 = 0;
                    }
                    var hSprite2: HSprite = new HSprite(get4, "beholderChain", n5);
                    if (contChainRight2 != null) {
                        contChainRight2.addChild(hSprite2);
                    }
                    var pivot4: SpritePivot = hSprite2.pivot;
                    pivot4.centerFactorX = cast(centerFactorX2, Float);
                    pivot4.centerFactorY = cast(centerFactorY2, Float);
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    if (__dcNs != null) {
                        hSprite2.smooth = __dcNs;
                    }
                    (cast hSprite2.addShader(new DirLighted()) : DirLighted);
                    var normalMap2: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)));
                    var scale__3: h3d.Vector = normalMap2.scale;
                    @:bypassAccessor scale__3.x = 1.0;
                    @:bypassAccessor scale__3.y = -1.0;
                    scale__3.z = 1.0;
                    scale__3.w = 1.0;
                    (cast hSprite2.addShader(normalMap2) : NormalMap);
                    hSprite2.posChanged = true;
                    @:bypassAccessor hSprite2.y = i3 * this.heiChain;
                    this.chainRight.push(hSprite2);
                }
            }
            while (n4 < this.chainRight.length) {
                var pop3: HSprite = this.chainRight.pop();
                if (pop3 != null && pop3.parent != null) {
                    pop3.parent.removeChild(pop3);
                }
            }
            var n6: Int = 0;
            for (item2 in this.chainRight) {
                var value11: Float = 10.0 * Math.sin(1.57 * n6 * 0.5);
                var me2: pr.Game = pr.Game.ME;
                var ftime3: Float = me2.ftime;
                var value12: Float = Math.sin(Std.int(ftime3) * 0.5);
                var value13: Float = value11 * value12;
                var dxChainLR3: Float = this.dxChainLR;
                var x5: Float = value13 * dxChainLR3;
                item2.posChanged = true;
                @:bypassAccessor item2.x = x5;
                n6++;
            }
            for (i4 in 0...(this.chainRight.length)) {
                var chainRight3: HSprite = this.chainRight[i4];
                var chainRight4: HSprite = this.chainRight[i4 + 1];
                if (chainRight4 == null) {
                    continue;
                }
                var y3: Float = chainRight4.y;
                var value14: Float = chainRight3.y - y3;
                var x3: Float = chainRight4.x;
                var rotation2: Float = Math.atan2(value14, chainRight3.x - x3) - 1.57075 + 3.1415;
                chainRight3.posChanged = true;
                @:bypassAccessor chainRight3.rotation = rotation2;
            }
            this.anchorRight.update();
        }
        if (this.bossLevel <= 5) {
            var sprX3: Float = this.anchorTop.spr.x;
            var sprY3: Float = this.anchorTop.spr.y;
            var value15: Float = (this.cx + this.xr) * 24.0;
            var value16: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.contChainTop.y;
            var n7: Int = Std.int(Math.sqrt((sprX3 - value15) * (sprX3 - value15) + (sprY3 - value16) * (sprY3 - value16)) / this.heiChain);
            n7++;
            if (this.spr.y - this.anchorTop.spr.y + this.contChainTop.y < 0.0) {
                n7 = 0;
            }
            for (i5 in 0...n7) {
                if (this.chainTop[i5] == null) {
                    var get5: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
                    var n8: Null<Int> = 0;
                    var centerFactorX3: Null<Float> = 0.5;
                    var centerFactorY3: Null<Float> = cast 0;
                    var __dcNs: Null<Bool> = null;
                    var contChainTop2: h2d.Object = this.contChainTop;
                    if (centerFactorY3 == null) {
                        centerFactorY3 = 0.0;
                    }
                    if (centerFactorX3 == null) {
                        centerFactorX3 = 0.0;
                    }
                    if (n8 == null) {
                        n8 = 0;
                    }
                    var hSprite3: HSprite = new HSprite(get5, "beholderChain", n8);
                    if (contChainTop2 != null) {
                        contChainTop2.addChild(hSprite3);
                    }
                    var pivot5: SpritePivot = hSprite3.pivot;
                    pivot5.centerFactorX = cast(centerFactorX3, Float);
                    pivot5.centerFactorY = cast(centerFactorY3, Float);
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                    if (__dcNs != null) {
                        hSprite3.smooth = __dcNs;
                    }
                    (cast hSprite3.addShader(new DirLighted()) : DirLighted);
                    var normalMap3: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beholder_n.png", hxd.res.Image); }) : hxd.res.Image)));
                    var scale__4: h3d.Vector = normalMap3.scale;
                    @:bypassAccessor scale__4.x = -1.0;
                    @:bypassAccessor scale__4.y = -1.0;
                    scale__4.z = 1.0;
                    scale__4.w = 1.0;
                    (cast hSprite3.addShader(normalMap3) : NormalMap);
                    hSprite3.posChanged = true;
                    var heiChain: Int = this.heiChain;
                    @:bypassAccessor hSprite3.y = i5 * heiChain;
                    this.chainTop.push(hSprite3);
                }
            }
            while (n7 < this.chainTop.length) {
                var pop4: HSprite = this.chainTop.pop();
                if (pop4 != null && pop4.parent != null) {
                    pop4.parent.removeChild(pop4);
                }
            }
            var n9: Int = 0;
            for (item3 in this.chainTop) {
                var value17: Float = 10.0 * Math.sin(1.57 * n9 * 0.5);
                var me3: pr.Game = pr.Game.ME;
                var ftime4: Float = me3.ftime;
                var value18: Float = Math.sin(Std.int(ftime4) * 0.5);
                var value19: Float = value17 * value18;
                var dxChainTop: Float = this.dxChainTop;
                var x6: Float = value19 * dxChainTop;
                item3.posChanged = true;
                @:bypassAccessor item3.x = x6;
                n9++;
            }
            for (i6 in 0...(this.chainTop.length)) {
                var chainTop: HSprite = this.chainTop[i6];
                var chainTop2: HSprite = this.chainTop[i6 + 1];
                if (chainTop2 == null) {
                    continue;
                }
                var y4: Float = chainTop2.y;
                var value20: Float = chainTop.y - y4;
                var x4: Float = chainTop2.x;
                var rotation3: Float = Math.atan2(value20, chainTop.x - x4) - 1.57075 + 3.1415;
                chainTop.posChanged = true;
                @:bypassAccessor chainTop.rotation = rotation3;
            }
            this.anchorTop.update();
        }
        var contChainTop3: h2d.Object = this.contChainTop;
        contChainTop3.posChanged = true;
        @:bypassAccessor contChainTop3.y = -115.0 - (this.sprScaleX - 1.0) * 150.0;
        var contChainLeft3: h2d.Object = this.contChainLeft;
        contChainLeft3.posChanged = true;
        @:bypassAccessor contChainLeft3.x = -120.0 - (this.sprScaleX - 1.0) * 150.0;
        var contChainRight3: h2d.Object = this.contChainRight;
        contChainRight3.posChanged = true;
        @:bypassAccessor contChainRight3.x = 120.0 + (this.sprScaleX - 1.0) * 150.0;
        var contChainLeft4: h2d.Object = this.contChainLeft;
        var contChainRight4: h2d.Object = this.contChainRight;
        contChainRight4.posChanged = true;
        contChainLeft4.posChanged = true;
        @:bypassAccessor contChainLeft4.y = @:bypassAccessor contChainRight4.y = this.y_offsetChainLR;
        var contChainLeft5: h2d.Object = this.contChainLeft;
        var rotation4: Float = Math.atan2(this.spr.y - this.anchorLeft.spr.y + this.contChainLeft.y, this.spr.x - this.anchorLeft.spr.x + this.contChainLeft.x) + 1.57;
        contChainLeft5.posChanged = true;
        @:bypassAccessor contChainLeft5.rotation = rotation4;
        var contChainRight5: h2d.Object = this.contChainRight;
        var rotation5: Float = Math.atan2(this.spr.y - this.anchorRight.spr.y + this.contChainRight.y, this.spr.x - this.anchorRight.spr.x + this.contChainRight.x) + 1.57;
        contChainRight5.posChanged = true;
        @:bypassAccessor contChainRight5.rotation = rotation5;
        var contChainTop4: h2d.Object = this.contChainTop;
        var rotation6: Float = Math.atan2(this.spr.y - this.anchorTop.spr.y + this.contChainTop.y, this.spr.x - this.anchorTop.spr.x) + 1.57;
        contChainTop4.posChanged = true;
        @:bypassAccessor contChainTop4.rotation = rotation6;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var rseed2: Rand = this.rseed;
        var seed: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = seed;
        if (!cd2._hasSetF(1514143744, (2.0 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 2.0) * cd3.baseFps, false)) {
            var play: AnimManager = this.eyelid.get_anim().play("peaupiere", null, null);
            var rseed3: Rand = this.rseed;
            var seed2: Float = (rseed3.seed * 16807.0) % 2147483647.0;
            rseed3.seed = seed2;
            var speed: Float = 0.25 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = speed;
            }
            play.onEnd((function(rpOwner:en.mob.boss.Beholder) return function() {
        var pivot2: SpritePivot;
        var eyeReflect2: LibGroup;
        var libGroup: LibGroup;
        var frameData: FrameData;
        var arg0Eyelid: HSprite = rpOwner.eyelid;
                arg0Eyelid.set(null, "peaupiere");
    })(this));
        }
        var cd4: tool.Cooldown = this.cd;
        var cd5: tool.Cooldown = this.cd;
        var rseed4: Rand = this.rseed;
        var seed3: Float = (rseed4.seed * 16807.0) % 2147483647.0;
        rseed4.seed = seed3;
        if (!cd4._hasSetF(-1644167168, (1.0 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0) * cd5.baseFps, false)) {
            this._level.fx.slimeBeholder(this);
        }
        if (!super.isReady() || this.life <= 0 || this.isDying) {
            return;
        }
        if (this.affects[8].length > 0) {
            this.angDizzy += 0.2 * super.get_tmod();
            var eye2: HSprite = this.eye;
            var x7: Float = Math.cos(this.angDizzy) * this.radius * 0.2;
            var y: Float = Math.sin(this.angDizzy) * this.radius * 0.2;
            eye2.posChanged = true;
            @:bypassAccessor eye2.x = x7;
            eye2.posChanged = true;
            @:bypassAccessor eye2.y = y;
        } else {
            if (!super.hasSkillCharging() && !this.hasSpikesOut && !this.isScreaming && !this.isAttacking) {
                var ang: Float = 0.0;
                var value21: Float;
                if (this._level.game.hero.affects[48].length > 0 && (this.bossRushModifiers.enabled ? this.bossLevel == 4 : this.bossLevel == 2 || this.bossLevel == 4 || this.bossLevel == 6)) {
                    var rpCd = this.cd;
                    var rpBase = this.cd;
                        if (!rpCd._hasSetF(-1642070016, (0.3 + Math.random() / 4.0) * rpBase.baseFps, false)) {
                            ang = Math.random() * (Math.PI * 0.2 - Math.PI * 0.8) + Math.PI * 0.8;
                            var eye3: HSprite = this.eye;
                            var x8: Float = Math.cos(ang) * this.radius * 0.2;
                            var y5: Float = Math.sin(ang) * this.radius * 0.2;
                            eye3.posChanged = true;
                            @:bypassAccessor eye3.x = x8;
                            eye3.posChanged = true;
                            @:bypassAccessor eye3.y = y5;
                        }
                    } else {
                        var hero = this._level.game.hero;
                        if (hero == null) {
                            value21 = 0.0;
                        } else {
                            value21 = Math.atan2((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (hero.cx + hero.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                        }
                        ang = value21;
                        var eye = this.eye;
                        var x9 = Math.cos(ang) * this.radius * 0.2;
                        var y6 = Math.sin(ang) * this.radius * 0.2;
                        eye.posChanged = true;
                        @:bypassAccessor eye.x = x9;
                        eye.posChanged = true;
                        @:bypassAccessor eye.y = y6;
                }
            }
        }
        var eyeReflect3: HSprite = this.eyeReflect;
        eyeReflect3.posChanged = true;
        @:bypassAccessor eyeReflect3.x = this.eye.x;
        eyeReflect3.posChanged = true;
        @:bypassAccessor eyeReflect3.y = this.eye.y;
        if (!this.isAttacking) {
            var gameHero: en.Hero = this._level.game.hero;
            var value22: Float;
            if (gameHero == null) {
                value22 = 99999.0;
            } else {
                var value23: Float;
                if (gameHero == null) {
                    value23 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var value24: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value25: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero.cy + gameHero.yr - rpHalf * gameHero.hei);
                    value23 = value24 * value24 + value25 * value25;
                }
                value22 = Math.sqrt(value23);
            }
            if (value22 < 13.0) {
                var isZoomed: Bool = cast(this.isZoomed, Bool);
                if (!isZoomed) {
                    this.isZoomed = true;
                    var viewport2: Viewport = this._level.viewport;
                    var defaultZoom: Float = this.defaultZoom;
                    var tw2: Tweenie = viewport2.tw;
                    tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(obj: Dynamic): Void { viewport2.set_zoom(cast(obj, Float)); }, null, defaultZoom, null, cast 2000).update(viewport2.updateSizes);
                }
            } else {
                var gameHero2: en.Hero = this._level.game.hero;
                var value26: Float;
                if (gameHero2 == null) {
                    value26 = 99999.0;
                } else {
                    var value27: Float;
                    if (gameHero2 == null) {
                        value27 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value28: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                        var value29: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero2.cy + gameHero2.yr - rpHalf * gameHero2.hei);
                        value27 = value28 * value28 + value29 * value29;
                    }
                    value26 = Math.sqrt(value27);
                }
                if (value26 > 20.0 && cast(this.isZoomed, Bool)) {
                    this.isZoomed = false;
                    var viewport3: Viewport = this._level.viewport;
                    var tw3: Tweenie = viewport3.tw;
                    tw3.create_(function(): Dynamic { return viewport3.zoom; }, function(obj: Dynamic): Void { viewport3.set_zoom(cast(obj, Float)); }, null, 0.5, null, cast 2000).update(viewport3.updateSizes);
                }
            }
        }
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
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
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.9, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.7, cond: null });
        this.levelUpSteps.push({ curLB: 3, lifeStep: 0.5, cond: null });
        this.levelUpSteps.push({ curLB: 4, lifeStep: 0.4, cond: null });
        this.levelUpSteps.push({ curLB: 5, lifeStep: 0.3, cond: null });
        this.levelUpSteps.push({ curLB: 6, lifeStep: 0.15, cond: null });
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Beholder.__eclids;
    }
}

private class Anchor {
    public var spr: HSprite;
    public var b: en.mob.boss.Beholder;
    public var pos: Direction;
    public var dx: Float;
    public var dy: Float;

    public function new(b: en.mob.boss.Beholder, pos: Direction) {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        this.b = b;
        this.pos = pos;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "chainAnchor", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.spr = hSprite;
        this.spr.get_anim().play("chainAnchor", null, null).loop(null);
        b._level.scroller.addChildAt(this.spr, Const.DP_FOREGROUND);
        switch (pos) {
            case Up:
                var spr2: HSprite = this.spr;
                spr2.rotation = 3.142;
            case Left:
                var spr3: HSprite = this.spr;
                spr3.rotation = 1.57;
            case Right:
                var spr4: HSprite = this.spr;
                spr4.rotation = -1.57;
            default:
        }
        switch (pos) {
            case Up:
                var spr5: HSprite = this.spr;
                var value: Float = b.cx + b.xr;
                var y: Int = this.b._level.map.getCeilY(b.cx, b.cy, true, null) * 24;
                spr5.x = value * 24.0;
                spr5.y = y;
            case Left:
                var spr6: HSprite = this.spr;
                var x: Int = this.b._level.map.getLeftWall(b.cx, b.cy, true) * 24;
                spr6.x = x;
                spr6.y = (b.cy + b.yr) * 24.0 + b.y_offsetChainLR;
            case Right:
                var spr7: HSprite = this.spr;
                var x2: Int = (this.b._level.map.getRightWall(b.cx, b.cy, true) + 1) * 24;
                spr7.x = x2;
                spr7.y = (b.cy + b.yr) * 24.0 + b.y_offsetChainLR;
            default:
        }
        this.dx = this.dy = 0.0;
    }

    public function update(): Void {
        var enumIndex: Int = Type.enumIndex(this.pos);
        switch (enumIndex) {
            case 0:
                this.dx = (this.b.spr.x - this.spr.x) * 0.15;
            case 2:
                this.dy = (this.b.spr.y + this.b.y_offsetChainLR - this.spr.y) * 0.15;
                var hasCollEq: Bool;
                if (this.dy > 0.0) {
                    var map2: LevelMap;
                    map2 = this.b._level.map;
                    var n: Int;
                    n = Std.int(this.spr.x / 24.0) - 1;
                    var n2: Int;
                    n2 = Std.int(this.spr.y / 24.0) + 2;
                    if (map2.hasCollEq(n, n2, 225, 1)) {
                        var map3: LevelMap;
                        map3 = this.b._level.map;
                        var n3: Int;
                        n3 = Std.int(this.spr.x / 24.0);
                        var n4: Int;
                        n4 = Std.int(this.spr.y / 24.0) + 2;
                        hasCollEq = map3.hasCollEq(n3, n4, 225, 1);
                    } else {
                        hasCollEq = true;
                    }
                } else {
                    hasCollEq = false;
                }
                if (hasCollEq) {
                    this.dy = 0.0;
                }
                var hasCollEq2: Bool;
                if (this.dy < 0.0) {
                    var map4: LevelMap;
                    map4 = this.b._level.map;
                    var n5: Int;
                    n5 = Std.int(this.spr.x / 24.0) - 1;
                    var n6: Int;
                    n6 = Std.int(this.spr.y / 24.0) - 2;
                    if (map4.hasCollEq(n5, n6, 225, 1)) {
                        var map5: LevelMap;
                        map5 = this.b._level.map;
                        var n7: Int;
                        n7 = Std.int(this.spr.x / 24.0);
                        var n8: Int;
                        n8 = Std.int(this.spr.y / 24.0) - 2;
                        hasCollEq2 = map5.hasCollEq(n7, n8, 225, 1);
                    } else {
                        hasCollEq2 = true;
                    }
                } else {
                    hasCollEq2 = false;
                }
                if (hasCollEq2) {
                    this.dy = 0.0;
                }
            case 3:
                this.dy = (this.b.spr.y + this.b.y_offsetChainLR - this.spr.y) * 0.15;
                var hasCollEq3: Bool;
                if (this.dy > 0.0) {
                    var map6: LevelMap;
                    map6 = this.b._level.map;
                    var n9: Int;
                    n9 = Std.int(this.spr.x / 24.0);
                    var n10: Int;
                    n10 = Std.int(this.spr.y / 24.0) + 2;
                    if (map6.hasCollEq(n9, n10, 225, 1)) {
                        var map7: LevelMap;
                        map7 = this.b._level.map;
                        var n11: Int;
                        n11 = Std.int(this.spr.x / 24.0) - 1;
                        var n12: Int;
                        n12 = Std.int(this.spr.y / 24.0) + 2;
                        hasCollEq3 = map7.hasCollEq(n11, n12, 225, 1);
                    } else {
                        hasCollEq3 = true;
                    }
                } else {
                    hasCollEq3 = false;
                }
                if (hasCollEq3) {
                    this.dy = 0.0;
                }
                var hasCollEq4: Bool;
                if (this.dy < 0.0) {
                    var map8: LevelMap;
                    map8 = this.b._level.map;
                    var n13: Int;
                    n13 = Std.int(this.spr.x / 24.0);
                    var n14: Int;
                    n14 = Std.int(this.spr.y / 24.0) - 2;
                    if (map8.hasCollEq(n13, n14, 225, 1)) {
                        var map9: LevelMap;
                        map9 = this.b._level.map;
                        var n15: Int;
                        n15 = Std.int(this.spr.x / 24.0) - 1;
                        var n16: Int;
                        n16 = Std.int(this.spr.y / 24.0) - 2;
                        hasCollEq4 = map9.hasCollEq(n15, n16, 225, 1);
                    } else {
                        hasCollEq4 = true;
                    }
                } else {
                    hasCollEq4 = false;
                }
                if (hasCollEq4) {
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
        var x: Float = spr2.x + this.dx * this.b.get_tmod();
        spr2.x = x;
        var spr3: HSprite = this.spr;
        var y: Float = spr3.y + this.dy * this.b.get_tmod();
        spr3.y = y;
        var anim: AnimManager = this.spr.get_anim();
        var dx3_2: Float;
        if (this.pos == Direction.Up) {
            var dx3: Float = this.dx;
            dx3_2 = (dx3 < 0.0 ? -dx3 : dx3);
        } else {
            var dy3: Float = this.dy;
            dx3_2 = (dy3 < 0.0 ? -dy3 : dy3);
        }
        anim.genSpeed = dx3_2 * 0.25;
        var dx4: Float = this.dx;
            var flag: Bool;
        if (!((dx4 < 0.0 ? -dx4 : dx4) > 2.0)) {
            var dy4: Float = this.dy;
            flag = (dy4 < 0.0 ? -dy4 : dy4) > 2.0;
        } else {
            flag = true;
        }
            var flag2: Bool;
        if (flag) {
            var bCd: tool.Cooldown = this.b.cd;
            var n17: Int = -1658847232 | (Type.enumIndex(this.pos) & 2097151);
            var value: Float = 0.03 * this.b.cd.baseFps;
            var flag3: Bool;
            if (bCd.fastCheck.exists(n17)) {
                flag3 = true;
            } else {
                bCd._setF(n17, value, false);
                flag3 = false;
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.b._level.fx.beholderAnchor(this.spr.x, this.spr.y, this.pos, (this.pos == Direction.Up ? (this.dx > 0.0 ? 1 : -1) : (this.dy > 0.0 ? 1 : -1)));
        }
    }
}
