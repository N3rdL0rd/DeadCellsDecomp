// This file has been completely decompiled.
package tool.weap;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class WiggleWhip extends tool.Weapon {
    public var initWhipDone: Bool;
    public var wigglingChain: tool.Chain;
    public var range: Float;
    public var chainHitPosX: Float;
    public var chainHitPosY: Float;
    public var lastBoulderPosX: Float;
    public var lastBoulderPosY: Float;
    public var chainDx: Float;
    public var chainDy: Float;
    public var gravity: Float;
    public var scale: Float;
    public var bouncePct: Float;
    public var frict: Float;
    public var limit: Float;
    public var segmentsCount: Int;
    public var backToNeutral: Bool;
    public var lastAngle: Float;
    public var chainRadius: Float;
    public var chainVisibilityRatio: Float;
    public var chainBoulderSprite: HSprite;
    public var spriteLevel: pr.Level;
    public var shouldUpdateChain: Bool;
    public var isPlayingWiggleSound: Bool;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;

    public function new(owner: en.Hero, i: tool.InventItem) {
        this.chainRadius = 6.0;
        super(owner, i);
        var inf: Data.Weapon_strikeChain = this.wInfos.strikeChain[0];
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.atlas.beheaded_tracks);
        var s: tool.Weapon.WeaponSkill = this.skills[0];
        s.dynOnChargeStart = function(): Void { this.shouldUpdateChain = true; };
        s = this.skills[1];
        s.dynOnChargeStart = function() {
        this.shouldUpdateChain = true;
        this.wigglingChain.setVisible(true);
        this.chainBoulderSprite.set_visible(true);
    };
        var propsRange: Null<Float> = inf.props.range;
        this.range = cast(propsRange, Float);
        this.gravity = cast(inf.props.speed, Float);
        var propsScale: Null<Float> = inf.props.scale;
        this.scale = cast(propsScale, Float);
        this.bouncePct = cast(inf.props.pct, Float);
        this.frict = cast(inf.props.threshold, Float);
        var propsLimit: Null<Float> = inf.props.limit;
        this.limit = cast(propsLimit, Float);
        this.segmentsCount = cast(inf.props.count, Int);
        this.chainVisibilityRatio = cast(inf.props.fullCharge, Float);
        this.wigglingChain = new tool.Chain(null, "wiggleWhipChain", (null : Null<h3d.mat.Texture>));
        this.wigglingChain.init(owner._level, this.segmentsCount, null, Const.DP_ROOM_MAIN_HERO);
        this.wigglingChain.setWidth(0.5);
        this.wigglingChain.getStartX = this.getWhipPosX;
        this.wigglingChain.getStartY = this.getWhipPosY;
        this.wigglingChain.getEndX = () -> this.displayBoulderPosX();
        this.wigglingChain.getEndY = () -> this.displayBoulderPosY();
        this.wigglingChain.setVisible(false);
        this.chainBoulderSprite = new HSprite(Assets.gameElements, "wiggleWhipBall");
        var chainBoulderSpritePivot: SpritePivot = this.chainBoulderSprite.pivot;
        chainBoulderSpritePivot.centerFactorX = 0.5;
        chainBoulderSpritePivot.centerFactorY = 0.5;
        chainBoulderSpritePivot.usingFactor = true;
        chainBoulderSpritePivot.isUndefined = false;
        this.chainBoulderSprite.set_visible(false);
        this.shouldUpdateChain = false;
        this.isPlayingWiggleSound = false;
    }

    public function isNewAngle(angle: Float): Bool {
        var diff: Float;
        var value2: Float;
        if (!this.backToNeutral) {
            diff = angle - this.lastAngle;
            var value3: Float = diff / 6.283185307179586;
            value2 = (value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0));
        } else {
            return true;
        }
        var value4: Int = Std.int(value2);
        var value5: Float;
        if (diff < -3.141592653589793) {
            value5 = diff - value4 * 6.283185307179586;
        } else {
            if (diff > 3.141592653589793) {
                value5 = diff - value4 * 6.283185307179586;
            } else {
                value5 = diff;
            }
        }
        return Math.abs(value5) > Math.PI / 3.0;
    }

    public function shouldBounceDirect(currentAngle: Float, incidenceAngle: Float): Bool {
        var diff: Float = incidenceAngle - currentAngle;
        var value: Float = diff / 6.283185307179586;
        var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        if (diff < -3.141592653589793) {
            diff -= n * 6.283185307179586;
        } else {
            if (diff > 3.141592653589793) {
                diff -= n * 6.283185307179586;
            }
        }
        return diff >= 0.0;
    }

    public function updateChainHitPos(applyInfluences: Bool): Void {
        this.lastBoulderPosX = this.getBoulderPosX();
        this.lastBoulderPosY = this.getBoulderPosY();
        if (applyInfluences) {
            var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
            var scale: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
            var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
            var axisValue: Float = ownerController.axisValue(11, 13, movementSticks, leftDeadZone2, scale);
            var lx: Float = axisValue;
            var ownerController2: tool.Controller.ControllerAccess = this.owner.controller;
            var scale2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = ownerController2.getMovementSticks(true);
            var leftDeadZone3: Null<Float> = ownerController2.leftDeadZone;
            var axisValue2: Float = ownerController2.axisValue(12, 10, movementSticks2, leftDeadZone3, scale2);
            var ly: Float = -axisValue2;
            var intensity: Float = lx * lx + ly * ly;
            var angle: Float = Math.atan2(ly, lx);
            if (intensity > 0.5 && this.isNewAngle(angle)) {
                this.chainDx = lx * this.scale;
                this.chainDy = ly * this.scale;
                this.lastAngle = angle;
                this.backToNeutral = false;
            } else {
                if (intensity < 0.5) {
                    this.backToNeutral = true;
                }
                this.chainDy += this.gravity;
            }
            var value: Float = angle / 6.283185307179586;
            var n3: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var wrapAngle: Float;
            if (angle < -3.141592653589793) {
                wrapAngle = angle - n3 * 6.283185307179586;
            } else {
                if (angle > 3.141592653589793) {
                    wrapAngle = angle - n3 * 6.283185307179586;
                } else {
                    wrapAngle = angle;
                }
            }
            var anim: AnimManager = this.owner.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "AtkWiggleWhipB") {
                    if (!(0.5 >= intensity) && (!(wrapAngle >= -Math.PI / 4.0) || !(Math.PI / 4.0 >= wrapAngle))) {
                        if (Math.PI / 4.0 < wrapAngle && 3.0 * Math.PI / 4.0 >= wrapAngle) {
                            this.owner.spr.get_anim().setFrame(2);
                        } else {
                            if (wrapAngle >= -3.0 * Math.PI / 4.0 && wrapAngle < -Math.PI / 4.0) {
                                this.owner.spr.get_anim().setFrame(1);
                            } else {
                                var n4: Int = (this.owner.dir == 1 ? 3 : 0);
                                this.owner.spr.get_anim().setFrame(n4);
                            }
                        }
                    } else {
                        var flag: Bool = this.owner.dir == 1 || intensity <= 0.5;
                        this.owner.spr.get_anim().setFrame((flag ? 0 : 3));
                    }
                }
            }
        }
        var ancientAngle: Float = Math.atan2(this.chainHitPosY, this.chainHitPosX);
        var oldR: Float = Math.sqrt(this.chainHitPosX * this.chainHitPosX + this.chainHitPosY * this.chainHitPosY);
        this.chainHitPosX += this.chainDx;
        this.chainHitPosY += this.chainDy;
        var r: Float = this.chainHitPosX * this.chainHitPosX + this.chainHitPosY * this.chainHitPosY;
        if (this.range * this.range < r) {
            var currentAngle: Float = Math.atan2(this.chainHitPosY, this.chainHitPosX);
            var bounceAngle: Float = currentAngle;
            var actualX: Float = Math.cos(currentAngle) * this.range;
            var actualY: Float = Math.sin(currentAngle) * this.range;
            if (this.chainDx * this.chainDx + this.chainDy * this.chainDy >= this.limit) {
                var incidenceAngle: Float = Math.atan2(this.chainDy, this.chainDx);
                if (this.shouldBounceDirect(currentAngle, incidenceAngle)) {
                    bounceAngle = currentAngle + 3.0 * Math.PI / 4.0;
                } else {
                    bounceAngle = currentAngle - 3.0 * Math.PI / 4.0;
                }
                var diffX: Float = actualX - this.chainHitPosX;
                var diffY: Float = actualY - this.chainHitPosY;
                var tanAngle: Float = Math.tan(currentAngle);
                if (!((diffX < 0.0 ? -diffX : diffX) > (diffY < 0.0 ? -diffY : diffY)) && tanAngle != 0.0) {
                    var diffX1: Float = diffY / tanAngle;
                } else {
                    var diffY1: Float = diffX * tanAngle;
                }
                var rtBody = this;
                var chainDx2: Float = rtBody.chainDx;
                var cosVal: Float = Math.cos(bounceAngle);
                var chainDy2: Float = this.chainDy;
                rtBody.chainDx = chainDx2 + cosVal * (chainDy2 < 0.0 ? -chainDy2 : chainDy2) * this.bouncePct;
                var chainDy3: Float = rtBody.chainDy;
                var sinVal: Float = Math.sin(bounceAngle);
                var chainDx3: Float = this.chainDx;
                rtBody.chainDy = chainDy3 + sinVal * (chainDx3 < 0.0 ? -chainDx3 : chainDx3) * this.bouncePct;
            } else {
                var p2x: Float = Math.cos(2.0 * currentAngle - ancientAngle) * oldR;
                var p2y: Float = Math.sin(2.0 * currentAngle - ancientAngle) * oldR;
                this.chainDx += (p2x - actualX) * this.bouncePct;
                this.chainDy += (p2y - actualY) * this.bouncePct;
            }
            this.chainHitPosX = actualX;
            this.chainHitPosY = actualY;
        }
        this.chainDx *= this.frict;
        this.chainDy *= this.frict;
    }

    public function getBoulderPosX(): Float {
        return this.wigglingChain.getStartX() + this.chainHitPosX * 24.0;
    }

    public function getBoulderPosY(): Float {
        return this.wigglingChain.getStartY() + this.chainHitPosY * 24.0;
    }

    public function displayBoulderPosX(): Float {
        var r: Float = this.owner._level.accu * 0.5;
        var lastBoulderPosX2: Float = this.lastBoulderPosX;
        return lastBoulderPosX2 + (this.getBoulderPosX() - lastBoulderPosX2) * r;
    }

    public function displayBoulderPosY(): Float {
        var r: Float = this.owner._level.accu * 0.5;
        var lastBoulderPosY2: Float = this.lastBoulderPosY;
        return lastBoulderPosY2 + (this.getBoulderPosY() - lastBoulderPosY2) * r;
    }

    public function get_whipTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.owner.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("weaponBone0.WiggleWhip.wiggleBone");
        }
        return null;
    }

    public function getWhipPosX(): Float {
        var pivotX: Float = this.owner.spr.x - this.owner.spr.frameData.realWid * this.owner.spr.pivot.centerFactorX * this.owner.dir;
        var n: Int = (this.get_whipTracks() != null ? (this.get_whipTracks() : tool.AnimationTrack.AnimationTrack).x(this.owner.spr.frame) : 96);
        var adjustX: Int = n * this.owner.dir;
        return pivotX + adjustX;
    }

    public function getWhipPosY(): Float {
        var pivotY: Float = this.owner.spr.y - this.owner.spr.frameData.realHei * this.owner.spr.pivot.centerFactorY;
        var adjustY: Int = (this.get_whipTracks() != null ? (this.get_whipTracks() : tool.AnimationTrack.AnimationTrack).y(this.owner.spr.frame) : 40);
        return pivotY + adjustY;
    }

    public override function allowTurnDuringCharge(): Bool {
        return false;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("resetChain", 0.3 * this.cd.baseFps, false);
        return anyHit;
    }

    public function tick(r: Float): Void {
        if (super.get_cycle() == 0) {
            if (r < this.chainVisibilityRatio) {
                this.initWhipDone = false;
                this.chainHitPosX = 0.0;
                this.chainHitPosY = 0.0;
                this.lastBoulderPosX = this.getBoulderPosX();
                this.lastBoulderPosY = this.getBoulderPosY();
                this.chainDx = this.owner.dir * 1.5;
                this.chainDy = 0.0;
            } else {
                if (r < 1.0 && !this.initWhipDone) {
                    this.initWhipDone = true;
                    this.wigglingChain.setVisible(true);
                    this.chainBoulderSprite.set_visible(true);
                } else {
                    var t: Float = (r - this.chainVisibilityRatio) / (1.0 - this.chainVisibilityRatio);
                    var value: Float = (this.owner.dir == 1 ? 3.0 * Math.PI / 4.0 : Math.PI / 4.0);
                    var pi: Float = (this.owner.dir == 1 ? 0.0 : Math.PI);
                    var angle: Float = value + (pi - value) * (t * t * t);
                    this.chainHitPosX = Math.cos(angle) * this.range;
                    this.chainHitPosY = -Math.sin(angle) * this.range;
                    if (t == 1.0) {
                        this.chainDx = this.chainDy = 0.0;
                    }
                    this.doTick(false);
                }
            }
        } else {
            this.doTick(true);
        }
    }

    public function updateBoulderPos(): Void {
        var chainBoulderSprite2: HSprite = this.chainBoulderSprite;
        var displayBoulderPosX2: Float = this.displayBoulderPosX();
        chainBoulderSprite2.x = displayBoulderPosX2;
        var chainBoulderSprite3: HSprite = this.chainBoulderSprite;
        var displayBoulderPosY2: Float = this.displayBoulderPosY();
        chainBoulderSprite3.y = displayBoulderPosY2;
    }

    public function canTouch(e: Entity): Bool {
        if (e != null && e.life > 0 && !e.destroyed && this.owner.isOpponent(e) && (e._targetable || Std.is(e, en.Bullet) || Std.is(e, en.Grenade))) {
            return !e.cd.has("WiggleChainHit");
        }
        return false;
    }

    public function doTick(applyInfluence: Bool): Void {
        this.updateChainHitPos(applyInfluence);
        var value: Float = Math.atan2(this.chainHitPosY, this.chainHitPosX) - Math.PI / 2.0;
        if ((value < 0.0 ? -value : value) < 0.17 && Math.sqrt(this.chainDx * this.chainDx) < 0.5) {
            this.isPlayingWiggleSound = false;
            return;
        }
        for (e in this.owner._level.getEntities(en.Mob)) {
            var result: { var crit: Bool; var touch: Bool; } = this.tryToHit(e);
            if (result.touch) {
                var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var dps: Dynamic;
                dps = super.get_curSkillInf().props.dps;
                attackData.overrideBaseDamage(dps);
                attackData.setTag(2, result.crit);
                tool.atk.AttackUtils.hit(attackData, e);
                var eCd: tool.Cooldown = e.cd;
                var eCd2: tool.Cooldown = e.cd;
                var tick: Float;
                tick = cast(super.get_curSkillInf().props.tick, Float);
                tick *= eCd2.baseFps;
                eCd.setF("WiggleChainHit", tick, false);
            }
        }
        for (e in this.owner._level.getEntities(en.Bullet)) {
            var touch2: Bool = this.tryToHit(e).touch;
            if (touch2) {
                if (!e.noCounterBullet && !e.noParry && this.item.hasAffix("CounterBullet")) {
                    super.areaCounterBullet(e);
                } else {
                    e.block(true);
                }
            }
        }
        for (e in this.owner._level.getEntities(en.Grenade)) {
            if (this.tryToHit(e).touch) {
                e.block(this.owner);
            }
        }
        if (applyInfluence && !this.isPlayingWiggleSound) {
            this.isPlayingWiggleSound = true;
            var sfx: Event = this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.purpleDLC_ChainMace_Loop, null, null, null);
            sfx.holdWhile(() -> this.isPlayingWiggleSound, true, 0.2, null);
        }
    }

    public function segmentTouch(e: Entity, chainX: Float, chainY: Float, chainRadius: Float): Bool {
        var flag: Bool;
        flag = this.owner.sightCheck(e);
        if (!flag) {
            return false;
        }
        var diffX: Float = chainX - (e.cx + e.xr) * 24.0;
        var diffY: Float = chainY - ((e.cy + e.yr) * 24.0 - e.hei * 0.5);
        var dist: Float = Math.sqrt(diffX * diffX + diffY * diffY);
        if (chainRadius + e.radius >= dist) {
            return true;
        }
        return false;
    }

    public function tryToHit(e: Entity): { var crit: Bool; var touch: Bool; } {
        if (!this.canTouch(e)) {
            return { touch: false, crit: false };
        }
        var touch: Bool = false;
        var crit: Bool = false;
        if (this.segmentTouch(e, this.getBoulderPosX(), this.getBoulderPosY(), this.chainRadius * 1.5)) {
            touch = true;
            crit = true;
        }
        if (!touch) {
            var segmentsCount: Int = this.segmentsCount;
            for (i in 0...segmentsCount) {
                if (this.segmentTouch(e, this.wigglingChain.getSegmentPosX(i), this.wigglingChain.getSegmentPosY(i), this.chainRadius * 1.5)) {
                    touch = true;
                    break;
                }
            }
        }
        return { touch: touch, crit: crit };
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, super.get_cycle());
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(attackData, e);
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.stopWiggling();
        if (super.get_cycle() == 1) {
            super.cancelChain();
        }
    }

    public function stopWiggling(): Void {
        this.wigglingChain.setVisible(false);
        this.chainBoulderSprite.set_visible(false);
        this.isPlayingWiggleSound = false;
        if (this.owner.spr != null) {
            this.owner.spr.get_anim().unsuspend();
            this.owner.spr.get_anim().stopWithStateAnims();
        }
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
        var rtAxis11_464 = 11;
        var rtAxis13_464 = 13;
        var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
        var value: Float;
        if (ownerController.manualLock || ownerController.parent.isLocked || (ownerController.parent.exclusiveId != null && ownerController.parent.exclusiveId != ownerController.id) || Sys.time() < ownerController.parent.suspendTimer) {
            value = 0.0;
        } else {
            var parent3: tool.Controller = ownerController.parent;
            var primary: Int = parent3.get_bindings().primary[rtAxis11_464];
            var isDown: Bool;
            isDown = parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary);
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int;
                secondary = parent3.get_bindings().secondary[rtAxis11_464];
                isDown2 = parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0 ? false : hxd.Key.isDown(secondary);
            } else {
                isDown2 = true;
            }
            var isDown3: Bool;
            if (!isDown2) {
                var third: Int;
                third = parent3.get_bindings().third[rtAxis11_464];
                isDown3 = parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third);
            } else {
                isDown3 = true;
            }
            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_464]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_464])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_464])) {
                value = -1.0 * n;
            } else {
                var parent2: tool.Controller = ownerController.parent;
                var primary2: Int = parent2.get_bindings().primary[rtAxis13_464];
                var isDown4: Bool = parent2.mode & tool.Controller.ENABLE_KEY == 0
                    || primary2 < 0 ? false : hxd.Key.isDown(primary2);
                var isDown5: Bool;
                if (!isDown4) {
                    var secondary2: Int = parent2.get_bindings().secondary[rtAxis13_464];
                    isDown5 = parent2.mode & tool.Controller.ENABLE_KEY == 0
                        || secondary2 < 0 ? false : hxd.Key.isDown(secondary2);
                } else {
                    isDown5 = true;
                }
                var isDown6: Bool;
                if (!isDown5) {
                    var third2: Int = parent2.get_bindings().third[rtAxis13_464];
                    isDown6 = parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2);
                } else {
                    isDown6 = true;
                }
                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_464]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_464])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_464])) {
                    value = 1.0 * n;
                } else {
                    if (ownerController.parent.gc == null) {
                        value = 0.0;
                    } else {
                        var value2: Float = 0.0;
                        for (movementStick in movementSticks) {
                            var parentGc: GamePad = ownerController.parent.gc;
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
                                var value5: Float = (mapping > -1 && mapping < parentGc.device.values.length ? parentGc.device.values[mapping] : 0.0);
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
        if (value < 0.0) {
            var owner2: en.Hero = this.owner;
            owner2.dir = -1;
        } else {
            var ownerController2: tool.Controller.ControllerAccess = this.owner.controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = ownerController2.getMovementSticks(null);
            var rtAxis11_6052 = 11;
            var rtAxis13_6052 = 13;
            var leftDeadZone3: Null<Float> = ownerController2.leftDeadZone;
            var value6: Float;
            if (ownerController2.manualLock || ownerController2.parent.isLocked || (ownerController2.parent.exclusiveId != null && ownerController2.parent.exclusiveId != ownerController2.id) || Sys.time() < ownerController2.parent.suspendTimer) {
                value6 = 0.0;
            } else {
                var parent4: tool.Controller = ownerController2.parent;
                var primary3: Int = parent4.get_bindings().primary[rtAxis11_6052];
                var isDown7: Bool = parent4.mode & tool.Controller.ENABLE_KEY == 0
                    || primary3 < 0 ? false : hxd.Key.isDown(primary3);
                var isDown8: Bool;
                if (!isDown7) {
                    var secondary3: Int = parent4.get_bindings().secondary[rtAxis11_6052];
                    isDown8 = parent4.mode & tool.Controller.ENABLE_KEY == 0
                        || secondary3 < 0 ? false : hxd.Key.isDown(secondary3);
                } else {
                    isDown8 = true;
                }
                var isDown9: Bool;
                if (!isDown8) {
                    var third3: Int = parent4.get_bindings().third[rtAxis11_6052];
                    isDown9 = parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0 ? false : hxd.Key.isDown(third3);
                } else {
                    isDown9 = true;
                }
                if (!(!isDown9 && !parent4.padIsDown(parent4.get_bindings().padA[rtAxis11_6052]) && !parent4.padIsDown(parent4.get_bindings().padB[rtAxis11_6052])) || parent4.padIsDown(parent4.get_bindings().padC[rtAxis11_6052])) {
                    value6 = -1.0 * n2;
                } else {
                    var parent5: tool.Controller = ownerController2.parent;
                    var primary4: Int = parent5.get_bindings().primary[rtAxis13_6052];
                    var isDown10: Bool = parent5.mode & tool.Controller.ENABLE_KEY == 0
                        || primary4 < 0 ? false : hxd.Key.isDown(primary4);
                    var isDown11: Bool;
                    if (!isDown10) {
                        var secondary4: Int = parent5.get_bindings().secondary[rtAxis13_6052];
                        isDown11 = parent5.mode & tool.Controller.ENABLE_KEY == 0
                            || secondary4 < 0 ? false : hxd.Key.isDown(secondary4);
                    } else {
                        isDown11 = true;
                    }
                    var isDown12: Bool;
                    if (!isDown11) {
                        var third4: Int = parent5.get_bindings().third[rtAxis13_6052];
                        isDown12 = parent5.mode & tool.Controller.ENABLE_KEY == 0 || third4 < 0 ? false : hxd.Key.isDown(third4);
                    } else {
                        isDown12 = true;
                    }
                    if (!(!isDown12 && !parent5.padIsDown(parent5.get_bindings().padA[rtAxis13_6052]) && !parent5.padIsDown(parent5.get_bindings().padB[rtAxis13_6052])) || parent5.padIsDown(parent5.get_bindings().padC[rtAxis13_6052])) {
                        value6 = 1.0 * n2;
                    } else {
                        if (ownerController2.parent.gc == null) {
                            value6 = 0.0;
                        } else {
                            var value7: Float = 0.0;
                            for (movementStick2 in movementSticks2) {
                                var parentGc2: GamePad = ownerController2.parent.gc;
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
                                    var value10: Float = (mapping2 > -1 && mapping2 < parentGc2.device.values.length ? parentGc2.device.values[mapping2] : 0.0);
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
            if (value6 > 0.0) {
                var owner3: en.Hero = this.owner;
                owner3.dir = 1;
            }
        }
    }

    public override function postUpdate(): Void {
        if (this.owner._level != this.spriteLevel) {
            if (this.spriteLevel != null && this.spriteLevel.scroller != null) {
                this.spriteLevel.scroller.removeChild(this.chainBoulderSprite);
            }
            this.spriteLevel = this.owner._level;
            if (this.spriteLevel != null) {
                this.wigglingChain.changeLevel(this.spriteLevel, Const.DP_ROOM_MAIN_HERO);
                this.spriteLevel.scroller.addChildAt(this.chainBoulderSprite, Const.DP_ROOM_MAIN_HERO);
            }
        }
        if (!super.isPlayingAttackAnim() && !super.isCharging()) {
            this.shouldUpdateChain = false;
            this.wigglingChain.setVisible(false);
            this.chainBoulderSprite.set_visible(false);
            this.isPlayingWiggleSound = false;
        }
        this.wigglingChain.update();
        this.updateBoulderPos();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.shouldUpdateChain) {
            var r: Float = 1.0;
            var chargeF2: Float = super.get_curSkill().chargeF;
            if (chargeF2 > 0.0) {
                var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
                if (curSkill.chargeF <= 0.01) {
                    r = 1.0;
                } else {
                    var value: Float = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                    r = value < 0.0 ? 0.0 : (1.0 < value ? 1.0 : value);
                }
            }
            this.tick(r);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "resetChain" && !(0.0 < super.get_curSkill().chargeF)) {
            this.shouldUpdateChain = false;
            this.wigglingChain.setVisible(false);
            this.chainBoulderSprite.set_visible(false);
            this.isPlayingWiggleSound = false;
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 1) {
            this.owner.spr.get_anim().suspend();
        }
    }

    public override function hasCycleLossCD(): Bool {
        return this.owner.weaponsManager.hasButtonPressedForWeapon(this);
    }

    public override function dispose(): Void {
        this.stopWiggling();
        super.dispose();
    }
}
