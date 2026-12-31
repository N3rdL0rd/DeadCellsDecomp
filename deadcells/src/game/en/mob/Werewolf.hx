// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class Werewolf extends en.mob.Rampager {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, mini: Bool): en.mob.Werewolf {
        var e: en.mob.Werewolf = new en.mob.Werewolf(lvl, x, y, dmgTier, lifeTier, mini);
        e.init();
        return e;
    }

    @:s public var mini: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, mini: Bool) {
        this.mini = mini;
        super(lvl, x, y, dmgTier, lifeTier);
    }

    @:generated public static var __eclids: Array<Int> = [28900, 23316, 32068, 38538];

    public override function getKind(): String {
        return (this.mini ? "MiniWerewolf" : "Werewolf");
    }

    public override function getLib(): SpriteLib {
        return Assets.lib.get("atlas/werewolf.atlas");
    }

    public override function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/werewolf0_n.png", hxd.res.Image); }) : hxd.res.Image));
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 28900) : Array<en.mob.Werewolf>)) {
            result.push(item);
        }
        return result;
    };
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.setColorMap("werewolf", (this.mini ? "default" : "blackwolf"), null);
    }

    public override function initAtk(id: String, chainWith: String, fxId: String): tool.skill.OldMobSkill {
        var atk: tool.skill.OldMobSkill = super.initAtk(id, chainWith, fxId);
        if (!this.mini) {
            return atk;
        }
        var inf: Rows.MobSkillRow = super.getOldSkillInfos(id);
        if (id == "chain 2") {
            atk.canUse = () -> true;
            var originalOnExecute: ((Float) -> Void) = atk.dynOnExecute;
            atk.dynOnExecute = (this_) -> {
        this.atkCount = 2;
        originalOnExecute(this_);
        return;
    };
        } else {
            atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        var p: HParticle = this._level.fx.playMobAttackAnim(this, fxId, 16777215, null, null);
        p.animSpd = atk.getCastSpeed();
        return;
    };
        }
        return atk;
    }

    public override function shouldGoRampage(): Bool {
        if (!this.mini) {
            return super.shouldGoRampage();
        }
        return false;
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var alive: Bool = super.tryToPreventDeath(a, prevLife);
        if (!alive && a != null && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.ThrowingAxeWeapon)) {
            Achievements.setAchievement(EAchievement.FEAT_AXE_KILL_WWOLF);
        }
        return alive;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Werewolf.__eclids;
    }
}
