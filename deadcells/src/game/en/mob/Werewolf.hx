// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class Werewolf extends en.mob.Rampager {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Werewolf);
    public static var __eclids: Array<Int> = [28900, 23316, 32068, 38538];

    public var mini: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, mini: Bool) {
        this.mini = mini;
        super(lvl, x, y, dmgTier, lifeTier);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, mini: Bool): en.mob.Werewolf {
        var e: en.mob.Werewolf = new en.mob.Werewolf(lvl, x, y, dmgTier, lifeTier, mini);
        e.init();
        return e;
    }

    public override function getKind(): String {
        return (this.mini ? "MiniWerewolf" : "Werewolf");
    }

    public override function getLib(): SpriteLib {
        return Assets.lib.get("atlas/werewolf.atlas");
    }

    public override function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/werewolf0_n.png", hxd.res.Image) : hxd.res.Image));
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 28900) : Array<en.mob.Werewolf>)) {
            var1.push(var8);
        }
        return var1;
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(id);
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
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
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

    public override function getCLID(): Int {
        return en.mob.Werewolf.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.mini ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mini");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Werewolf.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.mini = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Werewolf.__eclids;
    }
}
