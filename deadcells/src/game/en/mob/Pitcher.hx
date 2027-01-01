// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class Pitcher extends en.Mob {
    public static var __eclids: Array<Int> = [33887, 32068, 38538];

    public var ang: Float = 0.0;
    public var dis: Float = 0.0;
    public var tHardy: en.mob.ThrowableMushroom = null;
    public var throwRockAtk: tool.skill.OldMobSkill;
    public var throwHardyAtk: tool.skill.OldMobSkill;
    public var grabHardyAtk: tool.skill.OldMobSkill;
    public var lastThrownDir: Int = 0;
    public var px: Float;
    public var py: Float;
    public var hardyShield: HSprite;
    public var rockSprite: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Pitcher", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 24.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Pitcher {
        var e: en.mob.Pitcher = new en.mob.Pitcher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Finger2");
        }
        return null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.atlas.Laurel_tracks);
        var lib: SpriteLib = Assets.lib.get("atlas/Laurel.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Laurel0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkToSon", 2, 1.25, function(): Bool {
        if (this.isWalking()) {
            if (this.life > 0 && this.aTarget != null && this.aTarget.life > 0 && this.aTarget.get_pf() == this.get_pf() && this.oldSkills != null && this.getOldSkill("throw") != null && !(0.0 < this.getOldSkill("throw").coolDownF)) {
                return true;
            }
            return this.grabHardyAtk != null && this.grabHardyAtk.chargeF > 0.0;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public function getSpikedSatyrNearby(pt: tool.CPoint): en.mob.SpikedSatyr {
        var satyrs: Array<en.mob.SpikedSatyr> = ([] : Array<en.mob.SpikedSatyr>);
        for (item in (cast this._level.entitiesByClass.get(8361) : Array<en.mob.SpikedSatyr>)) {
            var flag: Bool;
            if (item.life > 0) {
                var targetCellX: Float;
                targetCellX = item.cx + item.xr;
                var targetCenterY: Float;
                targetCenterY = item.cy + item.yr - 0.020833333333333332 * item.hei;
                var value3: Float;
                value3 = pt.cx + 0.5;
                var value4: Float;
                value4 = pt.cy + 0.5;
                flag = Math.sqrt((targetCellX - value3) * (targetCellX - value3) + (targetCenterY - value4) * (targetCenterY - value4)) <= 2.0;
            } else {
                flag = false;
            }
            if (flag) {
                satyrs.push(item);
            }
        }
        if (satyrs.length == 0) {
            return null;
        }
        return satyrs[0];
    }

    public function chooseThrowingSpot(): tool.CPoint {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("throw");
        var hasSpikes: ((tool.CPoint) -> Bool) = function(pt: tool.CPoint): Bool {
        var flag: Bool;
        var n: Int;
        for (underY in pt.cy...(this._level == null ? null : this._level.map).getGroundY(pt.cx, pt.cy)) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var spotK: Int = 17;
            var cellIdx: Int = pt.cx + underY * levelMap.wid;
            if (cellIdx >= levelMap.fastSpots.length) {
                flag = false;
            } else {
                var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            if (flag) {
                return true;
            }
        }
        return false;
    };
        var hasPlant: ((tool.CPoint) -> Bool) = function(pt: tool.CPoint): Bool {
        var levelMap: LevelMap;
        var plants: Array<en.ltrap.CarnivorousPlant> = ([] : Array<en.ltrap.CarnivorousPlant>);
        for (item in (cast this._level.entitiesByClass.get(4550) : Array<en.ltrap.CarnivorousPlant>)) {
            if (item.cx == pt.cx && item.cy >= pt.cy) {
                var cy2: Int = item.cy;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.getGroundY(pt.cx, pt.cy) + 1 >= cy2) {
                    plants.push(item);
                }
            }
        }
        return plants.length > 0;
    };
        var levelMap: LevelMap;
        var countEnnemiesNearby: ((tool.CPoint) -> Int) = (pt) -> {
        var count: Int = 0;
        var aTarget: Entity = this.aTarget;
        var o: tool.Team.TeamIterator;
        if (aTarget._team == null) {
            o = null;
        } else {
            var propsHeight: tool.Team = aTarget._team;
            o = propsHeight.opponentsIterator.reset(propsHeight);
        }
        while (o.hasNext()) {
            var o: Entity = o.next();
            var oCellX: Float = o.cx + o.xr;
            var oCenterY: Float = o.cy + o.yr - 0.020833333333333332 * o.hei;
            var value: Float = pt.cx + 0.5;
            var value4: Float = pt.cy + 0.5;
            var dist: Float = Math.sqrt((oCellX - value) * (oCellX - value) + (oCenterY - value4) * (oCenterY - value4));
            var propsDistance: Float = cast(inf.props.distance, Float);
            if (propsDistance >= dist) {
                count++;
            }
        }
        return count;
    };
        var hasSpikerZone: ((tool.CPoint) -> Bool) = function(pt: tool.CPoint): Bool {
        var pt2: tool.CPoint = new tool.CPoint(pt.cx, (this._level == null ? null : this._level.map).getGroundY(pt.cx, pt.cy));
        for (spiker in (cast this._level.entitiesByClass.get(43653) : Array<en.mob.Spiker>)) {
            if (spiker.willSpikeAtPoint(pt2)) {
                return true;
            }
        }
        return false;
    };
        var tiles: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (x in -cast(inf.props.range, Int)...(cast(inf.props.range, Int) + 1)) {
            for (y in 1...Std.int(cast(inf.props.height, Float))) {
                tiles.push(new tool.CPoint(this.cx + x, this.cy - y));
            }
        }
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast tiles : Array<tool.CPoint>));
        for (i in 0...(dh.elementsCount)) {
            var hasColl: Bool;
            if (!dh.all[i].out) {
                var item2: tool.CPoint = dh.all[i].item;
                var dx: Int = item2.cx - (this : Pitcher).cx;
                var rpDelta = dx < 0 ? -dx : dx;
                var rpAbs: Float = rpDelta;
                if (!(cast(inf.props.distance, Float) >= rpAbs)) {
                    if ((this : Pitcher)._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = (this : Pitcher)._level.map;
                    }
                    var cx2: Int = item2.cx;
                    var cy3: Int = item2.cy;
                    hasColl = levelMap.hasColl(cx2, cy3);
                } else {
                    hasColl = true;
                }
            } else {
                hasColl = false;
            }
            if (hasColl) {
                dh.all[i].out = true;
            }
        }
        for (i2 in 0...(dh.elementsCount)) {
            if (!dh.all[i2].out && (function(pt: tool.CPoint): Bool {
        var line: Array<{ var x: Int; var y: Int; }> = cast Bresenham.getFatLine((this : Pitcher).cx, (this : Pitcher).cy, pt.cx, pt.cy, null);
        for (pt2 in line) {
            var levelMap2: LevelMap;
            if ((this : Pitcher)._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = (this : Pitcher)._level.map;
            }
            var pt2X: Int = pt2.x;
            var pt2Y: Int = pt2.y;
            if (levelMap2.hasColl(pt2X, pt2Y)) {
                return true;
            }
        }
        return false;
    })(dh.all[i2].item)) {
                dh.all[i2].out = true;
            }
        }
        for (i3 in 0...(dh.elementsCount)) {
            var flag2: Bool;
            if (!dh.all[i3].out) {
                var item3: tool.CPoint = dh.all[i3].item;
                if (!hasSpikes(item3) && !hasPlant(item3) && !hasSpikerZone(item3) && (this : Pitcher).getSpikedSatyrNearby(item3) == null) {
                    var levelMap3: LevelMap = ((this : Pitcher)._level == null ? null : (this : Pitcher)._level.map);
                    var spotK2: Int = 11;
                    var cellIdx: Int = item3.cx + item3.cy * levelMap3.wid;
                    var flag3: Bool;
                    if (cellIdx >= levelMap3.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot2: SpotFlags = levelMap3.fastSpots[cellIdx];
                        if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag3 = true; } else { flag3 = false; }
                    }
                    flag2 = !flag3;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                dh.all[i3].out = true;
            }
        }
        for (i4 in 0...(dh.elementsCount)) {
            var flag4: Bool;
            if (!dh.all[i4].out) {
                var item4: tool.CPoint = dh.all[i4].item;
                var cellX: Float = (this : Pitcher).cx + (this : Pitcher).xr;
                var centerY: Float = (this : Pitcher).cy + (this : Pitcher).yr - 0.020833333333333332 * (this : Pitcher).hei;
                var value8: Float = item4.cx + 0.5;
                var value9: Float = item4.cy + 0.5;
                flag4 = Math.sqrt((cellX - value8) * (cellX - value8) + (centerY - value9) * (centerY - value9)) < cast(inf.props.triggerDistance, Float);
            } else {
                flag4 = false;
            }
            if (flag4) {
                dh.all[i4].out = true;
            }
        }
        for (i5 in 0...(dh.elementsCount)) {
            var flag5: Bool;
            if (!dh.all[i5].out) {
                var item5: tool.CPoint = dh.all[i5].item;
                flag5 = !((this : Pitcher).cx < item5.cx && (this : Pitcher).dir == 1 || item5.cx < (this : Pitcher).cx && (this : Pitcher).dir == -1);
            } else {
                flag5 = false;
            }
            if (flag5) {
                dh.all[i5].out = true;
            }
        }
        for (i6 in 0...(dh.elementsCount)) {
            if (!dh.all[i6].out) {
                var all: tool.DecisionHelper.DecisionElement<tool.CPoint> = dh.all[i6];
                all.score += (hasPlant(dh.all[i6].item) ? 5.0 : 0.0);
            }
        }
        for (i7 in 0...(dh.elementsCount)) {
            if (!dh.all[i7].out) {
                var all2: tool.DecisionHelper.DecisionElement<tool.CPoint> = dh.all[i7];
                all2.score += (hasSpikerZone(dh.all[i7].item) ? 4.0 : 0.0);
            }
        }
        for (i8 in 0...(dh.elementsCount)) {
            if (!dh.all[i8].out) {
                var all3: tool.DecisionHelper.DecisionElement<tool.CPoint> = dh.all[i8];
                all3.score += ((this : Pitcher).getSpikedSatyrNearby(dh.all[i8].item) != null ? 3.0 : 0.0);
            }
        }
        for (i9 in 0...(dh.elementsCount)) {
            if (!dh.all[i9].out) {
                var all4: tool.DecisionHelper.DecisionElement<tool.CPoint> = dh.all[i9];
                all4.score += (hasSpikes(dh.all[i9].item) ? 2.0 : 0.0);
            }
        }
        for (i10 in 0...(dh.elementsCount)) {
            if (!dh.all[i10].out) {
                var rpItem = dh.all[i10].item;
                var all5: tool.DecisionHelper.DecisionElement<tool.CPoint> = dh.all[i10];
                all5.score += Math.random() * 3.0;
            }
        }
        for (i11 in 0...(dh.elementsCount)) {
            if (!dh.all[i11].out) {
                var item6: tool.CPoint = dh.all[i11].item;
                var cellX: Float = (this : Pitcher).cx + (this : Pitcher).xr;
                var centerY: Float = (this : Pitcher).cy + (this : Pitcher).yr - 0.020833333333333332 * (this : Pitcher).hei;
                var value12: Float = item6.cx + 0.5;
                var value13: Float = item6.cy + 0.5;
                var all6: tool.DecisionHelper.DecisionElement<tool.CPoint> = dh.all[i11];
                all6.score += Math.sqrt((cellX - value12) * (cellX - value12) + (centerY - value13) * (centerY - value13)) * 0.1;
            }
        }
        return dh.getBest();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("throw");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var dir3: Int;
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            dir3 = this.dir;
        } else {
            var cellX: Float = this.cx + this.xr;
            dir3 = ((aTarget.cx + aTarget.xr) * 24.0 < cellX * 24.0 ? -1 : 1);
        }
        var dir4: Int = (dir3 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir4) {
            this.onDirChange(dir4);
        }
        @:bypassAccessor this.dir = dir4;
        var throwingSpot: tool.CPoint = this.chooseThrowingSpot();
        if (throwingSpot == null) {
            throwingSpot = new tool.CPoint(this.cx + this.dir * 4, this.cy - 2);
        }
        var satyr: en.mob.SpikedSatyr = this.getSpikedSatyrNearby(throwingSpot);
        if (satyr != null) {
            satyr.turnBackAt(this);
        }
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.play("loadAtk", 99999, true);
        var x: Float = (throwingSpot.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0;
        var y: Float = (throwingSpot.cy + 1) * 24 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.ang = Math.atan2(y, x);
        var cellX: Float = this.cx + this.xr;
        var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var value4: Float = throwingSpot.cx + 0.5;
        var value5: Float = throwingSpot.cy + 0.5;
        var dist: Float = Math.sqrt((cellX - value4) * (cellX - value4) + (centerY - value5) * (centerY - value5));
        this.dis = dist * 24.0;
        this._level.fx.linePreview((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * 24.0, this.ang, this.dis, inf.charge, 16711680, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this._level.fx.playEnmAnim("fxLaurelAtk/fxLaurelAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, cast(inf.execAnimSpd, Float) * atk.getCastSpeed(), null);
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.play("atkIdle", 1, true);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnTouchEntity = (e) -> {
        var dir5: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        if (a.isSuccess() && e.life > 0 && !e.destroyed) {
            var dis: Float = this.dis;
            if (dis > 0.0) {
                dir5 = (this.dir >= 0 ? 1 : -1);
                if (e.onDirChange != null && e.dir != dir5) {
                    e.onDirChange(dir5);
                }
                @:bypassAccessor e.dir = dir5;
                e.cancelVelocities();
                var x: Int = this.cx + this.dir;
                var cy2: Int = this.cy;
                var xr: Float = 0.5 + 0.25 * this.dir;
                e.setPosCase(x, cy2, xr, 1.0);
                var propsStunTime: Float = cast(inf.props.stunTime, Float);
                e.setAffectS(8, propsStunTime);
                e.disableRepellingForS(cast(inf.props.stunTime, Float), null);
                this.lastThrownDir = this.dir;
                var bumpX: Float = Math.log(this.dis) * cast(inf.props.bump, Float) * Math.cos(this.ang);
                var bumpY: Float = Math.log(this.dis) * cast(inf.props.bump, Float) * Math.sin(this.ang);
                e.bump(bumpX, bumpY, null);
            }
        }
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("grabHardy");
        this.grabHardyAtk = super.createOldMobSkill(inf3);
        this.grabHardyAtk.addSurroundingCircle(inf3.radius);
        this.grabHardyAtk.canUse = function(): Bool {
        var dir6: Float;
        var dx: Float;
        var rpY2: Float;
        var value9: Bool;
        if (this.aTarget != null && this.aTarget.get_pf() == this.get_pf() && !(0.0 < this.getOldSkill("throw").coolDownF)) {
            var arg0ATarget: Entity = this.aTarget;
            var value10: Float;
            if (arg0ATarget == null) {
                value10 = 99999.0;
            } else {
                if (arg0ATarget == null) {
                    dir6 = 99999.0;
                } else {
                    dx = this.cx + this.xr - (arg0ATarget.cx + arg0ATarget.xr);
                    rpY2 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0ATarget.cy + arg0ATarget.yr - 0.020833333333333332 * arg0ATarget.hei);
                    dir6 = dx * dx + rpY2 * rpY2;
                }
                value10 = Math.sqrt(dir6);
            }
            value9 = value10 <= cast(this.getOldSkillInfos("throw").props.distance, Float);
        } else {
            value9 = false;
        }
        if (value9) {
            return false;
        }
        for (hardy in (cast this._level.entitiesByClass.get(55332) : Array<en.mob.ThrowableMushroom>)) {
            if (hardy.get_pf() == this.get_pf()) {
                return true;
            }
        }
        return false;
    };
        this.grabHardyAtk.dynOnChargeStart = function() {
        var flag: Bool;
        var targetX: Float;
        var dHardy = new tool.DecisionHelper<en.mob.ThrowableMushroom>((cast this._level.entitiesByClass.get(55332) : Array<en.mob.ThrowableMushroom>));
        for (i in 0...dHardy.elementsCount) {
            if (!dHardy.all[i].out) {
                var item2: en.mob.ThrowableMushroom = dHardy.all[i].item;
                flag = !(item2.life > 0 && !item2.destroyed);
            } else {
                flag = false;
            }
            if (flag) {
                dHardy.all[i].out = true;
            }
        }
        for (i2 in 0...dHardy.elementsCount) {
            if (!dHardy.all[i2].out && (dHardy.all[i2].item : en.mob.ThrowableMushroom).get_pf() != this.get_pf()) {
                dHardy.all[i2].out = true;
            }
        }
        for (i3 in 0...dHardy.elementsCount) {
            if (!dHardy.all[i3].out && (function(hardy: en.mob.ThrowableMushroom): Bool {
        for (otherLaurel in (cast this._level.entitiesByClass.get(33887) : Array<en.mob.Pitcher>)) {
            if (otherLaurel != this && otherLaurel.tHardy == hardy) {
                return true;
            }
        }
        return false;
        })(dHardy.all[i3].item)) {
                dHardy.all[i3].out = true;
            }
        }
        for (i4 in 0...dHardy.elementsCount) {
            if (!dHardy.all[i4].out) {
                var all: tool.DecisionHelper.DecisionElement<en.mob.ThrowableMushroom> = dHardy.all[i4];
                var score: Float = all.score;
                var item3: en.mob.ThrowableMushroom = dHardy.all[i4].item;
                var dist: Float;
                if (item3 == null) {
                    dist = 99999.0;
                } else {
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    targetX = (item3.cx + item3.xr) * 24.0;
                    var targetCenterY: Float = (item3.cy + item3.yr) * 24.0 - item3.hei * 0.5;
                    dist = Math.sqrt((xPx - targetX) * (xPx - targetX) + (centerY - targetCenterY) * (centerY - targetCenterY));
                }
                all.score = score + -dist;
            }
        }
        for (i5 in 0...dHardy.elementsCount) {
            if (!dHardy.all[i5].out) {
                var all2: tool.DecisionHelper.DecisionElement<en.mob.ThrowableMushroom> = dHardy.all[i5];
                all2.score += ((dHardy.all[i5].item : en.mob.ThrowableMushroom).cd.fastCheck.exists(2061500416) ? -10.0 : 0.0);
            }
        }
        for (i6 in 0...dHardy.elementsCount) {
            if (!dHardy.all[i6].out) {
                var rpEntry: en.mob.ThrowableMushroom = dHardy.all[i6].item;
                var all3: tool.DecisionHelper.DecisionElement<en.mob.ThrowableMushroom> = dHardy.all[i6];
                all3.score += Math.random();
            }
        }
        this.tHardy = dHardy.getBest();
        if (this.tHardy != null) {
            this.grabHardyAtk.playChargeSfx(null, null);
            var arg0THardy: en.mob.ThrowableMushroom = this.tHardy;
            var dir7: Int;
            if (arg0THardy == null) {
                dir7 = this.dir;
            } else {
                dir7 = ((this.cx + this.xr) * 24.0 > (arg0THardy.cx + arg0THardy.xr) * 24.0 ? -1 : 1);
            }
            var dir8: Int = (dir7 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir8) {
                this.onDirChange(dir8);
            }
            @:bypassAccessor this.dir = dir8;
            this.tHardy.laurelCalled(this);
            this._level.fx.wakeUp(this);
            this.move.goto(this.tHardy.cx, this.tHardy.cy);
        }
    };
        this.grabHardyAtk.dynOnCharging = function(_arg: Float) {
        var value15: Bool;
        if (this.tHardy != null) {
            var arg0THardy: en.mob.ThrowableMushroom = this.tHardy;
            value15 = !(arg0THardy.life > 0 && !arg0THardy.destroyed);
        } else {
            value15 = true;
        }
        if (!value15 && this.tHardy.get_pf() == this.get_pf() && this.tHardy.laurelCalling == this) {
            if (this.tHardy.affects[8].length <= 0) {
                if (this.tHardy.affects[23].length <= 0) {
                    if (this.tHardy.affects[15].length > 0) {
                        this.grabHardyAtk.interrupt();
                    }
                } else {
                    this.grabHardyAtk.interrupt();
                }
            } else {
                this.grabHardyAtk.interrupt();
            }
        } else {
            this.grabHardyAtk.interrupt();
        }
    };
        this.grabHardyAtk.dynOnChargeComplete = function(): Void { this.tHardy = null; };
        this.grabHardyAtk.dynOnInterrupt = function(_arg: Float) {
        var a: Bool = false;
        if (a) {
            this.tHardy = null;
        }
    };
        var tPoint_cy2: Array<Int> = ([] : Array<Int>);
        var tPoint_cx2: Array<Int> = ([] : Array<Int>);
        var rpUid = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        tPoint_cx2[0] = -1;
        tPoint_cy2[0] = -1;
        var tLocked = false;
        var inf4 = super.getOldSkillInfos("throwHardy");
        var tPoint_cx = tPoint_cx2;
        var tPoint_cy = tPoint_cy2;
        this.throwHardyAtk = super.createOldMobSkill(inf4);
        this.throwHardyAtk.addSurroundingCircle(inf4.radius);
        this.throwHardyAtk.interruptIfCannotUseAnymore = true;
        this.throwHardyAtk.canUse = function(): Bool {
        var levelMap3: LevelMap;
        var dir5: Int;
        var list2: Bool;
        var rpY2: LevelMap;
        var dir4: Int;
        var flag: Int;
        list2 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (list2 && this.aTarget != null) {
            return !this.aTarget.inSanctuaryRoom(this);
        }
        return false;
    };
        this.throwHardyAtk.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        tLocked = false;
        var aTargetCy: Int = this.aTarget.cy;
        var rpX3: Array<Int> = tPoint_cx;
        rpX3[0] = this.aTarget.cx;
        var rpY2: Array<Int> = tPoint_cy;
        rpY2[0] = aTargetCy;
        this.throwHardyAtk.playChargeSfx(null, null);
        return;
    };
        this.throwHardyAtk.dynOnCharging = function(value16: Float): Void {
            var tLocked2: Bool = tLocked;
            if (!tLocked2 && this.throwHardyAtk.getTouchingAreaFor(this.aTarget) != null) {
                var aTargetCy: Int = this.aTarget.cy;
                var rpX2: Array<Int> = tPoint_cx;
                rpX2[0] = this.aTarget.cx;
                var rpY3: Array<Int> = tPoint_cy;
                rpY3[0] = aTargetCy;
            }
        };
        this.throwHardyAtk.dynOnAnnounce = () -> {
        tLocked = true;
        var dir6: Int = (((tPoint_cx[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir6) {
            this.onDirChange(dir6);
        }
        @:bypassAccessor this.dir = dir6;
        return;
    };
        this.throwHardyAtk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        play.play("throwIdle", 1, true);
        this.throwHardyAtk.playReleaseSfx(null, null);
        return;
    };
        this.throwHardyAtk.dynOnChargeComplete = () -> {
        var g: en.gr.EnemyGrenadeHardy = new en.gr.EnemyGrenadeHardy(this, this.tHardy, this.aTarget, inf4);
        g.init();
        g.throwUsingFakePhysics(tPoint_cx[0], tPoint_cy[0]);
        g.traceFakePhysicsTrajectory(16712021);
        this.tHardy.startLaunch();
        this.tHardy = null;
        return;
    };
        this.throwHardyAtk.dynOnInterrupt = function(_arg: Float) {
        this.tHardy.finishedLaunchAt(this.cx, this.cy, false, this.aTarget);
        this.tHardy.setAffectS(8, 1.0);
        this.tHardy = null;
    };
        this.throwHardyAtk.dynNeedFacing = function(): Bool {
        var absDx: Float;
        var dir3: Float = this.aTarget.cy - this.cy;
        if ((dir3 < 0.0 ? -dir3 : dir3) >= 2.0) {
            var dx: Float = this.cx - this.aTarget.cx;
            absDx = (dx < 0.0 ? -dx : dx);
        } else {
            return false;
        }
        return absDx >= 2.0;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("throwRock");
        this.throwRockAtk = super.createOldMobSkill(inf2);
        this.throwRockAtk.addFrontRect(inf2.radius, 3.0, inf2.props.triggerDistance, null, null);
        this.throwRockAtk.canUse = function(): Bool {
        var levelMap: LevelMap;
        var levelMap: LevelMap;
        var rpY3: LevelMap;
        var arg0Cx: Int;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var groundYr: Float;
        var list2: Bool;
        var levelMap4: LevelMap;
        var flag: Int;
        var n3: Int;
        list2 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        return list2 && this.aTarget != null;
    };
        this.throwRockAtk.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        play.play("loadAtkC", 99999, true);
        this.throwRockAtk.playChargeSfx(null, null);
        return;
    };
        this.throwRockAtk.dynOnAnnounce = () -> {
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        this._level.fx.linePreview((this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, ang, 24.0 * cast(inf2.props.distance, Float), 0.6, 12947475, null);
        return;
    };
        this.throwRockAtk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play.play("atkCLoadIdle", 1, true);
        this.throwRockAtk.playReleaseSfx(null, null);
        this._level.fx.playEnmAnim("fxLaurelAtkC/fxLaurelAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, cast(inf2.execAnimSpd, Float) * this.throwRockAtk.getCastSpeed(), null);
        this._level.fx.groundStones((this.cx + this.xr) * 24.0 - this.dir * 24, (this.cy + this.yr) * 24.0, null, 0.5);
        return;
    };
        this.throwRockAtk.dynOnChargeComplete = () -> {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        var dir: Int = this.dir;
        var ang: Float = (dir == 1 ? -cast(inf2.props.ang, Float) : 3.14 + cast(inf2.props.ang, Float));
        var b: en.bu.ThrownRock = new en.bu.ThrownRock(this, atk, ang, cast(inf2.props.speed, Float));
        b.init();
        b.setPosPixel((this.cx + this.xr) * 24.0 + this.dir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var bSpr: HSprite = b.spr;

                bSpr.set(null, this.rockSprite.group.id);
        var value17: Null<Float> = 2.0;
        if (value17 == null) {
            value17 = 1.0;
        }
        b.removeAllLights(true);
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(16758801, 1.2 * cast(value17, Float), 5.0 * rand, 0.35);
        b.enableDefaultGravity(null);
        b.maxDist = cast(inf2.props.distance, Float) * 24.0;
        b.tail = en.BulletTail.Line(16758801, 0.4, null);
        b.isHeavy = true;
        b.onBulletHit = function(inf: Entity, atk: tool.atk.AttackData): Void {
            this._level.fx.dirtExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24.0, 6507316, 6451334);
            if (atk.isSuccess()) {
                inf.bump(this.dir * cast(inf2.props.bump, Float), 0.0, null);
                inf.setAffectS(8, cast(inf2.props.duration, Float));
            }
        };
        return;
    };
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 23) {
            if (isActive) {
                super.interruptSkills();
                this.tHardy = null;
            } else {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function onDie(): Void {
        if (this.tHardy != null) {
            this.tHardy.finishedLaunchAt(this.tHardy.cx, this.tHardy.cy, false, null);
        }
        super.onDie();
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.hardyShield != null) {
            var hardyShield: HSprite = this.hardyShield;
            if (hardyShield != null && hardyShield.parent != null) {
                hardyShield.parent.removeChild(hardyShield);
            }
        }
        this.hardyShield = null;
    }

    public function updateHardyLaunch(forced: Bool = false): Void {
        if (this.hardyShield == null) {
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "hardyShield", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.hardyShield = hSprite;
            this.hardyShield.set_visible(false);
            this._level.scroller.addChildAt(this.hardyShield, this.curLayer);
        }
        this.hardyShield.set_visible(this.tHardy != null && this.tHardy.inHand);
        if (this.hardyShield.visible) {
            this.updateHandSprite(this.hardyShield);
        }
    }

    public function updateRockLaunch(forced: Bool = false): Void {
        if (this.rockSprite == null) {
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "groundPart0", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.rockSprite = hSprite;
            this.rockSprite.set_visible(false);
            this._level.scroller.addChildAt(this.rockSprite, this.curLayer);
        }
        if (!(0.0 < this.throwRockAtk.chargeF) && !forced) {
            this.rockSprite.set_visible(false);
            return;
        }
        this.updateHandSprite(this.rockSprite);
    }

    public function updateHandSprite(handSprite: HSprite): Void {
        if (this.get_handTracks() != null) {
            this.px = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
            this.py = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
            var x: Float = this.px + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
            var y: Float = this.py + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
            handSprite.x = x;
            handSprite.y = y;
        }
    }

    public override function get_shootX(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootX();
        }
        var px: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return px + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public override function get_shootY(): Float {
        if (this.get_handTracks() == null) {
            return super.get_shootY();
        }
        var py: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return py + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            var oldSkill: OldSkill = super.getOldSkill("grabHardy");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "grabHardy";
            }
            if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) == null) {
                return false;
            }
            if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) == null) {
                return false;
            }
            if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) == (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))) {
                return true;
            }
            return (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)).isConnected(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy));
        }
        return true;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.grabHardyAtk.chargeF > 0.0 && e == this.tHardy) {
            this.grabHardyAtk.interrupt();
            this.tHardy.prepareForLaunch();
            this.throwHardyAtk.prepare(null);
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float> = ((this.life > 0 && this.aTarget != null && this.aTarget.life > 0 && this.aTarget.get_pf() == super.get_pf() && this.oldSkills != null && super.getOldSkill("throw") != null && !(0.0 < super.getOldSkill("throw").coolDownF) || this.grabHardyAtk != null && this.grabHardyAtk.chargeF > 0.0) && this.oldSkills != null ? super.getOldSkillInfos("throw").props.speed : 1.0);
        return moveSpeedMul * cast(speed, Float);
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
            this.move.goto(this.nemesisTarget.cx, this.cy);
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var belowCy: Int;
                    belowCy = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (!flag && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                flag2 = false;
            } else {
                var aTarget: Entity;
                aTarget = this.aTarget;
                if (aTarget._level != null) {
                    var levelMap4: LevelMap;
                    if (aTarget._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = aTarget._level.map;
                    }
                    if (levelMap4 != null) {
                        var levelMap5: LevelMap;
                        if (aTarget._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = aTarget._level.map;
                        }
                        var cx3: Int;
                        cx3 = aTarget.cx;
                        var belowATargetCy: Int;
                        belowATargetCy = aTarget.cy + 1;
                        var levelMap6: LevelMap;
                        var cx4: Int;
                        var cy2: Int;
                        if ((levelMap5.hasColl(cx3, belowATargetCy)) && aTarget.yr >= (aTarget._level == null ? null : aTarget._level.map).getGroundYr(aTarget.cx, aTarget.cy, aTarget.xr, aTarget.yr) && aTarget.dy == 0.0) {
                            flag2 = true;
                        } else {
                            if (!aTarget.ignoreSlopes && Math.abs(aTarget.dy) < 0.1) {
                                if (aTarget._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = aTarget._level.map;
                                }
                                cx4 = aTarget.cx;
                                cy2 = aTarget.cy;
                                flag2 = cx4 >= 0 && cx4 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx4 + cy2 * levelMap6.wid] & 512 != 0;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            }
            if (flag2 && (!this.move.hasTarget() || super.canUpdateMove()) && !(0.0 < super.getOldSkill("throw").coolDownF) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.updateHardyLaunch();
        this.updateRockLaunch();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Pitcher.__eclids;
    }
}

class NunchuckPitcher extends en.mob.Pitcher {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Pitcher.NunchuckPitcher {
        var e: en.mob.Pitcher.NunchuckPitcher = new en.mob.Pitcher.NunchuckPitcher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
        this.hide(0.4);
        super.lockAiS(99999.0);
        super.setAffectS(5, 99999.0);
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
    }

    @:generated public static var __eclids: Array<Int> = [54329, 33887, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.get_anim().play("land", null, null).stopOnLastFrame();
        var spr: HSprite = this.spr;
        spr.y += 30.0;
        this.visible = true;
    }

    public override function spriteUpdate(): Void {
        if (this.hidden) {
            return;
        }
        super.spriteUpdate();
    }

    public function forceReveal(): Void {
        this.reveal();
    }

    public override function reveal(): Void {
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer: Entity = this.revealer;
            var dir: Int = (revealer == null ? this.dir : ((revealer.cx + revealer.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            super.addThreat(this.revealer, 100.0);
        }
        super.lockAiS(this.revealDurationS);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("risingImmunity", this.revealDurationS * 0.75 * this.cd.baseFps, false);
        var play: AnimManager = this.spr.get_anim().play("rise", null, null);
        var speed: Float = 0.6 + Math.random() * 0.09999999999999998;
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = speed;
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_rising, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        return false;
    }

    public override function hide(revealDurationS: Float): Void {
        this.hidden = true;
        super.disableRepellingForS(99999.0, true);
        this.revealDurationS = revealDurationS;
    }

    public function onCineEnd(): Void {
        this.grabHardyAtk.prepare(null);
        super.unlockAi();
        super.removeAllAffects(5);
    }

    public override function dropLoot(): Void {
        super.dropLoot();
        var user:User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        if (!user.itemMeta.hasRevealedItem("NunchuckPan")) {
            this._level.game.user.itemMeta.unlockItem("NunchuckPan");
            var r:String = Cdb.getBlueprintRarity("NunchuckPan");
            this._level.game.log.blueprint("NunchuckPan", r, true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
            var i:tool.InventItem = tool.InventItem.fromItem("NunchuckPan", this._level.map.lootLevel);
            var lootGen:level.LootGen = new level.LootGen(this._level.game.user, [this._level.map], this._level.map.seed, this._level.game.data.tierDistribution, this._level.game.hero, false, true);
            lootGen.finalizeItem(i, null, (null : Null<Bool>), null, null);
            var e:en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.lastStablePt.cx, this.lastStablePt.cy, i, true, false);
            e.init();
            e.onDropAsLoot();
            e.dx = 0.15 * this._level.game.hero.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Pitcher.NunchuckPitcher.__eclids;
    }
}
