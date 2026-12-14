// This file has been completely decompiled.
package en;
class PerfectDodgeCollision extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.PerfectDodgeCollision);
    public static var __eclids: Array<Int> = [25094, 38538];

    public var hero: en.Hero;
    public var sourceSkill: tool.mainSkills.Dodge;
    public var attackData: tool.atk.AttackData;
    public var canceled: Bool;

    public function new(sourceSkill: tool.mainSkills.Dodge, lvl: pr.Level, x: Int, y: Int, hero: en.Hero, duration: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.canceled = false;
        super(lvl, x, y);
        this.hero = hero;
        this.sourceSkill = sourceSkill;
        super.set_team(lvl.teamHero);
        super.set_targetable(true);
        this.hei = hero.hei;
        this.radius = hero.radius;
        this.ignoreDetection = true;
        super.setAffectS(21, 99999.0, 0.0, null);
        super.setAffectS(18, 99999.0, 0.0, null);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(9, 1.0);
        super.setAffectResist(10, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(24, 1.0);
        super.setAffectResist(40, 1.0);
        super.setAffectResist(41, 1.0);
        super.setAffectResist(124, 1.0);
        super.setAffectResist(48, 1.0);
        super.setAffectResist(88, 1.0);
        super.setAffectResist(89, 1.0);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(91, 1.0);
        super.setAffectResist(92, 1.0);
        super.setAffectResist(93, 1.0);
        super.setAffectResist(94, 1.0);
        super.setAffectResist(95, 1.0);
        super.setAffectResist(96, 1.0);
        super.setAffectResist(102, 1.0);
        super.setAffectResist(119, 1.0);
        this.bumpResistance = 1.0;
        super.disableAllPhysics();
        var cd2: tool.Cooldown = this.cd;
        var var85: Float = Math.ffloor(duration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(52428800);
        if (get2 == null || var85 >= get2.frames || !false) {
            if (var85 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var85;
                } else {
                    cdInst = new tool.Cooldown.CdInst(52428800, var85);
                    cd2.fastCheck.set(52428800, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function applyAttackResult(attackData: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.attackData = attackData;
        var cd2: tool.Cooldown = this.cd;
        var var16: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(742391808);
        if (get2 == null || var16 >= get2.frames || !false) {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(742391808, var16);
                    cd2.fastCheck.set(742391808, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "apply" && !this.canceled) {
            this.sourceSkill.perfectDodge(this.attackData);
        }
        if (k == "destroy") {
            super.destroy();
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getCLID(): Int {
        return en.PerfectDodgeCollision.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.canceled = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.PerfectDodgeCollision.__eclids;
    }
}
