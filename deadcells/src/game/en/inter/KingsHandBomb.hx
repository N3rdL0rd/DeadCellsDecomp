// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
class KingsHandBomb extends en.Interactive {
    public static var __eclids: Array<Int> = [46930, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.KingsHandBomb);

    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public dynamic function onBombLand(): Void {
    }

    public function new(lvl: pr.Level, x: Int, y: Int, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }) {
        this.lastTimer = 99;
        super(lvl, x, y);
        this.xr = 0.5;
        this.inf = inf;
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.frict = 0.8;
        this.hei = 48.0;
        this.radius = 24.0;
        this.baseWeight = 0.0;
        var trainingMult: Float = (this._level.game.isTraining() ? 0.1 : 1.0);
        super.initLife(cast(inf.props.life, Float) * trainingMult, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.isAlwaysUpdated = true;
        this.hasGravity = false;
        this.bumpResistance = 1.0;
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(88, 1.0);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
        super.setAffectResist(91, 1.0);
        super.setAffectResist(8, 1.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(618659840, cast(inf.props.delay, Float) * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(914358272, (cast(inf.props.delay, Float) + 0.35) * this.cd.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(132120576, (cast(inf.props.delay, Float) + cast(inf.props.triggerDelay, Float)) * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.enableBar(15279397, false);
        super.initSprite(Assets.gameElements, "bossBanner", 0.5, 0.5, null, null, null, null);
        super.setDepth(Const.DP_ROOM_MAIN_BACK);
        super.setPermanentLightTip(Lang.t.untranslated(0), null, Direction.Up);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.hitDistort = 1.0;
        super.bump(a.dirSourceToTarget() * 0.05, 0.0, null);
        if (a.source != null) {
            this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a.dirSourceToTarget(), 4940167);
        }
    }

    public override function onDie(): Void {
        super.onDie();
        var fx2: Fx = this._level.fx;
        fx2.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 30, this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (!super.canBeHit()) {
            var e: LightTip = super.createLightTip(null);
            var h: en.Hero = this._level.game.hero;
            var validWeaponFound: Bool = false;
            for (i in 0...h.weaponsManager.mainWeapons.length) {
                var weapon: tool.Cooldown.Weapon = h.weaponsManager.mainWeapons[i];
                if (weapon != null && !weapon.item.hasTag("NoDamage")) {
                    e.addControlLabel([h.weaponsManager.weaponInputs[i]], GetText.inlineL113(Lang.t, "Détruire", null), null);
                    validWeaponFound = true;
                    break;
                }
            }
            if (!validWeaponFound) {
                e.addControlLabel([6], GetText.inlineL113(Lang.t, "Détruire", null), null);
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (!this.cd._hasSetF(1864368128, 99999.0 * this.cd.baseFps, false)) {
            this.onBombLand();
        }
        if (floors >= 1.0) {
            this._level.viewport.bumpAng(1.57, cast 2);
            this._level.viewport.shakeS(0.0, 0.5, 0.4);
        }
    }

    public override function onTouchGround(): Void {
        if (this.dy >= 0.5) {
            var dy2: Float = this.dy;
            this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * 0.3;
        } else {
            super.onTouchGround();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.lastTimer != Std.int(({ var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576); (get2 == null ? 0.0 : get2.frames); }) / this.cd.baseFps + 1.0)) {
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576);
            this.lastTimer = Std.int(((get3 == null ? 0.0 : get3.frames)) / this.cd.baseFps + 1.0);
            this.pText.set_text(Lang.t.untranslated(this.lastTimer + "s"));
        }
        var var33: Bool;
        if ((this._level != null) && (((this._level == null ? null : this._level.map)) != null)) {
            if (!((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && (this.yr >= (((this._level == null ? null : this._level.map)).getGroundYr(this.cx, this.cy, this.xr, this.yr)) && this.dy == 0.0))) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var106: LevelMap = (this._level == null ? null : this._level.map);
                    var var108: Int = this.cx;
                    var var109: Int = this.cy;
                    var33 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
                } else {
                    var33 = false;
                }
            } else {
                var33 = true;
            }
        } else {
            var33 = false;
        }
        if (var33 && !this.cd._hasSetF(1866465280, 0.03 * this.cd.baseFps, false)) {
            var spr2: HSprite = this.spr;
            var moved1616: Float = Math.cos(this.__uid * 1.5 + pr.Game.ME.ftime * 0.07) * 0.1;
            spr2.posChanged = true;
            spr2.rotation = moved1616;
        }
        if (this.cd.fastCheck.exists(914358272) && !this.cd._hasSetF(1868562432, 0.03 * this.cd.baseFps, false)) {
            var cy2: Int = this.cy;
            this._level.fx.khBombFallAnnounce((this.cx + this.xr) * 24.0, ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (((this._level == null ? null : this._level.map)).getGroundY(this.cx, cy2) - cy2) * 24, 16764687, 1.0 - this.cd._getRatio(618659840));
        }
        var get6: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576);
        if (((get6 == null ? 0.0 : get6.frames)) / this.cd.baseFps <= 3.0) {
            var spr3: HSprite = this.spr;
            var y3: Float = spr3.y;
            var bob: Float = Math.sin(pr.Game.ME.ftime * 0.25) * 6.0;
            spr3.posChanged = true;
            spr3.y = y3 - (bob < 0.0 ? -bob : bob);
            if (!this.cd._hasSetF(975175680, 0.5 * this.cd.baseFps, false)) {
                this._level.fx.grenadeWarning((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1.0, 16711680);
            }
            var var50: Bool = this.cd._hasSetF(1870659584, 0.03 * this.cd.baseFps, false);
            if (!var50 && this._level.fx != null && this.inf != null) {
                this._level.fx.khBombRadiusAnnounce((this.cx + this.xr) * 24.0, ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.inf.radius * 24.0), (1.0 - ({ var inst: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576); (inst == null ? 0.0 : inst.frames); }) / this.cd.baseFps / 3.0), (({ var inst: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576); (inst == null ? 0.0 : inst.frames); }) / this.cd.baseFps > 1.0 ? 16767232 : 16711680));
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(618659840)) {
            this.hasGravity = true;
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this.onTrigger();
            super.kill();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.KingsHandBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.KingsHandBomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastTimer = 99;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public dynamic function onTrigger(): Void {
    }

    public var lastTimer: Int;
}
