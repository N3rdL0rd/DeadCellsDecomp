// This file has been completely decompiled.
package en;

class LevelTrap extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.LevelTrap);
    public static var __eclids: Array<Int> = [41441, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.set_team(this._level.teamMob);
        this.hei = 24.0;
        this.baseWeight = 0.0;
        super.disableAllPhysics(true);
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.permanentAffects = true;
        this.detectsWater = false;
        this.colLayer = 8;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function createAttackSource(): Void {
        this.attackSource = new tool.atk.atkSources.TrapAttackSource(this);
    }

    public override function get_tmod(): Float {
        if (Main.ME.options.assistMode.modeAuto) {
            return pr.Game.ME.tmod * 0.85;
        }
        return pr.Game.ME.tmod;
    }

    public override function init(): Void {
        super.init();
        this.frameCountThresholdForOutOfGame = 0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "todoPink", null, null, null, null, null, null);
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (ignoreResist == null) {
            false;
        }
        switch (x) {
            case 8, 23:
        }
    }

    public override function getCLID(): Int {
        return en.LevelTrap.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.LevelTrap.__eclids;
    }
}
