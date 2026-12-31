// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class Hooker extends en.Mob {
    public static var __eclids: Array<Int> = [6722, 32068, 38538];

    public var chain: tool.HookChain;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Hooker", dmgTier, lifeTier);
        this.radius = 24.0;
        this.hei = 72.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Hooker {
        var e: en.mob.Hooker = new en.mob.Hooker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/hooker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/hooker_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var flag: Bool;
        var flag2: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var arg0Cx: Int = this.cx;
            var n: Int = this.cy + 1;
            if (!(levelMap.hasColl(arg0Cx, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !flag2;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var arg0Cx: Int = this.cx;
            var n: Int = this.cy + 1;
            if (!(levelMap.hasColl(arg0Cx, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        {
            var anim: AnimManager = this.spr.get_anim();
            var value = ["land"];
            var list: Array<String> = ["idle", "run"];
            for (item in value) {
                for (item2 in list) {
                    anim.registerTransition(item, item2, "rise", 1.0, false, null);
                }
            }
        }
        {
            var anim2: AnimManager = this.spr.get_anim();
            var value2 = ["hookBack"];
            var list2: Array<String> = ["idle", "walk"];
            for (item3 in value2) {
                for (item4 in list2) {
                    anim2.registerTransition(item3, item4, "hookBackIdle", 1.0, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "kickLoad", "idleKickLoad", null, null, null);
        this.chain = new tool.HookChain(this, "smallChain", "hookArrow", (cast(super.getOldSkillInfos("hook").props.distance, Float) + 1.0) * 24.0, () -> pr.Level.inlineL41(this._level.entitiesByClass, 60929));
        this.chain.colorize(12160165);
        this.chain.hookRadius = (this.diffLayer >= 1 ? 20.0 : 5.0);
        this.chain.enableOnionTrail = true;
        super.setGlowColor(13521910, null, null, this.chain.grappling);
    }

    public override function dispose(): Void {
        super.dispose();
        this.chain.destroyed = true;
        this.chain = null;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 42.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("heavy");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 38, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 24.0, inf.charge, 14557492);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
        };
        atk.dynOnExecute = (power: Float) -> {
        this._level.fx.playEnmAnim("fxHookerExport/fxHookAtk", (this.cx + this.xr) * 24.0 + this.dir * 18, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 22.0, this.dir, 0.75, atk.getCastSpeed(), null);
        atk.playReleaseSfx(null, null);
    };
        atk.dynOnTouchEntity = (this_) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        tool.atk.AttackUtils.hit(a, this_);
        if (a.isSuccess()) {
            this_.setAffectS(8, 0.4);
            this_.bump(this.dir * 0.85, -0.1, null);
        }
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("kick");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("kickLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("kick", null, null);
        };
        atk1.dynOnExecute = function(_arg): Void { atk1.playReleaseSfx(null, null); };
        atk1.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess()) {
            inf.bump(this.dir * cast(inf1.props.bump, Float), -0.1, null);
            inf.setAffectS(8, cast(inf1.props.duration, Float));
            var oldSkill: OldSkill = this.getOldSkill("hook");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "hook";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            downcast.coolDownF *= 0.25;
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("hook");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.distance, Float) - 3.0, 3.0, cast 3, null, null);
        atk2.canUseOn = (e) -> Std.is(e, en.Hero);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("hookLoad", null, null).loop(null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 38, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 10.0, inf2.charge, 7811024);
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("hook", null, null).stopOnLastFrame();
        };
        atk2.dynOnExecute = (inf) -> {
        var power2: Dynamic = inf2.power;
        var n: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power2, n);
        this.chain.launch(a, null);
        this.lockAiS(1.0);
        atk2.playReleaseSfx(null, null);
        return;
    };
        this.chain.onUpdateCb = function() {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var arg0Chain2: tool.HookChain;
        var xmin: Float;
        var arg0Chain: tool.HookChain;
        var xmax: Float;
        var ymin: Float;
        var ymax: Float;
        var ratio: Float;
        var yneeded: Float;
        var arg0Chain3: tool.HookChain;
        var value: Float;
        var shootY: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var atk: tool.atk.AttackData;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (Std.is(e1, en.PerfectDodgeCollision) && this.chain.isExtending() && e1.canBeHitBy(this)) {
                if (e1.affects[3].length <= 0) {
                    arg0Chain2 = this.chain;
                    xmin = Math.min((this.cx + this.xr) * 24.0, arg0Chain2.owner.get_shootX() + arg0Chain2.dir * arg0Chain2.maxChainLength * arg0Chain2.ratio);
                    arg0Chain = this.chain;
                    xmax = Math.max((this.cx + this.xr) * 24.0, arg0Chain.owner.get_shootX() + arg0Chain.dir * arg0Chain.maxChainLength * arg0Chain.ratio);
                    ymin = Math.min((this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chain.owner.get_shootY());
                    ymax = Math.min((this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chain.owner.get_shootY());
                    ratio = ((e1.cx + e1.xr) * 24.0 - xmin) / (xmax - xmin);
                    yneeded = (ymax - ymin) * ratio;
                    arg0Chain3 = this.chain;
                    value = arg0Chain3.owner.get_shootX() + arg0Chain3.dir * arg0Chain3.maxChainLength * arg0Chain3.ratio;
                    shootY = this.chain.owner.get_shootY();
                    value2 = (e1.cx + e1.xr) * 24.0;
                    value3 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value4 = Math.sqrt((value2 - value) * (value2 - value) + (value3 - shootY) * (value3 - shootY));
                    if (!(e1.radius + this.chain.hookRadius >= value4) && (!((e1.cx + e1.xr) * 24.0 >= xmin) || !(xmax >= (e1.cx + e1.xr) * 24.0) || !((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= yneeded - e1.radius) || !(yneeded + e1.radius >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5))) {
                        continue;
                    }
                    atk = tool.atk.AttackUtils.createFromMobAndHit(this, 1, null, e1);
                }
            }
        }
    };
        this.chain.onRetractStart = function() {
        this.unlockAi();
        this.lockAiS(0.5);
        var play: AnimManager = this.spr.get_anim().play("hookBack", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.5;
        }
    };
        this.chain.onRetractComplete = function(hooked: Bool) {
        this.unlockAi();
        this.spr.get_anim().stopWithStateAnims();
        if (hooked && this.aTarget != null) {
            var oldSkill: OldSkill = this.getOldSkill("heavy");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "heavy";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
    };
        this.chain.onHook = (inf) -> {
        inf.cancelVelocities();
        inf.bump(this.chain.dir * 0.3, 0.0, null);
        inf.setAffectS(8, cast(inf2.props.duration, Float));
        return;
    };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.diffLayer >= 1) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (e.cx + e.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (value <= 1.0) {
                    if (e.affects[3].length > 0) {
                        var inf: Rows.MobSkillRow;
                        inf = super.getOldSkillInfos("rollKick");
                        this.spr.get_anim().playOverlap("kick", null);
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        tool.atk.AttackUtils.hit(a, e);
                        var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        e.bump(dir * cast(inf.props.bump, Float), -0.1, null);
                        e.setAffectS(8, cast(inf.props.duration, Float));
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Hooker.__eclids;
    }
}
