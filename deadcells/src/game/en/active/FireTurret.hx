// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class FireTurret extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.FireTurret {
        var e: en.active.FireTurret = new en.active.FireTurret(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    @:s public var rangeCase: Int;
    @:s public var leftMax: Int;
    @:s public var rightMax: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
    }

    @:generated public static var __eclids: Array<Int> = [64149, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretFlame", 0.5, 0.5, null, null, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int((cast Const.value0("ShootRange")) * 0.5);
        super.clearActiveCells();
        var nextRangeCase: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...nextRangeCase) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var reset: tool.Team.TeamMobIterator;
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null && reset.teamIdx < reset.team.opposingTeams.length && reset.team.opposingTeams[reset.teamIdx] != null && reset.memberIdx < reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
            var e: en.Mob = reset.next();
            var exists: Bool;
            exists = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
            var flag: Bool;
            if (exists && e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                flag = this.sightCheck(e);
            } else {
                flag = false;
            }
            if (flag) {
                return e;
            }
        }
        return null;
    }

    public function getVictims(): Array<Entity> {
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterUntargetables();
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, (null : Null<Int>));
        t.filterGlobalShieldeds();
        var result: Array<Entity> = ([] : Array<Entity>);
        for (current in t.currents) {
            if (!current.out) {
                result.push(current.e);
            }
        }
        return result;
    }

    public function isFiring(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.has("firing");
        }
        return false;
    }

    public override function shoot(e: Entity): Void {
        super.shoot(e);
        if (!this.isFiring()) {
            this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_turret_fire, super.get_headX(), super.get_headY(), null, null, null);
            var e: Event = this._level.lAudio.playEventAt(hxd.Res.sfx.active.fire_spell2_loop, super.get_headX(), super.get_headY(), null, null, null);
            e.holdWhile(this.isFiring, true, 0.2, null);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("firing", 0.6 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("firing")) {
            if (this.spr.groupName == "turretFlame") {
                var spr2: HSprite = this.spr;
                                spr2.set(null, "turretFlameOn");
            }
            var spr3: HSprite = this.spr;
            var x: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.x = x;
        } else {
            if (this.spr.groupName == "turretFlameOn") {
                var spr4: HSprite = this.spr;
                                spr4.set(null, "turretFlame");
            }
        }
        if (this.cd.has("firing") && !this.cd.hasSetS("firingFx", 0.03, false)) {
            var fx2: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY2: Float = this.get_shootY();
            var diff: Float = this.leftMax - this.cx;
            fx2.fireThrow(shootX, shootY2, -1, (diff < 0.0 ? -diff : diff) * 24.0, this);
            var fx3: Fx = this._level.fx;
            var shootX2: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var diff2: Float = this.rightMax - this.cx;
            fx3.fireThrow(shootX2, shootY, 1, (diff2 < 0.0 ? -diff2 : diff2) * 24.0, this);
        }
    }

    public function updateBounds(): Void {
        this.rightMax = this.cx;
        while (true) {
            var diff: Float = this.cx - this.rightMax;
            var flag: Bool;
            if ((diff < 0.0 ? -diff : diff) <= (this.rangeCase : Float)) {
                var levelMap: LevelMap = this.getLevelMap();
                var nextRightMax: Int = this.rightMax + 1;
                var cy2: Int = this.cy;
                flag = !levelMap.hasColl(nextRightMax, cy2);
            } else {
                flag = false;
            }
            if (!flag) {
                break;
            }
            this.rightMax++;
        }
        this.leftMax = this.cx;
        while (true) {
            var diff: Float = this.cx - this.leftMax;
            var flag2: Bool;
            if ((diff < 0.0 ? -diff : diff) <= (this.rangeCase : Float)) {
                var levelMap2: LevelMap = this.getLevelMap();
                var prevLeftMax: Int = this.leftMax - 1;
                var cy3: Int = this.cy;
                flag2 = !levelMap2.hasColl(prevLeftMax, cy3);
            } else {
                flag2 = false;
            }
            if (!flag2) {
                break;
            }
            this.leftMax--;
        }
    }

    public override function deploy(): Void {
        super.deploy();
        this.updateBounds();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("firing") && !this.cd.hasSetS("tick", 0.3, false)) {
            if (this.affects[37].length <= 0) {
                for (d in 2...Std.int(this.rangeCase + 1)) {
                    var level2: pr.Level = this._level;
                    var diff: Int = this.cx - d;
                    var cy2: Int = this.cy;
                    var rand: Float = 0.8 + Math.random() * 0.30000000000000004;
                    var itemData: Data.Item = null;
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        var item3: tool.InventItem = this.item;
                        itemData = (item3.getItemData());
                    }
                    var aoeDurationS: Float = rand * cast(itemData.props.aoeDuration, Float);
                    var itemData2: Data.Item = null;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        var item4: tool.InventItem = this.item;
                        itemData2 = (item4.getItemData());
                    }
                    var propsDuration: Null<Float> = itemData2.props.duration;
                    var itemData3: Data.Item = null;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (item5.getItemData());
                    }
                    level2.addAreaAffectS(diff, cy2, aoeDurationS, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(itemData3.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), null);
                }
                for (e in this.getVictims()) {
                    e.addAllAffixesFrom(this.item);
                    var parent: en.Hero = (cast this.parent : en.Hero);
                    var item6: tool.InventItem = this.item;
                    var itemData4: Data.Item = null;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        itemData4 = (item7.getItemData());
                    }
                    var dotDmg: Float = parent.getDoTValue(item6, itemData4.props.dps, e, null);
                    var itemData5: Data.Item = null;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem = this.item;
                        itemData5 = (item8.getItemData());
                    }
                    e.setAffectS(88, cast(itemData5.props.duration, Float), dotDmg, null);
                }
            }
        }
        if (!this.cd.hasSetS("bounds", 0.33, false)) {
            this.updateBounds();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.FireTurret.__eclids;
    }
}
