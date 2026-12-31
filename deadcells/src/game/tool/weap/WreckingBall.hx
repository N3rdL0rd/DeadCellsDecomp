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
        this.onWorldAmmo = null;
        this.chainedEntity = null;
        super(o, i);
        this.touchGroundSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/beheaded_tracks.json", hxd.res.Resource); }));
        this.chain = new tool.Chain(null, "servanteChain", (null : Null<h3d.mat.Texture>));
        this.chain.canCollide = true;
        this.chain.init(this.owner._level, 20, null, null);
        this.chain.setMode(tool.ChainMode.InverseKinematic);
        var chain2: tool.Chain = this.chain;
        var chainEndX: (Void -> Null<Float>) = this.getChainEndX;
        var chainEndX2: (Void -> Float) = (chainEndX == null ? null : () -> cast(chainEndX(), Float));
        chain2.getEndX = chainEndX2;
        var chain3: tool.Chain = this.chain;
        var chainEndY: (Void -> Null<Float>) = this.getChainEndY;
        var chainEndY2: (Void -> Float) = (chainEndY == null ? null : () -> cast(chainEndY(), Float));
        chain3.getEndY = chainEndY2;
        this.chain.getStartX = this.getChainStartX;
        this.chain.getStartY = this.getChainStartY;
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
        super.initSkill(idx, chainInf, s);
        if (idx == 1) {
            var impactBehindArea: tool.Area;
                var areaShape: SwitchCases.ScarfBlendModeCase = chainInf.area.shape;
                switch (areaShape) {
                case Case0:
                        impactBehindArea = new tool.Area(0.5 * chainInf.area.width * 24.0, null);
                case Case1:
                        impactBehindArea = new tool.Area(chainInf.area.width * 24.0, chainInf.area.height * 24.0);
                }
                impactBehindArea.setRelativePos(this.owner, impactBehindArea.widPx * -0.5 - chainInf.area.offsetCaseX * 24.0, chainInf.area.offsetCaseY * 24.0);
                var firstImpactDone: Bool = false;
            s.dynOnChargeStart = (function():Int {
        firstImpactDone = false;
                return this.enemiesKilledInOneSwing = 0;
            } : Void -> Int);
                s.dynOnCharging = function(value: Float): Void {
                    var firstImpactDone2: Bool = firstImpactDone;
                    var flag: Bool;
                    if (!firstImpactDone2) {
                        var value2: Float = s.chargeMaxF - s.chargeF;
                        var chargeMaxF2: Float = s.chargeMaxF;
                var chargeMaxF2_2 = (value2 < 0.0 ? 0.0 : chargeMaxF2 < value2 ? chargeMaxF2 : value2);
                        flag = chargeMaxF2_2 >= cast(chainInf.props.fullCharge, Float) * 2.0;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var owner2: en.Hero = this.owner;
                        var e: tool.Team.TeamIterator;
                        if (owner2._team == null) {
                            e = null;
                        } else {
                            var team: tool.Team = owner2._team;
                            e = team.opponentsIterator.reset(team);
                        }
                        while (e.hasNext()) {
                            var e1: Entity = e.next();
                            if (this.canHit(e1, impactBehindArea)) {
                                this.hitFromWeapon(e1);
                            }
                        }
                        firstImpactDone = true;
                    }
                };
        } else if (idx == 3) {
                var startCoords: Array<tool.FPoint> = ([] : Array<tool.FPoint>);
                var startDx: Float = 0.0;
                var startDy: Float = 0.0;
                var lastCoords: Array<tool.FPoint> = ([] : Array<tool.FPoint>);
                var bullet: Array<en.bu.WreckingBallHero> = ([] : Array<en.bu.WreckingBallHero>);
            s.dynOnChargeStart = (function():Int {
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
                startCoords[0] = new tool.FPoint((owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 3, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5);
                if (this.onWorldAmmo != null && !this.onWorldAmmo.destroyed) {
                var onWorldAmmo3: en.bu.WreckingBallHeroAmmo = this.onWorldAmmo;
                var onWorldAmmo2: en.bu.WreckingBallHeroAmmo = this.onWorldAmmo;
                startCoords[0] = new tool.FPoint((onWorldAmmo3.cx + onWorldAmmo3.xr) * 24.0, (onWorldAmmo2.cy + onWorldAmmo2.yr) * 24.0 - onWorldAmmo2.hei * 0.5);
                this.onWorldAmmo.destroy();
                } else if (this.chainedEntity != null && !this.chainedEntity.destroyed) {
                    var chainedEntity = this.chainedEntity;
                    var chainedEntity2 = this.chainedEntity;
                startCoords[0] = new tool.FPoint((chainedEntity.cx + chainedEntity.xr) * 24.0, (chainedEntity2.cy + chainedEntity2.yr) * 24.0 - chainedEntity2.hei * 0.5);
                    startDx = this.chainedEntity.dx;
                    startDy = this.chainedEntity.dy;
                    this.chainedEntity.destroy();
                    this.chainedEntity = null;
                }
                lastCoords[0] = new tool.FPoint(startCoords[0].x, startCoords[0].y);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        atk.setTag(2, chainInf.canCrit);
        var wreckingBallHero: en.bu.WreckingBallHero = new en.bu.WreckingBallHero(this.owner, atk, this, cast(chainInf.props.scale, Float), true, cast(this.itemInf.props.color, Int), cast(this.itemInf.props.color2, Int));
        wreckingBallHero.init();
        var bullet3: Array<en.bu.WreckingBallHero> = bullet;
        bullet3[0] = wreckingBallHero;
        bullet[0].shootFromWeapon(this, false);
        bullet[0].setPosPixel(startCoords[0].x, startCoords[0].y);
        bullet[0].tail = en.BulletTail.Line(16755200, 1.0, 2.0);
        bullet[0].onBulletHit = this.countSwingKills;
        this.chainedEntity = bullet[0];
        var owner5: en.Hero = this.owner;
        var owner4: en.Hero = this.owner;
        var bullet4: en.bu.WreckingBallHero = bullet[0];
        var dir: Int;
        if (bullet4 == null) {
            dir = owner4.dir;
        } else {
            var value3: Float = (owner4.cx + owner4.xr) * 24.0;
            dir = ((bullet[0].cx + bullet[0].xr) * 24.0 < value3 ? -1 : 1);
        }
        var dir3: Int = (dir >= 0 ? 1 : -1);
        if (owner5.onDirChange != null && owner5.dir != dir3) {
            owner5.onDirChange(dir3);
        }
        @:bypassAccessor owner5.dir = dir3;
        return dir3;
            } : Void -> Int);
                s.dynOnCharging = function(value: Float): Void {
                    var owner2: en.Hero = this.owner;
                    var owner3: en.Hero = this.owner;
                    var bullet2: en.bu.WreckingBallHero = bullet[0];
                    var dir2: Int;
                    if (bullet2 == null) {
                        dir2 = owner3.dir;
                    } else {
                        var value4: Float = (owner3.cx + owner3.xr) * 24.0;
                        dir2 = ((bullet[0].cx + bullet[0].xr) * 24.0 < value4 ? -1 : 1);
                    }
                    var dir4: Int = (dir2 >= 0 ? 1 : -1);
                    if (owner2.onDirChange != null && owner2.dir != dir4) {
                        owner2.onDirChange(dir4);
                    }
                    @:bypassAccessor owner2.dir = dir4;
                    var y: Float = (bullet[0].cy + bullet[0].yr) * 24.0 - bullet[0].hei * 0.5;
                    lastCoords[0].x = (bullet[0].cx + bullet[0].xr) * 24.0;
                    lastCoords[0].y = y;
                    if (value > 0.5) {
                var ratio = (value - 0.5) * 2.0; ratio *= ratio;
                        var x2: Float = startCoords[0].x;
                        var owner4: en.Hero = this.owner;
                        var newX: Float = x2 + ((owner4.cx + owner4.xr) * 24.0 - x2) * ratio;
                        var y2: Float = startCoords[0].y;
                        var owner5: en.Hero = this.owner;
                        var newY: Float = y2 + ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 - y2) * ratio;
                        bullet[0].setPosFluid(newX, newY);
                    }
                };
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
            var affixInf: Rows.AffixRow = Data.affix.byId.get("SpeedBall");
            s.lockControlsAfterUseS = (idx == 3 ? cast(affixInf.props.duration2, Float) : cast(affixInf.props.duration, Float));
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
            var chainedEntity: Entity = this.chainedEntity;
            if (chainedEntity.spr != null) {
                return chainedEntity.spr.x;
            }
            return (chainedEntity.cx + chainedEntity.xr) * 24.0;
        }
        return cast(this.get_ballX(), Float);
    }

    public function getChainStartY(): Float {
        if (this.chainedEntity != null && !this.chainedEntity.destroyed) {
            var chainedEntity: Entity = this.chainedEntity;
            if (chainedEntity.spr != null) {
                return chainedEntity.spr.y;
            }
            return (chainedEntity.cy + chainedEntity.yr) * 24.0;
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
        super.onExecute();
        if (super.get_cycle() == 0) {
            this.owner.breakBreakableGround(this.owner.cx + Std.int(this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float)), this.owner.cy);
        } else if (super.get_cycle() == 2) {
            var ratio: Float = this.owner.spr.get_anim().getPlayRatio();
            var play: AnimManager = this.owner.spr.get_anim().play(super.get_curSkillInf().props.altAnim, null, null);
            var animSpd: Float = cast(super.get_curSkillInf().animSpd, Float);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = animSpd;
            }
            play.stopOnLastFrame();
            this.owner.spr.get_anim().setPlayRatio(ratio);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(7);
            var bu: en.bu.WreckingBallHero = new en.bu.WreckingBallHero(this.owner, atk, this, cast(super.get_curSkillInf().props.scale, Float), false, cast(this.itemInf.props.color, Int), cast(this.itemInf.props.color2, Int));
            bu.init();
            bu.onBulletHit = this.countSwingKills;
            var angle: Float = (this.owner.dir == 1 ? 0.0 : 3.14) - this.owner.dir * (cast(super.get_curSkillInf().props.angle, Float) * 0.017453292519943295);
            var owner4: en.Hero = this.owner;
            var x: Float = (owner4.cx + owner4.xr) * 24.0 + this.owner.dir * cast(super.get_curSkillInf().props.offsetX, Float) * 24.0;
            var owner5: en.Hero = this.owner;
            var y: Float = (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 + cast(super.get_curSkillInf().props.offsetY, Float) * 24.0;
            bu.tail = en.BulletTail.Line(16755200, 1.0, 2.0);
            bu.shootFromWeapon(this, true);
            bu.shootAtAngle(x, y, angle, cast(super.get_curSkillInf().props.speed, Float));
            bu.canHit = (this_) -> {
                var flag: Bool;
                if (!bu.destroyed && this_.canBeHitBy(bu)) {
                    var owner2: en.Hero = this.owner;
                    flag = owner2.life > 0 && !owner2.destroyed;
                } else {
                    flag = false;
                }
                if (flag) {
                    return !this_.cd.fastCheck.exists(1392508928);
                }
                return false;
            };
            this.chainedEntity = bu;
        }
        if (cast(super.get_curSkillInf().props.limit, Float) > 0.0 && !this.item.hasAffix("SpeedBall")) {
            this.owner.weaponsManager.addWeaponLock("wreckingBall", this.item.posID);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(1394606080, cast(super.get_curSkillInf().props.limit, Float) * cd3.baseFps, false);
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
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
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(22);
        atk.addTag(7);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 2 && e.life > 0 && !e.destroyed) {
                var eCd: tool.Cooldown;
                eCd = e.cd;
                eCd._setF(1392508928, 0.5 * e.cd.baseFps, false);
            }
            var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
            if (props2.bump != null) {
                e.bumpAwayFrom(this.owner, super.get_curSkillInf().props.bump, null);
            }
        } else {
            if (atk.hitResult == HitResult.Block) {
                if (e.affects[28].length <= 0) {
                    var props3: Rows.StrikeRowProps;
                    props3 = super.get_curSkillInf().props;
                    if (props3.bump != null) {
                        var propsBump: Null<Float>;
                        propsBump = super.get_curSkillInf().props.bump;
                        var owner: en.Hero;
                        owner = this.owner;
                        var propsBump2: Float;
                        propsBump2 = cast(propsBump, Float);
                        var dir: Int = (e == null ? owner.dir : ((e.cx + e.xr) * 24.0 < (owner.cx + owner.xr) * 24.0 ? -1 : 1));
                        e.bump(propsBump2 * dir * 0.5, 0.0, null);
                    }
                    e.setAffectS(8, cast(this.itemInf.props.duration, Float));
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        this.owner.spr.get_anim().onEnterFrame = (this_) -> {
        var props: Rows.StrikeRowProps = cinf.props;
        if (props.threshold != null) {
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

    public function doGroundShake(cinf: Rows.StrikeRow): Void {
        this.owner._level.viewport.bumpAng(-Math.PI * 0.5, cinf.props.offsetY);
        this.owner._level.viewport.shakeS(0.3, cast(cinf.props.offsetY, Float) * 0.7, 0.3);
        var value: Float = this.owner.cx + this.owner.dir * cast(cinf.props.offsetX, Float);
        var targetCX: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var owner2: en.Hero = this.owner;
        var targetPX: Float = (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * cast(cinf.props.offsetX, Float) * 24.0;
        var owner3: en.Hero = this.owner;
        var flag: Bool;
        if (owner3._level != null) {
            var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var cx2: Int;
                cx2 = owner3.cx;
                var n: Int;
                n = owner3.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if (levelMap2.hasColl(cx2, n) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                    flag = true;
                } else if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                    if (owner3._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = owner3._level.map;
                    }
                    cx = owner3.cx;
                    cy = owner3.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
            this.owner._level.lAudio.playEventOn(this.touchGroundSfx, this.owner, 1.0, 1.0, null);
            if (this.owner.sightCheckCase(targetCX, this.owner.cy, false, null)) {
                var owner4: en.Hero;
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
}
