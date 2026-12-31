// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Buer extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Buer {
        var e: en.mob.Buer = new en.mob.Buer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [12297, 32068, 38538];

    public var backFx: HSprite;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var trailPointId: Int = 0;
    public var touchedByFire: Array<Entity>;
    public var fireBuildUp: haxe.ds.ObjectMap<Dynamic,Int>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Buer", dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 30.0;
        this.pfEndMinDist = 2;
        this.frict = 0.85;
    }

    public override function init(): Void {
        super.init();
        this.touchedByFire = ([] : Array<Entity>);
        this.fireBuildUp = new haxe.ds.ObjectMap<Dynamic,Int>();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/buer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/buer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("Atk", 4, null, function(): Bool {
        if (!this.cd.fastCheck.exists(1700790272)) {
            return this.cd.fastCheck.exists(1702887424);
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("Load", 3, null, () -> this.hasSkillCharging());
        this.spr.get_anim().registerStateAnim("Stun", 2, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("Walk", 0, null, null);
        var fxBuer: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxBuer);
        if (fxBuer != null) {
            this.backFx = new HSprite(fxBuer, "fxBuerIdle");
            var backFxPivot: SpritePivot = this.backFx.pivot;
            backFxPivot.centerFactorX = 0.5;
            backFxPivot.centerFactorY = 0.5;
            backFxPivot.usingFactor = true;
            backFxPivot.isUndefined = false;
            this.backFx.alpha = 0.5;
            this._level.scroller.addChildAt(this.backFx, Const.DP_ROOM_BACK_FX);
        }
        this.backFx.get_anim().registerStateAnim("fxBuerAtk", 4, null, function(): Bool {
        if (!this.cd.fastCheck.exists(1700790272)) {
            return this.cd.fastCheck.exists(1702887424);
        }
        return true;
    });
        this.backFx.get_anim().registerStateAnim("fxBuerLoad", 3, null, () -> this.hasSkillCharging());
        this.backFx.get_anim().registerStateAnim("fxBuerWalk", 1, null, () -> this.isWalking());
        this.backFx.get_anim().registerStateAnim("fxBuerIdle", 0, null, () -> this.affects[8].length <= 0);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.backFx != null) {
            var backFx: HSprite = this.backFx;
            if (backFx != null && backFx.parent != null) {
                backFx.parent.removeChild(backFx);
            }
            this.backFx = null;
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("superRush");
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            atk.addFrontRect(cast(inf.props.distance, Float), 4.0, null, null, null);
            atk.canUse = () -> {
            if (this.get_pf() != null && this.get_mvWalk().curJump == null) {
                return Math.random() < cast(inf.props.chance, Float);
            }
            return false;
        };
            atk.dynOnChargeStart = function(): Void { atk.playChargeSfx(null, null); };
            atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
            atk.dynOnChargeComplete = () -> {
            atk.playReleaseSfx(null, null);
            this.bump(this.dir * 0.2, -0.1, null);
            this.cd._setF(1702887424, cast(inf.props.duration, Float) * this.cd.baseFps, false);
            var propsDuration: Null<Float> = inf.props.duration;
            var n: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
            this.setAffectS(96, cast(propsDuration, Float), n, null);
            return;
        };
        }
        {
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos("rush");
            var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            atk1.addFrontRect(cast(inf1.props.distance, Float), 4.0, null, null, null);
            atk1.canUse = () -> this.get_pf() != null && this.aTarget != null && this.aTarget.get_pf() == this.get_pf() && this.get_mvWalk().curJump == null;
            atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
            atk1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
            atk1.dynOnChargeComplete = () -> {
            atk1.playReleaseSfx(null, null);
            this.bump(this.dir * 0.2, -0.1, null);
            this.cd._setF(1700790272, cast(inf1.props.duration, Float) * this.cd.baseFps, false);
            return;
        };
            this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
            this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
            this.teleJump.setTeleJumpData(this.jumpData);
            this.teleJump.listAlikes = () -> ([] : Array<Entity>);
            this.teleJump.chooseDestination = this.findJumpDestination;
            this.teleJump.chargeAnimSequence = () -> {};
            this.teleJump.onJumpEndCallback = function() {
            this.removeAllAffects(64);
            this.dx = this.dir * this.teleJump.jumpData.jumpSpeed * 2.0;
        };
            this.teleJump.dynOnExecute = function(ratio: Float) {
            var currentSpeed: Float = Math.abs(this.dx);
            this.teleJump.defaultOnExecute(ratio);
            this.teleJump.jumpData.jumpSpeed = currentSpeed * 0.15;
        };
        }
    }

    public override function fixedUpdate(): Void {
        this.touchedByFire = ([] : Array<Entity>);
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        this.bumpFrict = (flag ? 0.82 : 0.92);
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.cd.fastCheck.exists(1700790272)) {
            this.rushUpdate(false);
        } else {
            if (this.cd.fastCheck.exists(1702887424)) {
                this.rushUpdate(true);
            }
        }
        var sRushInf: Rows.MobSkillRow = super.getOldSkillInfos("superRush");
        var e: { function hasNext(): Bool; function next(): Entity; } = this.fireBuildUp.keys();
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var n2: Int;
            n2 = -1;
            var n3: Int = -1;
            for (item in this.touchedByFire) {
                n3++;
                if (item == e1) {
                    n2 = n3;
                    break;
                }
            }
            if (n2 >= 0) {
                var n4: Int = cast(this.fireBuildUp.get(e1), Int) + 1;
                this.fireBuildUp.set(e1, n4);
                var get2: Int = cast(this.fireBuildUp.get(e1), Int);
                if (cast(sRushInf.props.count, Int) < get2) {
                    if (e1.affects[88].length <= 0) {
                        var scaleMobValueToTier: Float;
                        scaleMobValueToTier = Const.scaleMobValueToTier(sRushInf.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                        e1.setAffectS(88, 2.0, scaleMobValueToTier, null);
                    }
                }
            } else {
                this.fireBuildUp.remove(e1);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.cd.fastCheck.exists(1702887424)) {
            this._level.fx.frontShield(this, this.radius, 10522555);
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
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            if (flag) {
                var inf: Rows.MobSkillRow;
                inf = super.getOldSkillInfos("superRush");
                this._level.fx.buerFireTrail((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast(inf.props.duration2, Float), true);
            }
        }
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        if (this.backFx == null) {
            return;
        }
        var backFx2: HSprite = this.backFx;
        backFx2.x = this.spr.x;
        var backFx3: HSprite = this.backFx;
        backFx3.y = this.spr.y;
        var backFx4: HSprite = this.backFx;
        backFx4.scaleX = this.spr.scaleX;
        var backFx5: HSprite = this.backFx;
        backFx5.scaleY = this.spr.scaleY;
        this.backFx.set_visible(this.spr.visible);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8) {
            if (isActive) {
                this.backFx.get_anim().play("fxBuerStun", null, null);
            } else {
                this.backFx.get_anim().stopWithStateAnims();
            }
        }
    }

    public function rushUpdate(sRush: Bool): Void {
        var flag: Bool;
        if (!super.moveBlocked() && !super.isUnconscious() && this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var dir2: Int = this.dir;
            var dir: Int = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir2 != dir) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var value: Float;
                value = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
                flag = (value < 0.0 ? -value : value) > 20.0;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
            if (this.cd.fastCheck.exists(1700790272)) {
                this.stopRush(false, null);
            } else {
                if (this.cd.fastCheck.exists(1702887424)) {
                    this.stopSRush(false, null);
                }
            }
            return;
        }
        var inf: Rows.MobSkillRow = (sRush ? super.getOldSkillInfos("superRush") : super.getOldSkillInfos("rush"));
        var flag2: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag2 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        if ((flag2 || this.cd.fastCheck.exists(39845888)) && !this.cd.fastCheck.exists(73400320)) {
            this.dx += this.dir * cast(inf.props.speed, Float);
        }
        var flag3: Bool;
        if (super.get_pf() != null) {
            var dir3: Int = this.dir;
            var value2: Float;
            if (super.get_pf() == null) {
                value2 = 0.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr;
                var left: Int;
                if (dir3 == -1) {
                    left = super.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = super.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value4: Float;
                value4 = value3 - left;
                value2 = (value4 < 0.0 ? -value4 : value4);
            }
            flag3 = value2 <= 1.5;
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3) {
            var pf2: Platform = super.get_pf();
            if (this.dir == -1) {
                var lMap2: LevelMap;
                lMap2 = pf2.lMap;
                var n2: Int;
                n2 = pf2.left - 1;
                var walkY2: Int;
                walkY2 = pf2.walkY;
                if (!(lMap2.hasColl(n2, walkY2))) {
                    var lMap3: LevelMap;
                    lMap3 = pf2.lMap;
                    var n3: Int;
                    n3 = pf2.left - 1;
                    var n4: Int;
                    n4 = pf2.walkY + 1;
                    flag4 = !(lMap3.hasColl(n3, n4));
                } else {
                    flag4 = false;
                }
            } else {
                var lMap4: LevelMap;
                lMap4 = pf2.lMap;
                var n5: Int;
                n5 = pf2.left + pf2.wid - 1 + 1;
                var walkY3: Int;
                walkY3 = pf2.walkY;
                if (!(lMap4.hasColl(n5, walkY3))) {
                    var lMap5: LevelMap;
                    lMap5 = pf2.lMap;
                    var n6: Int;
                    n6 = pf2.left + pf2.wid - 1 + 1;
                    var n7: Int;
                    n7 = pf2.walkY + 1;
                    flag4 = !(lMap5.hasColl(n6, n7));
                } else {
                    flag4 = false;
                }
            }
        } else {
            flag4 = false;
        }
        if (flag4) {
            if (sRush) {
                if (!this.cd._hasSetF(1704984576, 0.5 * this.cd.baseFps, false)) {
                    this.teleJump.prepare(null);
                }
            } else {
                this.stopRush(true, null);
            }
        }
        if (this.affects[23].length <= 0) {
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
                var flag5: Bool;
                if (e1.canBeHitBy(this)) {
                    var value5: Float;
                    if (e1 == null) {
                        value5 = 99999.0;
                    } else {
                        var value6: Float;
                        value6 = (this.cx + this.xr) * 24.0;
                        var value7: Float;
                        value7 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var value8: Float;
                        value8 = (e1.cx + e1.xr) * 24.0;
                        var value9: Float;
                        value9 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        value5 = Math.sqrt((value6 - value8) * (value6 - value8) + (value7 - value9) * (value7 - value9));
                    }
                    flag5 = value5 <= this.radius + e1.radius;
                } else {
                    flag5 = false;
                }
                if (flag5 && !this.cd.fastCheck.exists(1707081728 | (e1.__uid & 2097151))) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var dir4: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        e1.bump(dir4 * cast(inf.props.bump, Float), 0.0, null);
                    }
                    if (a.hitResult != HitResult.Miss && !Std.is(e1, en.PerfectDodgeCollision)) {
                        if (sRush) {
                            this.stopSRush(true, -this.dir);
                        } else {
                            this.stopRush(true, -this.dir);
                        }
                        break;
                    }
                }
            }
        }
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked() && !this.cd.fastCheck.exists(1700790272) && !this.cd.fastCheck.exists(1702887424)) {
            return this.cd.fastCheck.exists(73400320);
        }
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "rushing":
                this.stopRush(true, null);
            case "sRushing":
                this.stopSRush(true, null);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(1700790272)) {
            this.stopRush(true, -this.dir);
        } else {
            if (this.cd.fastCheck.exists(1702887424)) {
                this.stopSRush(true, -this.dir);
            }
        }
    }

    public function stopRush(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1700790272);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("rush");
        if (bumpDir != 0) {
            this._level.viewport.shakeS(0.8, 0.4, 0.5);
            super.bump(cast(bumpDir, Int) * 0.3, -0.25, null);
        }
        super.lockAiS(inf.lockAiAfter);
        super.setAffectS(63, 2.0);
        if (turnBack) {
            var self = this;
            var dir: Int = (self.dir * -1 >= 0 ? 1 : -1);
            if (self.onDirChange != null && self.dir != dir) {
                self.onDirChange(dir);
            }
            @:bypassAccessor self.dir = dir;
        }
        this.trailPointId = 0;
    }

    public function stopSRush(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1702887424);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("superRush");
        if (bumpDir != 0) {
            this._level.viewport.shakeS(0.9, 0.6, 0.5);
            super.bump(cast(bumpDir, Int) * 0.9, -1.0, null);
        }
        super.lockAiS(inf.lockAiAfter);
        super.setAffectS(63, 3.0);
        if (turnBack) {
            var self = this;
            var dir: Int = (self.dir * -1 >= 0 ? 1 : -1);
            if (self.onDirChange != null && self.dir != dir) {
                self.onDirChange(dir);
            }
            @:bypassAccessor self.dir = dir;
        }
        if (this.affects[96].length > 0) {
            super.removeAffects(super.getAffect(96, null));
        }
    }

    public function findJumpDestination(): { var x: Int; var y: Int; } {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleportJump");
        var startCx: Int = Std.int(this.cx + this.dir * cast(inf.props.x, Float));
        var endCx: Int = Std.int(this.cx + this.dir * cast(inf.props.distance, Float));
        var startCy: Int = Std.int(this.cy - (cast(inf.props.max, Int) : Int));
        var endCy: Int = Std.int(this.cy + cast(inf.props.y, Float));
        var curCx: Int = startCx;
        var curCy: Int = startCy;
        while (true) {
            var value: Float = curCx - startCx;
            if (!(Math.abs(value) < Math.abs(endCx - startCx))) {
                break;
            }
            while (curCy < endCy) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap.platformGrid[curCx + curCy * levelMap.wid] != null) {
                    return { x: curCx, y: curCy };
                }
                curCy++;
            }
            curCy = startCy;
            curCx += this.dir;
        }
        return null;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Buer.__eclids;
    }
}
