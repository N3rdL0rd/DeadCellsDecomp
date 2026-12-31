// This file has been completely decompiled.
package tool.weap;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class WiggleWhip extends tool.Cooldown.Weapon {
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
        var inf: Rows.StrikeRow = this.wInfos.strikeChain[0];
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
                                var n4: Int;
                                n4 = (this.owner.dir == 1 ? 3 : 0);
                                this.owner.spr.get_anim().setFrame(n4);
                            }
                        }
                    } else {
                        var flag: Bool;
                        flag = this.owner.dir == 1 || intensity <= 0.5;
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
                var incidenceAngle: Float;
                incidenceAngle = Math.atan2(this.chainDy, this.chainDx);
                if (this.shouldBounceDirect(currentAngle, incidenceAngle)) {
                    bounceAngle = currentAngle + 3.0 * Math.PI / 4.0;
                } else {
                    bounceAngle = currentAngle - 3.0 * Math.PI / 4.0;
                }
                var diffX: Float;
                diffX = actualX - this.chainHitPosX;
                var diffY: Float;
                diffY = actualY - this.chainHitPosY;
                var tanAngle: Float;
                tanAngle = Math.tan(currentAngle);
                if (!((diffX < 0.0 ? -diffX : diffX) > (diffY < 0.0 ? -diffY : diffY)) && tanAngle != 0.0) {
                    var diffX1: Float;
                    diffX1 = diffY / tanAngle;
                } else {
                    var diffY1: Float;
                    diffY1 = diffX * tanAngle;
                }
                var rtBody = this;
                var chainDx2: Float;
                chainDx2 = rtBody.chainDx;
                var cosVal: Float;
                cosVal = Math.cos(bounceAngle);
                var chainDy2: Float;
                chainDy2 = this.chainDy;
                rtBody.chainDx = chainDx2 + cosVal * (chainDy2 < 0.0 ? -chainDy2 : chainDy2) * this.bouncePct;
                var chainDy3: Float;
                chainDy3 = rtBody.chainDy;
                var sinVal: Float;
                sinVal = Math.sin(bounceAngle);
                var chainDx3: Float;
                chainDx3 = this.chainDx;
                rtBody.chainDy = chainDy3 + sinVal * (chainDx3 < 0.0 ? -chainDx3 : chainDx3) * this.bouncePct;
            } else {
                var p2x: Float;
                p2x = Math.cos(2.0 * currentAngle - ancientAngle) * oldR;
                var p2y: Float;
                p2y = Math.sin(2.0 * currentAngle - ancientAngle) * oldR;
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
            var e2: Entity;
            e2 = e.next();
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
                    var t: Float;
                    t = (r - this.chainVisibilityRatio) / (1.0 - this.chainVisibilityRatio);
                    var value: Float = (this.owner.dir == 1 ? 3.0 * Math.PI / 4.0 : Math.PI / 4.0);
                    var pi: Float = (this.owner.dir == 1 ? 0.0 : Math.PI);
                    var angle: Float;
                    angle = value + (pi - value) * (t * t * t);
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
        for (e in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            var result: { var crit: Bool; var touch: Bool; };
            result = this.tryToHit(e);
            if (result.touch) {
                var attackData: tool.atk.AttackData;
                attackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var dps: Dynamic;
                dps = super.get_curSkillInf().props.dps;
                attackData.overrideBaseDamage(dps);
                attackData.setTag(2, result.crit);
                tool.atk.AttackUtils.hit(attackData, e);
                var eCd: tool.Cooldown;
                eCd = e.cd;
                var eCd2: tool.Cooldown;
                eCd2 = e.cd;
                var tick: Float;
                tick = cast(super.get_curSkillInf().props.tick, Float);
                tick *= eCd2.baseFps;
                var frames: Float;
                frames = Math.ffloor(tick * 1000.0) / 1000.0;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = eCd.fastCheck.get(eCd.key("WiggleChainHit"));
                if (toolCdInst != null && frames < toolCdInst.frames && false) {
                    continue;
                }
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        eCd.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        eCd.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(1356857344, frames);
                        eCd.fastCheck.set(eCd.key("WiggleChainHit"), cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        for (e in (cast this.owner._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
            var touch2: Bool;
            touch2 = this.tryToHit(e).touch;
            if (touch2) {
                if (!e.noCounterBullet && !e.noParry && this.item.hasAffix("CounterBullet")) {
                    super.areaCounterBullet(e);
                } else {
                    e.block(true);
                }
            }
        }
        for (e in (cast this.owner._level.entitiesByClass.get(27931) : Array<en.Grenade>)) {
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
        var owner: en.Hero = this.owner;
        var hasColl: Bool;
        var rtFlag:Bool = false;
        var rtLimit:Null<Int> = null;
        var rtOwner:Entity = owner;
        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
            var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            hasColl = levelMap.hasColl(eCx, eCy);
        } else {
            hasColl = false;
        }
            var flag: Bool;
        if (hasColl) {
            flag = (cast owner : Entity).sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || (cast owner : Entity).sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
        } else {
            var ownerCx: Int = Std.int((owner.cx + owner.xr) * 24.0 / 24.0);
            var ownerCenterCy: Int = Std.int(((owner.cy + owner.yr) * 24.0 - owner.hei * 0.5) / 24.0);
            var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
            var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
            if (rtLimit != null) {
                var n5: Int;
                n5 = ownerCx;
                var n6: Int;
                n6 = ownerCenterCy;
                var n7: Int;
                n7 = eCx;
                var n8: Int;
                n8 = eCenterCy;
                var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                var levelMap3: LevelMap;
                var flag2: Bool;
                if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                    if (rtFlag) {
                        if (owner._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = owner._level.map;
                        }
                        if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                            if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                    var rtIndex = ownerCenterCy - 1;
                                    flag2 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
                var flag3: Bool;
                if (!flag2) {
                    var levelMap4: LevelMap = (owner._level == null ? null : owner._level.map);
                    var rtLimit2: Int;
                    rtLimit2 = cast(rtLimit, Int);
                    var cellIdx: Int;
                    cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                    if (cellIdx >= levelMap4.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap4.fastSpots[cellIdx];
                        if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                    }
                } else {
                    flag3 = true;
                }
                var flag4: Bool;
                if (flag3) {
                    var levelMap5: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap6: LevelMap;
                    var flag5: Bool;
                    if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (owner._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = owner._level.map;
                            }
                            if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                        var rtIndex = eCenterCy - 1;
                                        flag5 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (!flag5) {
                        var levelMap7: LevelMap = (owner._level == null ? null : owner._level.map);
                        var rtLimit3: Int;
                        rtLimit3 = cast(rtLimit, Int);
                        var cellIdx: Int;
                        cellIdx = eCx + eCenterCy * levelMap7.wid;
                        if (cellIdx >= levelMap7.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot2: SpotFlags;
                            fastSpot2 = levelMap7.fastSpots[cellIdx];
                            if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                        }
                    } else {
                        flag6 = true;
                    }
                    flag4 = !flag6;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    flag = false;
                } else {
                    var diff: Int;
                    diff = eCenterCy - ownerCenterCy;
                    var diff2: Int;
                    diff2 = eCx - ownerCx;
                    var absDiff: Int;
                    absDiff = (diff < 0 ? -diff : diff);
                    var absDiff2: Int;
                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                    var flag7: Bool;
                    flag7 = absDiff > absDiff2;
                    if (flag7) {
                        n5 = ownerCenterCy;
                        n6 = ownerCx;
                        n7 = eCenterCy;
                        n8 = eCx;
                    }
                    if (n7 < n5) {
                        var n15: Int;
                        n15 = n5;
                        n5 = n7;
                        n7 = n15;
                        var n16: Int;
                        n16 = n6;
                        n6 = n8;
                        n8 = n16;
                    }
                    var diff3: Int;
                    diff3 = n7 - n5;
                    var diff4: Int;
                    diff4 = n8 - n6;
                    var absDiff4: Int;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    absDiff4 = Math.floor(absDiff3);
                    var n21: Int;
                    n21 = Math.floor(diff3 / 2.0);
                    var n22: Int;
                    n22 = n6;
                    var n23: Int;
                    n23 = (n6 < n8 ? 1 : -1);
                    var flag8: Bool;
                    flag8 = true;
                    if (flag7) {
                        var n24: Int;
                        for (i in n5...(n7 + 1)) {
                            var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                            var levelMap9: LevelMap;
                            var flag9: Bool;
                            if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (rtOwner._level == null) {
                                        levelMap9 = null;
                                    } else {
                                        levelMap9 = rtOwner._level.map;
                                    }
                                    if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                        if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                            if (levelMap9.hasColl(n22, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                            } else {
                                                flag9 = true;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = true;
                            }
                            var flag10: Bool;
                            if (!flag9) {
                                var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var rtLimit4: Int;
                                rtLimit4 = cast(rtLimit, Int);
                                var wid4: Int;
                                var cellIdx: Int;
                                cellIdx = n22 + i * levelMap10.wid;
                                if (cellIdx >= levelMap10.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot3: SpotFlags;
                                    fastSpot3 = levelMap10.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            if (!flag10) {
                                flag8 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n21 - absDiff4;
                            n21 = diff;
                            if (diff < 0) {
                                n22 += n23;
                                n21 += diff3;
                            }
                        }
                    } else {
                        var n27: Int;
                        for (i2 in n5...(n7 + 1)) {
                            var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                            var levelMap12: LevelMap;
                            var flag11: Bool;
                            if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (rtOwner._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = rtOwner._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                        if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                            if (levelMap12.hasColl(i2, n22 + 1)) {
                                                var rtIndex = n22 - 1;
                                                flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = true;
                            }
                            var flag12: Bool;
                            if (!flag11) {
                                var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var rtLimit5: Int;
                                rtLimit5 = cast(rtLimit, Int);
                                var wid7: Int;
                                var cellIdx: Int;
                                cellIdx = i2 + n22 * levelMap13.wid;
                                if (cellIdx >= levelMap13.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpot4: SpotFlags;
                                    fastSpot4 = levelMap13.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            if (!flag12) {
                                flag8 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n21 - absDiff4;
                            n21 = diff;
                            if (diff < 0) {
                                n22 += n23;
                                n21 += diff3;
                            }
                        }
                    }
                    flag = flag8;
                }
            } else {
                var n30: Int;
                n30 = ownerCx;
                var n31: Int;
                n31 = ownerCenterCy;
                var n32: Int;
                n32 = eCx;
                var n33: Int;
                n33 = eCenterCy;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner.isPositionEmptyWithoutOneWay : owner.isPositionEmpty);
                if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                    flag = false;
                } else {
                    var diff: Int;
                    diff = eCenterCy - ownerCenterCy;
                    var diff2: Int;
                    diff2 = eCx - ownerCx;
                    var absDiff: Int;
                    absDiff = (diff < 0 ? -diff : diff);
                    var absDiff2: Int;
                    absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                    var flag13: Bool;
                    flag13 = absDiff > absDiff2;
                    if (flag13) {
                        n30 = ownerCenterCy;
                        n31 = ownerCx;
                        n32 = eCenterCy;
                        n33 = eCx;
                    }
                    if (n32 < n30) {
                        var n38: Int;
                        n38 = n30;
                        n30 = n32;
                        n32 = n38;
                        var n39: Int;
                        n39 = n31;
                        n31 = n33;
                        n33 = n39;
                    }
                    var diff3: Int;
                    diff3 = n32 - n30;
                    var diff4: Int;
                    diff4 = n33 - n31;
                    var absDiff4: Int;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    absDiff4 = Math.floor(absDiff3);
                    var n44: Int;
                    n44 = Math.floor(diff3 / 2.0);
                    var n45: Int;
                    n45 = n31;
                    var n46: Int;
                    n46 = (n31 < n33 ? 1 : -1);
                    var flag14: Bool;
                    flag14 = true;
                    if (flag13) {
                        var n47: Int;
                        for (i3 in n30...(n32 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                flag14 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n44 - absDiff4;
                            n44 = diff;
                            if (diff < 0) {
                                n45 += n46;
                                n44 += diff3;
                            }
                        }
                    } else {
                        var n49: Int;
                        for (i4 in n30...(n32 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                flag14 = false;
                                break;
                            }
                            var diff: Int;
                            diff = n44 - absDiff4;
                            n44 = diff;
                            if (diff < 0) {
                                n45 += n46;
                                n44 += diff3;
                            }
                        }
                    }
                    flag = flag14;
                }
            }
        }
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
            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                isDown = false;
            } else {
                isDown = hxd.Key.isDown(primary);
            }
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int;
                secondary = parent3.get_bindings().secondary[rtAxis11_464];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(secondary);
                }
            } else {
                isDown2 = true;
            }
            var isDown3: Bool;
            if (!isDown2) {
                var third: Int;
                third = parent3.get_bindings().third[rtAxis11_464];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                    isDown3 = false;
                } else {
                    isDown3 = hxd.Key.isDown(third);
                }
            } else {
                isDown3 = true;
            }
            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_464]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_464])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_464])) {
                value = -1.0 * n;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var primary2: Int;
                primary2 = parent2.get_bindings().primary[rtAxis13_464];
                var isDown4: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0) {
                    isDown4 = false;
                } else {
                    isDown4 = hxd.Key.isDown(primary2);
                }
                var isDown5: Bool;
                if (!isDown4) {
                    var secondary2: Int;
                    secondary2 = parent2.get_bindings().secondary[rtAxis13_464];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                        isDown5 = false;
                    } else {
                        isDown5 = hxd.Key.isDown(secondary2);
                    }
                } else {
                    isDown5 = true;
                }
                var isDown6: Bool;
                if (!isDown5) {
                    var third2: Int;
                    third2 = parent2.get_bindings().third[rtAxis13_464];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0) {
                        isDown6 = false;
                    } else {
                        isDown6 = hxd.Key.isDown(third2);
                    }
                } else {
                    isDown6 = true;
                }
                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_464]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_464])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_464])) {
                    value = 1.0 * n;
                } else {
                    if (ownerController.parent.gc == null) {
                        value = 0.0;
                    } else {
                        var value2: Float;
                        value2 = 0.0;
                        for (movementStick in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var value3: Float;
                            if (leftDeadZone2 == null) {
                                value3 = -1.0;
                            } else {
                                var leftDeadZone: Float;
                                leftDeadZone = cast(leftDeadZone2, Float);
                                value3 = (leftDeadZone < 0.0 ? 0.0 : (leftDeadZone > 1.0 ? 1.0 : leftDeadZone));
                            }
                            var value4: Float;
                            if (parentGc.device != null) {
                                var mapping: Int;
                                mapping = GamePad.MAPPING[movementStick];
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
            var rtBatchDir = -1;
            if (owner2.onDirChange != null && owner2.dir != rtBatchDir) {
                owner2.onDirChange(rtBatchDir);
            }
            @:bypassAccessor owner2.dir = rtBatchDir;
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
                var parent4: tool.Controller;
                parent4 = ownerController2.parent;
                var primary3: Int;
                primary3 = parent4.get_bindings().primary[rtAxis11_6052];
                var isDown7: Bool;
                if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0) {
                    isDown7 = false;
                } else {
                    isDown7 = hxd.Key.isDown(primary3);
                }
                var isDown8: Bool;
                if (!isDown7) {
                    var secondary3: Int;
                    secondary3 = parent4.get_bindings().secondary[rtAxis11_6052];
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                        isDown8 = false;
                    } else {
                        isDown8 = hxd.Key.isDown(secondary3);
                    }
                } else {
                    isDown8 = true;
                }
                var isDown9: Bool;
                if (!isDown8) {
                    var third3: Int;
                    third3 = parent4.get_bindings().third[rtAxis11_6052];
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0) {
                        isDown9 = false;
                    } else {
                        isDown9 = hxd.Key.isDown(third3);
                    }
                } else {
                    isDown9 = true;
                }
                if (!(!isDown9 && !parent4.padIsDown(parent4.get_bindings().padA[rtAxis11_6052]) && !parent4.padIsDown(parent4.get_bindings().padB[rtAxis11_6052])) || parent4.padIsDown(parent4.get_bindings().padC[rtAxis11_6052])) {
                    value6 = -1.0 * n2;
                } else {
                    var parent5: tool.Controller;
                    parent5 = ownerController2.parent;
                    var primary4: Int;
                    primary4 = parent5.get_bindings().primary[rtAxis13_6052];
                    var isDown10: Bool;
                    if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || primary4 < 0) {
                        isDown10 = false;
                    } else {
                        isDown10 = hxd.Key.isDown(primary4);
                    }
                    var isDown11: Bool;
                    if (!isDown10) {
                        var secondary4: Int;
                        secondary4 = parent5.get_bindings().secondary[rtAxis13_6052];
                        if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || secondary4 < 0) {
                            isDown11 = false;
                        } else {
                            isDown11 = hxd.Key.isDown(secondary4);
                        }
                    } else {
                        isDown11 = true;
                    }
                    var isDown12: Bool;
                    if (!isDown11) {
                        var third4: Int;
                        third4 = parent5.get_bindings().third[rtAxis13_6052];
                        if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || third4 < 0) {
                            isDown12 = false;
                        } else {
                            isDown12 = hxd.Key.isDown(third4);
                        }
                    } else {
                        isDown12 = true;
                    }
                    if (!(!isDown12 && !parent5.padIsDown(parent5.get_bindings().padA[rtAxis13_6052]) && !parent5.padIsDown(parent5.get_bindings().padB[rtAxis13_6052])) || parent5.padIsDown(parent5.get_bindings().padC[rtAxis13_6052])) {
                        value6 = 1.0 * n2;
                    } else {
                        if (ownerController2.parent.gc == null) {
                            value6 = 0.0;
                        } else {
                            var value7: Float;
                            value7 = 0.0;
                            for (movementStick2 in movementSticks2) {
                                var parentGc2: GamePad;
                                parentGc2 = ownerController2.parent.gc;
                                var value8: Float;
                                if (leftDeadZone3 == null) {
                                    value8 = -1.0;
                                } else {
                                    var leftDeadZone4: Float;
                                    leftDeadZone4 = cast(leftDeadZone3, Float);
                                    value8 = (leftDeadZone4 < 0.0 ? 0.0 : (leftDeadZone4 > 1.0 ? 1.0 : leftDeadZone4));
                                }
                                var value9: Float;
                                if (parentGc2.device != null) {
                                    var mapping2: Int;
                                    mapping2 = GamePad.MAPPING[movementStick2];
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
                var owner3: en.Hero;
                owner3 = this.owner;
                var rtBatchDir = 1;
                if (owner3.onDirChange != null && owner3.dir != rtBatchDir) {
                    owner3.onDirChange(rtBatchDir);
                }
                @:bypassAccessor owner3.dir = rtBatchDir;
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
                var curSkill: tool.Weapon.WeaponSkill;
                curSkill = super.get_curSkill();
                if (curSkill.chargeF <= 0.01) {
                    r = 1.0;
                } else {
                    var value: Float;
                    value = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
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

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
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
