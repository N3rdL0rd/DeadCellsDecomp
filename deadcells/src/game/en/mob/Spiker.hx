// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Spiker extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spiker {
        var e: en.mob.Spiker = new en.mob.Spiker(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [43653, 32068, 38538];

    @:s public var left: Int;
    @:s public var right: Int;
    @:s public var tcy: Int;
    public var skewTimer: Float;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var squash: Float;
    @:s public var spikePt: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spiker", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 19.200000000000003;
        super.setAffectResist(8, 1.0);
        super.setAffectResist(9, 1.0);
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.onScreenPadding = 550;
        this.spikePt = new tool.CPoint(0, 0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.spikes = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var lib: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");
        super.initSprite(lib, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.mushroom_n));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var glowInnerColor: Null<Int> = this.infos.glowInnerColor;
        super.setGlowColor(cast(glowInnerColor, Int), this.infos.glowOuterColor, null, null);
        super.createLight(cast(this.infos.glowInnerColor, Int), cast 2, cast 8, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.spikes) {
            var eE: HSprite = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.spikes = null;
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public function willSpikeAtPoint(pt: tool.CPoint): Bool {
        var oldSkill: OldSkill = super.getOldSkill("spikes");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spikes";
        }
        return Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0 && pt.cy == this.tcy && pt.cx >= this.left && pt.cy <= this.right;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccDist: Int = 7;
        var inf: Data.Mob_skill = super.getOldSkillInfos("spikes");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = (e) -> {
        var dist: Float;
        var this2: Float;
        var fn: ((Int, Int) -> Bool);
        if (this._level.game.hasCinematic()) {
            return false;
        }
        var diffLayer: Int = this.diffLayer;
        var flag: Bool;
        if (diffLayer >= 1) {
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    this2 = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - rpHalf * this.hei - (e.cy + e.yr - rpHalf * e.hei);
                    distSq = this2 * this2 + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (!(ccDist < dist)) {
                var tr0_var361_2: Bool;
                tr0_var361_2 = this.sightCheck(e);
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        if (e.distToGroundCase() > 3.0) {
            return false;
        }
        var levelMap: LevelMap = this.getLevelMap();
        var this_Cx: Int = e.cx;
        var levelMap2: LevelMap = this.getLevelMap();
        var groundY: Int = levelMap2.getGroundY(e.cx, e.cy);
        var pf: Platform = levelMap.platformGrid[this_Cx + groundY * levelMap.wid];
        if (pf == null) {
            return false;
        }
        return pf.wid >= 3;
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = () -> {
        var n5: LevelMap;
        var levelMap4: LevelMap;
        this.skewTimer = 0.0;
        var baseX = this.diffLayer == 0 ? this.aTarget.cx : this.cx;
            var baseY = this.diffLayer == 0 ? this.aTarget.cy : this.cy;
            this.tcy = this.getLevelMap().getGroundY(baseX, baseY);
        this.left = baseX;
        while (true) {
            var diff: Float = this.left - baseX;
            var absDiff: Float = (diff < 0.0 ? -diff : diff);
            var propsDistance: Float = cast(inf.props.distance, Float);
            var hasColl: Bool;
            if (propsDistance >= absDiff) {
                n5 = this.getLevelMap();
                var n11: Int = this.left - 1;
                var n6: Int = this.tcy + 1;
                hasColl = n5.hasColl(n11, n6);
            } else {
                hasColl = false;
            }
            var flag3: Bool;
            if (hasColl) {
                levelMap4 = this.getLevelMap();
                var n12: Int = this.left - 1;
                var tcy2: Int = this.tcy;
                flag3 = !(levelMap4.hasColl(n12, tcy2));
            } else {
                flag3 = false;
            }
            if (!flag3) {
                break;
            }
            var this3: en.mob.Spiker = this;
            this3.left--;
        }
        this.right = baseX;
        while (true) {
            var diff: Float = this.right - baseX;
            var absDiff: Float = (diff < 0.0 ? -diff : diff);
            var propsDistance2: Float = cast(inf.props.distance, Float);
            var hasColl2: Bool = propsDistance2 >= absDiff && this.getLevelMap().hasColl(this.right + 1, this.tcy + 1);
            if (!(hasColl2 && !(this.getLevelMap().hasColl(this.right + 1, this.tcy)))) {
                break;
            }
            var this4: en.mob.Spiker = this;
            this4.right++;
        }
        atk.playChargeSfx(null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.left * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.right + 1) * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var arg0Cd: tool.Cooldown = this.cd;
        var value2: Float = 0.06 * this.cd.baseFps;
        var value: Bool;
        if (arg0Cd.has("landFx")) {
            value = true;
        } else {
            arg0Cd.setF("landFx", value2, false);
            value = false;
        }
        if (!value) {
            var n3: Int = this.right + 1;
            for (tcx in this.left...n3) {
                var levelMap7: LevelMap = this.getLevelMap();
                var n10: Int = this.tcy + 1;
                if (levelMap7.hasColl(tcx, n10)) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, (this.tcy + 1) * 24, r);
                }
            }
        }
    };
        atk.dynOnChargeComplete = () -> {
        var levelMap3: LevelMap;
        var this2: en.mob.Spiker;
        var tcy2: Int;
        var group: LibGroup;
        var tcy3: Int;
        this.skewTimer = 0.0;
        this.squash = 1.0;

        for (tcx in this.left...this.right + 1) {
            levelMap3 = this.getLevelMap();
            this2 = this;
            tcy2 = this2.tcy;

            if (levelMap3.hasColl(tcx, tcy2 + 1)) {
                var n: Int = 3 + Std.random(2);
                for (i in 0...n) {
                    var eName: String = "mushroomSpike";
                    var e: HSprite = null;
                    var assetsGameElements: SpriteLib = Assets.gameElements;
                    var rpRandom:Int->Int = null;
                        var rpFrame = 0;
                        if (eName == null || rpFrame < 0 || !assetsGameElements.groups.exists(eName) || (assetsGameElements.groups.get(eName) : LibGroup).frames.length <= rpFrame) {
                        throw "Unknown group " + eName;
                    }
                    var currentGroup: LibGroup;
                    if (eName == null) {
                        currentGroup = assetsGameElements.currentGroup;
                    } else {
                        currentGroup = assetsGameElements.groups.get(eName);
                    }
                    var eFrame: Int = (rpRandom == null ? Std.random : rpRandom)(currentGroup.frames.length);
                    var flag5: Bool;
                    if (Main.ME == null || Main.ME.options.noBlood != false) {
                            var lib = Assets.gameElements;
                            var id = eName + "_noblood";
                            if (id == null || eFrame < 0 || !lib.groups.exists(id)) {
                                flag5 = false;
                            } else {
                                group = lib.groups.get(id);
                                flag5 = group.frames.length > eFrame && group.frames[eFrame] != null;
                            }
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                        e = Assets.gameElements.h_get(eName + "_noblood", eFrame);
                    } else {
                        e = Assets.gameElements.h_get(eName, eFrame);
                    }
                    var ePivot3: SpritePivot = e.pivot;
                    ePivot3.centerFactorX = 0.05;
                    ePivot3.centerFactorY = 0.5;
                    ePivot3.usingFactor = true;
                    ePivot3.isUndefined = false;
                    var this5: en.mob.Spiker = this;
                    var level2: pr.Level = this5._level;
                    level2.scroller.addChildAt(e, Const.DP_ROOM_FRONT);
                    e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
                    var this6: en.mob.Spiker = this;
                    tcy3 = this6.tcy;
                    var y: Float = (tcy3 + 1) * 24;
                    e.y = y;
                    var rpRot = -1.57 + Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                    e.rotation = rpRot;
                    var s: Float = 0.5 + Math.random() * 0.5;
                    var scaleX: Float = s * 1.5;
                    e.scaleX = scaleX;
                    e.scaleY = scaleX;
                    this.spikes.push({ e: e, s: s, t: -0.2 + Math.random() * 0.2 });
                }
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        a.addTag(9);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e.cx >= this.left && e.cx <= this.right && (e.cy == this.tcy || e.cy == this.tcy - 1 && e.yr >= 0.33)) {
                tool.atk.AttackUtils.hit(a, e);
            }
        }
        atk.playReleaseSfx(null, null);
        return;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dir = 1;
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite = e.e;
                eE.scaleX += ((e.s - e.e.scaleX) * 0.15);
                var eE2: HSprite = e.e;
                eE2.scaleY += ((e.s - e.e.scaleY) * 0.15);
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite = e.e;
                    eE3.scaleX += (e.s * 1.5 - e.e.scaleX) * 0.1;
                    var eE4: HSprite = e.e;
                    eE4.scaleY += (e.s * 1.5 - e.e.scaleY) * 0.1;
                } else {
                    var eE5: HSprite = e.e;
                    eE5.scaleX += ((0.0 - e.e.scaleX) * 0.25);
                    var eE6: HSprite = e.e;
                    eE6.scaleY += ((0.0 - e.e.scaleY) * 0.25);
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.spikes.remove(e);
                    }
                }
            }
        }
        if (super.hasSkillCharging()) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            var r: Float;
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var value: Float = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            }
            this.skewTimer += super.get_tmod() * (0.1 + 0.3 * r);
            var spr2: HSprite = this.spr;
            var scaleX: Float = 1.0 + (0.1 - 0.05 * r) * Math.sin(this.skewTimer);
            spr2.scaleX = scaleX;
            var spr3: HSprite = this.spr;
            spr3.scaleY = 1.0 / this.spr.scaleX;
        }
        if (this.squash > 0.0) {
            this.skewTimer += super.get_tmod() * 0.5;
            var spr4: HSprite = this.spr;
            var scaleX2: Float = 1.0 + this.squash * 0.5 * Math.sin(this.skewTimer);
            spr4.scaleX = scaleX2;
            var spr5: HSprite = this.spr;
            spr5.scaleY = 1.0 / this.spr.scaleX;
            this.squash *= Math.pow(0.96, super.get_tmod());
            if (this.squash <= 0.03) {
                this.squash = 0.0;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spiker.__eclids;
    }
}
