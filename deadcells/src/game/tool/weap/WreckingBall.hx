// This file has been completely decompiled.
package tool.weap;

import achievements.EAchievement;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_23283;
import tool.Cooldown.__ClosureCtx_23287;
class WreckingBall extends tool.Cooldown.Weapon {
    public var chain: tool.Chain;
    public var touchGroundSfx: hxd.res.Sound;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
    public var enemiesKilledInOneSwing: Int;
    public var chainedEntity: Entity;
    public var onWorldAmmo: en.bu.WreckingBallHeroAmmo;

    public function new(o: en.Hero, i: tool.InventItem) {
        var var26: (Void -> Float);
        var var38: (Void -> Float);
        this.onWorldAmmo = null;
        this.chainedEntity = null;
        super(o, i);
        this.touchGroundSfx = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/beheaded_tracks.json", hxd.res.Resource));
        this.chain = new tool.Chain(null, "servanteChain", false, null);
        this.chain.canCollide = true;
        this.chain.init(this.owner._level, 20, null, null);
        this.chain.setMode(tool.ChainMode.InverseKinematic);
        var chain2: tool.Chain = this.chain;
        var chainEndX: (Void -> Null<Float>) = this.getChainEndX;
        if (chainEndX == null) {
            var26 = null;
        } else {
            var26 = () -> cast(chainEndX(), Float);
        }
        chain2.getEndX = var26;
        var chain3: tool.Chain = this.chain;
        var chainEndY: (Void -> Null<Float>) = this.getChainEndY;
        if (chainEndY == null) {
            var38 = null;
        } else {
            var38 = () -> cast(chainEndY(), Float);
        }
        chain3.getEndY = var38;
        this.chain.getStartX = this.getChainStartX;
        this.chain.getStartY = this.getChainStartY;
    }

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        var impactBehindArea: tool.Area = cast null;
        var var22: (Void -> Void);
        var var94: (Void -> Void);
        var var103: Float;
        super.initSkill(idx, chainInf, s);
        switch (idx) {
            case 1:
                var areaShape: Int = chainInf.area.shape;
                switch (areaShape) {
                    case 0:
                        impactBehindArea = new tool.Area(0.5 * chainInf.area.width * 24.0, null);
                    case 1:
                        impactBehindArea = new tool.Area(chainInf.area.width * 24.0, chainInf.area.height * 24.0);
                }
                impactBehindArea.setRelativePos(this.owner, impactBehindArea.widPx * -0.5 - chainInf.area.offsetCaseX * 24.0, chainInf.area.offsetCaseY * 24.0);
                var firstImpactDone: Array<Dynamic> = [false];
                var var20: (Void -> Int) = () -> {
        var var1: Array<Dynamic> = firstImpactDone;
        var1[0] = false;
        this.enemiesKilledInOneSwing = 0;
        return 0;
    };
                var22 = var20;
                s.dynOnChargeStart = var22;
                s.dynOnCharging = function(__lam0: Float): Void { __anon_36301(__ClosureCtx_23283.Ctx(chainInf, s, impactBehindArea, firstImpactDone, this), __lam0); };
            case 3:
                var startCoords: Array<tool.FPoint> = ([] : Array<tool.FPoint>);
                var startDx: Array<Float> = [0.0];
                var startDy: Array<Float> = [0.0];
                var lastCoords: Array<tool.FPoint> = ([] : Array<tool.FPoint>);
                var bullet: Array<en.bu.WreckingBallHero> = ([] : Array<en.bu.WreckingBallHero>);
                var var93: (Void -> Int) = () -> {
        var onWorldAmmo3: en.bu.WreckingBallHeroAmmo;
        var onWorldAmmo2: en.bu.WreckingBallHeroAmmo;
        var var69: Array<Dynamic>;
        var fPoint2: tool.FPoint;
        var var93: Entity;
        var var95: Entity;
        var var21: Entity;
        var var97: Array<Dynamic>;
        var var99: tool.FPoint;
        var var23: Array<Float>;
        var var124: Array<Float>;
        var var231: Int;
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        var areaShape: Array<tool.FPoint> = startCoords;
        var fPoint: tool.FPoint = new tool.FPoint((owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 3, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5);
        areaShape[0] = fPoint;
        if (this.onWorldAmmo != null) {
            var onWorldAmmoDestroyed: Bool = this.onWorldAmmo.destroyed;
            if (!onWorldAmmoDestroyed) {
                onWorldAmmo3 = this.onWorldAmmo;
                onWorldAmmo2 = this.onWorldAmmo;
                var69 = startCoords;
                fPoint2 = new tool.FPoint((onWorldAmmo3.cx + onWorldAmmo3.xr) * 24.0, (onWorldAmmo2.cy + onWorldAmmo2.yr) * 24.0 - onWorldAmmo2.hei * 0.5);
                var69[0] = fPoint2;
                this.onWorldAmmo.destroy();
            } else {
                if (this.chainedEntity != null) {
                    var93 = this.chainedEntity;
                    if (!var93.destroyed) {
                        var95 = this.chainedEntity;
                        var21 = this.chainedEntity;
                        var97 = startCoords;
                        var99 = new tool.FPoint((var95.cx + var95.xr) * 24.0, (var21.cy + var21.yr) * 24.0 - var21.hei * 0.5);
                        var97[0] = var99;
                        var23 = startDx;
                        var23[0] = this.chainedEntity.dx;
                        var124 = startDy;
                        var124[0] = this.chainedEntity.dy;
                        this.chainedEntity.destroy();
                        this.chainedEntity = null;
                    }
                }
            }
        } else {
            if (this.chainedEntity != null) {
                var93 = this.chainedEntity;
                if (!var93.destroyed) {
                    var95 = this.chainedEntity;
                    var21 = this.chainedEntity;
                    var97 = startCoords;
                    var99 = new tool.FPoint((var95.cx + var95.xr) * 24.0, (var21.cy + var21.yr) * 24.0 - var21.hei * 0.5);
                    var97[0] = var99;
                    var23 = startDx;
                    var23[0] = this.chainedEntity.dx;
                    var124 = startDy;
                    var124[0] = this.chainedEntity.dy;
                    this.chainedEntity.destroy();
                    this.chainedEntity = null;
                }
            }
        }
        var var137: Array<tool.FPoint> = lastCoords;
        var fPoint3: tool.FPoint = new tool.FPoint(startCoords[0].x, startCoords[0].y);
        var137[0] = fPoint3;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        atk.setTag(2, chainInf.canCrit);
        var wreckingBallHero: en.bu.WreckingBallHero = new en.bu.WreckingBallHero(this.owner, atk, this, cast(chainInf.props.scale, Float), true, cast(this.itemInf.props.color, Int), cast(this.itemInf.props.color2, Int));
        wreckingBallHero.init();
        var var168: Array<en.bu.WreckingBallHero> = bullet;
        var168[0] = wreckingBallHero;
        bullet[0].shootFromWeapon(this, false);
        bullet[0].setPosPixel(startCoords[0].x, startCoords[0].y);
        bullet[0].tail = en.BulletTail.Line(16755200, 1.0, 2.0);
        bullet[0].onBulletHit = this.countSwingKills;
        this.chainedEntity = bullet[0];
        var owner5: en.Hero = this.owner;
        var owner4: en.Hero = this.owner;
        var var228: en.bu.WreckingBallHero = bullet[0];
        if (var228 == null) {
            var231 = owner4.dir;
        } else {
            var var235: Float = owner4.cx + owner4.xr;
            var231 = ((bullet[0].cx + bullet[0].xr) * 24.0 < var235 * 24.0 ? -1 : 1);
        }
        var var257: Int = (var231 >= 0 ? 1 : -1);
        if (owner5.onDirChange != null && owner5.dir != var257) {
            owner5.onDirChange(var257);
        }
        owner5.dir = var257;
        return var257;
    };
                var94 = var93;
                s.dynOnChargeStart = var94;
                s.dynOnCharging = function(__lam0: Float): Void { __anon_36303(__ClosureCtx_23287.Ctx(this, startCoords, lastCoords, bullet), __lam0); };
                s.dynOnChargeComplete = () -> {
        var fPoint: tool.FPoint = new tool.FPoint((bullet[0].cx + bullet[0].xr) * 24.0 - startCoords[0].x, (bullet[0].cy + bullet[0].yr) * 24.0 - bullet[0].hei * 0.5 - startCoords[0].y);
        fPoint.normalize();
        var ang: Float = Math.atan2(fPoint.y, fPoint.x);
        bullet[0].shootAtAngle((bullet[0].cx + bullet[0].xr) * 24.0, (bullet[0].cy + bullet[0].yr) * 24.0 - bullet[0].hei * 0.5, ang, cast(chainInf.props.speed, Float));
        return;
    };
                s.dynOnInterrupt = (this_) -> {
        var fPoint: tool.FPoint = new tool.FPoint((bullet[0].cx + bullet[0].xr) * 24.0 - startCoords[0].x, (bullet[0].cy + bullet[0].yr) * 24.0 - bullet[0].hei * 0.5 - startCoords[0].y);
        fPoint.normalize();
        if (this_ < 0.1) {
            this.chainedEntity.kill();
        }
        this.chainedEntity = null;
        this.set_cycle(0);
        if (fPoint.magnitude() > 0.0) {
            var ang: Float = Math.atan2(fPoint.y, fPoint.x);
            bullet[0].shootAtAngle((bullet[0].cx + bullet[0].xr) * 24.0, (bullet[0].cy + bullet[0].yr) * 24.0 - bullet[0].hei * 0.5, ang, cast(chainInf.props.speed, Float) * 0.5);
        } else {
            bullet[0].setGoingBackToHero(false);
            bullet[0].initOrigin((bullet[0].cx + bullet[0].xr) * 24.0, (bullet[0].cy + bullet[0].yr) * 24.0 - bullet[0].hei * 0.5);
            bullet[0].enableDefaultGravity(null);
            bullet[0].dx = -bullet[0].dir * cast(chainInf.props.speed, Float) * this_;
            bullet[0].dy = -cast(chainInf.props.speed, Float) * this_ * 0.5;
        }
        return;
    };
        }
        if (this.item.hasAffix("SpeedBall")) {
            var affixInf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("SpeedBall");
            if (idx == 3) {
                var103 = cast(affixInf.props.duration2, Float);
            } else {
                var103 = cast(affixInf.props.duration, Float);
            }
            s.lockControlsAfterUseS = var103;
        }
    }

    public function registerAmmo(ammo: en.bu.WreckingBallHeroAmmo): Void {
        if (this.onWorldAmmo != null) {
            this.onWorldAmmo.destroy();
        }
        this.onWorldAmmo = ammo;
        this.chainedEntity = ammo;
    }

    public override function cancelChain(): Void {
        super.cancelChain();
        if (this.onWorldAmmo != null && !this.onWorldAmmo.destroyed) {
            this.onWorldAmmo.destroy();
            this.onWorldAmmo = null;
        }
        this.chainedEntity = null;
    }

    public function getChainStartX(): Float {
        if (this.chainedEntity != null && !this.chainedEntity.destroyed) {
            var chainedEntity2: Entity = this.chainedEntity;
            if (chainedEntity2.spr != null) {
                return chainedEntity2.spr.x;
            }
            return (chainedEntity2.cx + chainedEntity2.xr) * 24.0;
        }
        return cast(this.get_ballX(), Float);
    }

    public function getChainStartY(): Float {
        if (this.chainedEntity != null && !this.chainedEntity.destroyed) {
            var chainedEntity2: Entity = this.chainedEntity;
            if (chainedEntity2.spr != null) {
                return chainedEntity2.spr.y;
            }
            return (chainedEntity2.cy + chainedEntity2.yr) * 24.0;
        }
        return cast(this.get_ballY(), Float);
    }

    public function getChainEndX(): Null<Float> {
        return this.get_handX();
    }

    public function getChainEndY(): Null<Float> {
        return this.get_handY();
    }

    public override function onExecute(): Bool {
        var ratio: Float;
        var play2: AnimManager;
        var animSpd2: Float;
        var atk: tool.atk.AttackData;
        var bu: en.bu.WreckingBallHero;
        var var96: Float;
        var var101: Float;
        var angle: Float;
        var owner4: en.Hero;
        var var106: Float;
        var propsOffsetX2: Float;
        var x: Float;
        var owner5: en.Hero;
        var y: Float;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        var var3: Int = super.get_cycle();
        if (var3 == 0) {
            var owner3: en.Hero = this.owner;
            var3 = this.owner.cx;
            var ownerDir: Int = this.owner.dir;
            var propsOffsetX: Float = cast(super.get_curSkillInf().props.offsetX, Float);
            owner3.breakBreakableGround(var3 + Std.int(ownerDir * propsOffsetX), this.owner.cy);
        } else {
            var3 = super.get_cycle();
            if (var3 == 2) {
                ratio = this.owner.spr.get_anim().getPlayRatio();
                play2 = this.owner.spr.get_anim().play(super.get_curSkillInf().props.altAnim, null, null);
                animSpd2 = cast(super.get_curSkillInf().animSpd, Float);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = animSpd2;
                }
                play2.stopOnLastFrame();
                this.owner.spr.get_anim().setPlayRatio(ratio);
                atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(7);
                bu = new en.bu.WreckingBallHero(this.owner, atk, this, cast(super.get_curSkillInf().props.scale, Float), false, cast(this.itemInf.props.color, Int), cast(this.itemInf.props.color2, Int));
                bu.init();
                bu.onBulletHit = this.countSwingKills;
                var96 = (this.owner.dir == 1 ? 0.0 : 3.14);
                var3 = this.owner.dir;
                var101 = cast(super.get_curSkillInf().props.angle, Float) * 0.017453292519943295;
                angle = var96 - var3 * var101;
                owner4 = this.owner;
                var106 = owner4.cx + owner4.xr;
                var3 = this.owner.dir;
                propsOffsetX2 = cast(super.get_curSkillInf().props.offsetX, Float);
                x = var106 * 24.0 + var3 * propsOffsetX2 * 24.0;
                owner5 = this.owner;
                y = (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 + cast(super.get_curSkillInf().props.offsetY, Float) * 24.0;
                bu.tail = en.BulletTail.Line(16755200, 1.0, 2.0);
                bu.shootFromWeapon(this, true);
                bu.shootAtAngle(x, y, angle, cast(super.get_curSkillInf().props.speed, Float));
                bu.canHit = (this_) -> {
        var var13: Bool;
        if (!bu.destroyed && this_.canBeHitBy(bu)) {
            var owner2: en.Hero = this.owner;
            var13 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var13 = false;
        }
        if (var13) {
            return !this_.cd.fastCheck.exists(1392508928);
        }
        return false;
    };
                this.chainedEntity = bu;
            }
        }
        var propsLimit: Float = cast(super.get_curSkillInf().props.limit, Float);
        if (propsLimit > 0.0 && !this.item.hasAffix("SpeedBall")) {
            this.owner.weaponsManager.addWeaponLock("wreckingBall", this.item.posID);
            var cd2: tool.Cooldown = this.cd;
            var var159: Float = Math.ffloor(cast(super.get_curSkillInf().props.limit, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1394606080);
            if (get2 == null || !(var159 < get2.frames) || !false) {
                if (var159 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var159;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1394606080, var159);
                        cd2.fastCheck.set(1394606080, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var var177: tool.Team = owner6._team;
            e = var177.opponentsIterator.reset(var177);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit) {
            Boot.ME.slowMo(cast(super.get_curSkillInf().props.duration, Float), cast(super.get_curSkillInf().props.duration2, Float), null, null);
        }
        return anyHit;
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function incrementCycle(): Void {
        super.incrementCycle();
        if (super.isLastCycle()) {
            super.setCritFeedback(cast 99999);
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var eCd: tool.Cooldown;
        var var44: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsBump: Null<Float>;
        var owner2: en.Hero;
        var var77: Float;
        var var78: Int;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(22);
        atk.addTag(7);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 2 && e.life > 0 && !e.destroyed) {
                eCd = e.cd;
                var44 = Math.ffloor(0.5 * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(1392508928);
                if (get2 == null || !(var44 < get2.frames) || !false) {
                    if (var44 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var44;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1392508928, var44);
                            eCd.fastCheck.set(1392508928, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
            if (props2.bump != null) {
                e.bumpAwayFrom(this.owner, super.get_curSkillInf().props.bump, null);
            }
        } else {
            if (atk.hitResult == HitResult.Block) {
                if (e.affects[28].length <= 0) {
                    props3 = super.get_curSkillInf().props;
                    if (props3.bump != null) {
                        propsBump = super.get_curSkillInf().props.bump;
                        owner2 = this.owner;
                        var77 = cast(propsBump, Float);
                        if (e == null) {
                            var78 = owner2.dir;
                        } else {
                            var78 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
                        }
                        e.bump(var77 * var78 * 0.5, 0.0, null);
                    }
                    e.setAffectS(8, cast(this.itemInf.props.duration, Float));
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        this.owner.spr.get_anim().onEnterFrame = (this_) -> {
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = cinf.props;
        if (props2.threshold != null) {
            var frameShake: Int = Std.int(cast(cinf.props.threshold, Float));
            var sprGroupName: String = this.owner.spr.groupName;
            if (sprGroupName == cinf.animId && this_ == frameShake) {
                this.doGroundShake(cinf);
            }
        }
        return;
    };
    }

    public override function canComboNextSkillEarly(): Bool {
        return super.get_curSkillInf() != null && super.get_curSkillInf().earlyCombo != null && cast(super.get_curSkillInf().earlyCombo, Float) < super.get_curSkill().lockControlsAfterUseS;
    }

    public function doGroundShake(cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var var17: LevelMap;
        var var86: LevelMap;
        var cx2: Int;
        var var89: Int;
        var yr2: Float;
        var var22: LevelMap;
        var groundYr: Float;
        var var30: Bool;
        var var113: LevelMap;
        var var115: Int;
        var var116: Int;
        var owner4: en.Hero;
        this.owner._level.viewport.bumpAng(-Math.PI * 0.5, cinf.props.offsetY);
        this.owner._level.viewport.shakeS(0.3, cast(cinf.props.offsetY, Float) * 0.7, 0.3);
        var var63: Float = this.owner.cx + this.owner.dir * cast(cinf.props.offsetX, Float);
        var targetCX: Int = Std.int((var63 > 0.0 ? var63 + 0.5 : (var63 < 0.0 ? var63 - 0.5 : 0.0)));
        var owner2: en.Hero = this.owner;
        var targetPX: Float = (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * cast(cinf.props.offsetX, Float) * 24.0;
        var owner3: en.Hero = this.owner;
        if (owner3._level != null) {
            if (owner3._level == null) {
                var17 = null;
            } else {
                var17 = owner3._level.map;
            }
            if (var17 != null) {
                if (owner3._level == null) {
                    var86 = null;
                } else {
                    var86 = owner3._level.map;
                }
                cx2 = owner3.cx;
                var89 = owner3.cy + 1;
                if (cx2 < 0 || cx2 >= var86.wid || var89 < 0 || var89 >= var86.hei || var86.collisions[cx2 + var89 * var86.wid] & 1 != 0) {
                    yr2 = owner3.yr;
                    if (owner3._level == null) {
                        var22 = null;
                    } else {
                        var22 = owner3._level.map;
                    }
                    groundYr = var22.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                    if (yr2 >= groundYr && owner3.dy == 0.0) {
                        var30 = true;
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var113 = null;
                            } else {
                                var113 = owner3._level.map;
                            }
                            var115 = owner3.cx;
                            var116 = owner3.cy;
                            var30 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                        if (owner3._level == null) {
                            var113 = null;
                        } else {
                            var113 = owner3._level.map;
                        }
                        var115 = owner3.cx;
                        var116 = owner3.cy;
                        var30 = var115 >= 0 && var115 < var113.wid && var116 >= 0 && var116 < var113.hei && var113.collisions[var115 + var116 * var113.wid] & 512 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        if (var30) {
            this.owner._level.lAudio.playEventOn(this.touchGroundSfx, this.owner, 1.0, 1.0, null);
            if (this.owner.sightCheckCase(targetCX, this.owner.cy, false, null)) {
                owner4 = this.owner;
                this.owner._level.fx.groundStones(targetPX, (owner4.cy + owner4.yr) * 24.0, null, 0.9);
            }
            this.owner.cancelVelocities();
        }
    }

    public function ownerIsInWreckingBallAnim(): Bool {
        var curAnim: String = this.owner.spr.groupName;
        var chain = this.wInfos.strikeChain;
        var i = 0;
        while (i < chain.length) {
            var skillInf = chain[i++];
            if (curAnim == skillInf.animId || curAnim == skillInf.props.altAnim) {
                return true;
            }
        }
        return false;
    }

    public override function onLevelChanged(lvl: pr.Level): Void {
        if (this.chain != null) {
            this.chain.init(lvl, this.chain.getNbSegments(), null, null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "weaponLock") {
            this.owner.weaponsManager.removeWeaponLock("wreckingBall", this.item.posID);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.ownerIsInWreckingBallAnim() && (super.isCharging() || super.get_cycle() != 0) || this.chainedEntity != null && !this.chainedEntity.destroyed) {
            this.chain.setVisible(true);
            this.chain.tense();
            if (super.get_cycle() == 3 && super.isCharging()) {
                this.chain.gravity = 0.0;
            } else {
                this.chain.gravity = 0.065;
            }
            this.chain.update();
        } else {
            this.chain.setVisible(false);
        }
    }

    public override function dispose(): Void {
        this.owner.weaponsManager.removeWeaponLock("wreckingBall");
        if (this.chainedEntity != null && !this.chainedEntity.destroyed) {
            this.chainedEntity.destroy();
            this.chainedEntity = null;
        }
        this.chain.dispose();
        super.dispose();
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.owner.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 L Hand");
        }
        return null;
    }

    public function get_handX(): Null<Float> {
        var pivotXToGlobal: Float = this.owner.spr.x - this.owner.spr.frameData.realWid * this.owner.spr.pivot.centerFactorX * this.owner.dir;
        if (this.get_handTracks() != null) {
            return pivotXToGlobal + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.owner.spr.frame) * this.owner.dir;
        }
        return null;
    }

    public function get_handY(): Null<Float> {
        var pivotYToGlobal: Float = this.owner.spr.y - this.owner.spr.frameData.realHei * this.owner.spr.pivot.centerFactorY;
        if (this.get_handTracks() != null) {
            return pivotYToGlobal + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.owner.spr.frame);
        }
        return null;
    }

    public function get_ballTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.owner.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop2");
        }
        return null;
    }

    public function get_ballX(): Null<Float> {
        var pivotXToGlobal: Float = this.owner.spr.x - this.owner.spr.frameData.realWid * this.owner.spr.pivot.centerFactorX * this.owner.dir;
        if (this.get_ballTracks() != null) {
            return pivotXToGlobal + (this.get_ballTracks() : tool.AnimationTrack.AnimationTrack).x(this.owner.spr.frame) * this.owner.dir;
        }
        return null;
    }

    public function get_ballY(): Null<Float> {
        var pivotYToGlobal: Float = this.owner.spr.y - this.owner.spr.frameData.realHei * this.owner.spr.pivot.centerFactorY;
        if (this.get_ballTracks() != null) {
            return pivotYToGlobal + (this.get_ballTracks() : tool.AnimationTrack.AnimationTrack).y(this.owner.spr.frame);
        }
        return null;
    }

    public function countSwingKills(e: Entity, atk: tool.atk.AttackData): Void {
        if (e.life <= 0) {
            this.enemiesKilledInOneSwing++;
            if (this.enemiesKilledInOneSwing >= 5) {
                Achievements.setAchievement(EAchievement.FEAT_WRECKINGBALL_STRIKE);
            }
        }
    }

    public static function __anon_36301(chainInf: __ClosureCtx_23283, s: Float): Void {
        var var13: Float;
        var var12: Bool;
        var e: tool.Team.TeamIterator;
        var var33: tool.Team;
        var e1: Entity;
        var var6: Bool = (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, _, _, __param, _): __param; })[0];
        if (!var6) {
            var var28: Float = (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, __param, _, _, _): __param; }).chargeMaxF - (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, __param, _, _, _): __param; }).chargeF;
            var chargeMaxF2: Float = (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, __param, _, _, _): __param; }).chargeMaxF;
            if (var28 < 0.0) {
                var13 = 0.0;
            } else {
                if (chargeMaxF2 < var28) {
                    var13 = chargeMaxF2;
                } else {
                    var13 = var28;
                }
            }
            var12 = var13 >= cast((switch (chainInf) { case __ClosureCtx_23283.Ctx(__param, _, _, _, _): __param; }).props.fullCharge, Float) * 2.0;
        } else {
            var12 = false;
        }
        if (var12) {
            var owner2: en.Hero = (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, _, _, _, __param): __param; }).owner;
            if (owner2._team == null) {
                e = null;
            } else {
                var33 = owner2._team;
                e = var33.opponentsIterator.reset(var33);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if ((switch (chainInf) { case __ClosureCtx_23283.Ctx(_, _, _, _, __param): __param; }).canHit(e1, (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, _, __param, _, _): __param; }))) {
                    (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, _, _, _, __param): __param; }).hitFromWeapon(e1);
                }
            }
            var var40: Array<Dynamic> = (switch (chainInf) { case __ClosureCtx_23283.Ctx(_, _, _, __param, _): __param; });
            var40[0] = true;
        }
    }

    public static function __anon_36303(arg0: __ClosureCtx_23287, startCoords: Float): Void {
        var var23: Int;
        var owner2: en.Hero = (switch (arg0) { case __ClosureCtx_23287.Ctx(__param, _, _, _): __param; }).owner;
        var owner3: en.Hero = (switch (arg0) { case __ClosureCtx_23287.Ctx(__param, _, _, _): __param; }).owner;
        var var9: en.bu.WreckingBallHero = (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0];
        if (var9 == null) {
            var23 = owner3.dir;
        } else {
            var var25: Float = owner3.cx + owner3.xr;
            var23 = (((switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].cx + (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].xr) * 24.0 < var25 * 24.0 ? -1 : 1);
        }
        var var46: Int = (var23 >= 0 ? 1 : -1);
        if (owner2.onDirChange != null && owner2.dir != var46) {
            owner2.onDirChange(var46);
        }
        owner2.dir = var46;
        var var76: Float = ((switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].cy + (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].yr) * 24.0 - (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].hei * 0.5;
        (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, __param, _): __param; })[0].x = ((switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].cx + (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].xr) * 24.0;
        (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, __param, _): __param; })[0].y = var76;
        if (startCoords > 0.5) {
            var ratio: Float = (startCoords - 0.5) * 2.0 * ((startCoords - 0.5) * 2.0);
            var x2: Float = (switch (arg0) { case __ClosureCtx_23287.Ctx(_, __param, _, _): __param; })[0].x;
            var owner4: en.Hero = (switch (arg0) { case __ClosureCtx_23287.Ctx(__param, _, _, _): __param; }).owner;
            var newX: Float = x2 + ((owner4.cx + owner4.xr) * 24.0 - x2) * ratio;
            var y2: Float = (switch (arg0) { case __ClosureCtx_23287.Ctx(_, __param, _, _): __param; })[0].y;
            var owner5: en.Hero = (switch (arg0) { case __ClosureCtx_23287.Ctx(__param, _, _, _): __param; }).owner;
            var newY: Float = y2 + ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 - y2) * ratio;
            (switch (arg0) { case __ClosureCtx_23287.Ctx(_, _, _, __param): __param; })[0].setPosFluid(newX, newY);
        }
    }
}
