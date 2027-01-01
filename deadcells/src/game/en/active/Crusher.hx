// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;

class Crusher extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Crusher {
        var e: en.active.Crusher = new en.active.Crusher(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [63447, 30318, 38538];

    @:s public var maxUses: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
        }
        this.maxUses = Std.int(cast(itemData.props.uses, Int));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trinket", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var e: Event = la.playEventAt(hxd.Res.sfx.active.active_crusher_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
        super.setGlowColor(47871, null, null, null);
    }

    public override function initStats(): Void {
        var itemData: Data.Item;
        super.initStats();
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
        }
        var size: Int = Std.int(cast(itemData.props.range, Float));
        var nextSize: Int = size + 1;
        for (i in -size...nextSize) {
            super.addActiveCell(i, 0);
            super.addActiveCell(i, -1);
            super.addActiveCell(i, -2);
        }
    }

    public function crush(): Void {
        var reset: tool.Team.TeamMobIterator;
        var fx2: Fx;
        var eCellX: Float;
        var eCellY: Float;
        var hei: Float;
        var rand: Float;
        var randSign: Float;
        var rand2: Float;
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_crusher_release, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.viewport.shakeS(0.2, 0.75, 0.5);
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; } = this.activeCells.iterator();
        while (c.hasNext()) {
            var c2: en.Active.DeltaCell = c.next();
            var hasColl: Bool;
            if (c2.dy == 0 && super.sightCheckCase(c2.dx + c2.e.cx, c2.dy + c2.e.cy, false, null)) {
                var levelMap: LevelMap = this.getLevelMap();
                var cx: Int = c2.dx + c2.e.cx;
                var cy: Int = c2.dy + c2.e.cy + 1;
                hasColl = levelMap.hasColl(cx, cy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                this._level.fx.crush((this.cx + this.xr) * 24.0 + c2.dx * 24, (this.cy + this.yr) * 24.0 + c2.dy * 24, 6439167, null);
            }
        }
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, itemData.props.power);
        a.addTag(7);
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null) {
            if (reset.teamIdx >= reset.team.opposingTeams.length) {
                break;
            }
            if (reset.team.opposingTeams[reset.teamIdx] != null) {
                if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = reset.next();
                if (this.canAttack(e)) {
                    tool.atk.AttackUtils.hit(a, e);
                    fx2 = this._level.fx;
                    eCellX = e.cx + e.xr;
                    eCellY = e.cy + e.yr;
                    hei = e.hei;
                    fx2.crush(eCellX * 24.0, eCellY * 24.0 - e.hei * 0.5, 4246527, null);
                    if (a.isSuccess()) {
                        rand = 0.1 + Math.random() * 0.1;
                        randSign = Std.random(2) * 2 - 1;
                        hei = Math.random();
                        hei *= 0.09999999999999998;
                        e.bump(rand * randSign, -(0.2 + hei), null);
                        rand2 = (1.0 + Math.random()) * e.getDiminishingFactor(12, 1, 10, null);
                        e.setAffectS(8, rand2);
                    }
                }
            } else {
                break;
            }
        }
        this.maxUses--;
        if (this.maxUses <= 0) {
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10511423, 5255455, 0.7);
            super.kill();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "charging") {
            this.crush();
        }
    }

    public function canAttack(e: Entity): Bool {
        var hasColl: Bool;
        if (Std.is(e, en.Mob) && e._team == this._level.teamMob && e.canBeHitBy(this) && this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy))) {
            var levelMap: LevelMap = this.getLevelMap();
            var eCx: Int = e.cx;
            var belowCy: Int = this.cy + 1;
            hasColl = levelMap.hasColl(eCx, belowCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            return this.sightCheck(e);
            }
        return false;
}

    public override function fixedUpdate(): Void {
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var itemData3: Data.Item;
        var frames: Float;
        var itemData4: Data.Item;
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; };
        var levelMap: LevelMap;
        super.fixedUpdate();
        if (this.cd.has("charging")) {
            if (this.affects[37].length > 0) {
                var cd2: tool.Cooldown = this.cd;
                cd2.unset("charging");
            }
        }
        var parent2: Entity = this.parent;
        var e: tool.Team.TeamIterator;
        if (parent2._team == null) {
            e = null;
        } else {
            var team: tool.Team = parent2._team;
            e = team.opponentsIterator.reset(team);
        }
        var e2: Entity;
        while (e.hasNext()) {
            e2 = e.next();
            var flag2: Bool;
            if (this.canAttack(e2)) {
                var e1Cd2: tool.Cooldown = e2.cd;
                var e1Cd: tool.Cooldown = e2.cd;
                var itemData5: Data.Item;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    itemData5 = (item3.getItemData());
                }
                flag2 = !e1Cd2.hasSetF("CrusherThawTick", cast(itemData5.props.duration, Float) * e1Cd.baseFps, false);
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData = (item4.getItemData());
                }
                var propsDuration: Null<Float> = itemData.props.duration;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    itemData2 = (item5.getItemData());
                }
                e2.setAffectS(133, cast(propsDuration, Float), itemData2.props.count, null);
            }
        }
        if (!this.cd.has("coolDown") && !({ var cdRecv = this.cd; cdRecv.hasSetF("tick", 0.25 * this.cd.baseFps, false); })) {
            if (this.affects[37].length <= 0) {
                var parent3: Entity = this.parent;
                if (parent3._team == null) {
                    e = null;
                } else {
                    var team2: tool.Team = parent3._team;
                    e = team2.opponentsIterator.reset(team2);
                }
                while (e.hasNext()) {
                    e2 = e.next();
                    if (this.canAttack(e2)) {
                        var cd4: tool.Cooldown = this.cd;
                        var cd5: tool.Cooldown = this.cd;
                        if (this.item == null) {
                            itemData3 = null;
                        } else {
                            var item6: tool.InventItem = this.item;
                            itemData3 = (item6.getItemData());
                        }
                        cd4.setF("charging", cast(itemData3.props.effectCharge, Float) * cd5.baseFps, false);
                        var cd6: tool.Cooldown = this.cd;
                        var cd7: tool.Cooldown = this.cd;
                        frames = this.cd.getF("charging");
                        var value2: Float = frames / this.cd.baseFps;
                        if (this.item == null) {
                            itemData4 = null;
                        } else {
                            var item7: tool.InventItem = this.item;
                            itemData4 = (item7.getItemData());
                        }
                        cd6.setF("coolDown", (value2 + cast(itemData4.props.effectCD, Float)) * cd7.baseFps, false);
                        break;
                    }
                }
            }
        }
        if (!({ var cdRecv2 = this.cd; cdRecv2.hasSetF("groundFx", 0.06 * this.cd.baseFps, false); })) {
            if (this.affects[37].length <= 0) {
                c = this.activeCells.iterator();
                while (c.hasNext()) {
                    var c: en.Active.DeltaCell = c.next();
                    var hasColl: Bool;
                    if (c.dy == 0 && super.sightCheckCase(c.dx + c.e.cx, c.dy + c.e.cy, (null : Null<Int>))) {
                        levelMap = this.getLevelMap();
                        var cx: Int = c.dx + c.e.cx;
                        var cy: Int = c.dy + c.e.cy + 1;
                        hasColl = levelMap.hasColl(cx, cy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        this._level.fx.electricGround((c.dx + c.e.cx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 3.0, 6439167);
                    }
                }
            }
        }
        if (this.cd.has("charging")) {
            this._level.fx.chargeCaster(this, 1.0 - this.cd.getRatio("charging"), 6439167);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Crusher.__eclids;
    }
}
