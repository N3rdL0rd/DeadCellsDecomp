// This file has been completely decompiled.
package en.active;

import level.LevelAudio;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Weapon;
import en.Active;

class RootTrap extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.RootTrap {
        var e: en.active.RootTrap = new en.active.RootTrap(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [37695, 30318, 38538];

    @:s public var victim: en.Mob;
    public var targetLoss: Float = 0.0;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.dy = -(0.1 + Math.random() * 0.24999999999999997);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "rootTrapOpen", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
    }

    public override function initStats(): Void {
        super.initStats();
        super.clearActiveCells();
        super.addActiveCell(-1, 0);
        super.addActiveCell(-1, -1);
        super.addActiveCell(0, 0);
        super.addActiveCell(0, -1);
        super.addActiveCell(1, 0);
        super.addActiveCell(1, -1);
    }

    public function remove(): Void {
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 7838143, 3362668, 0.5);
        super.triggerOnDestroyAffixes();
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.victim != null) {
            var frames: Float = this.cd.getF("alive");
            if (frames / this.cd.baseFps <= 2.0 && !this.cd.hasSetS("blink", 0.2, false)) {
                super.colorBlink(16711680, 0.5, 0.1);
            }
            if (!this.cd.hasSetS("shakeX", Math.random() * 0.2, false)) {
                var spr2: HSprite = this.spr;
                var x: Float;
                x = spr2.x + Math.random() * (Std.random(2) * 2 - 1);
                spr2.x = x;
            }
            if (!this.cd.hasSetS("shakeY", Math.random() * 0.2, false)) {
                var spr3: HSprite = this.spr;
                var y: Float;
                y = spr3.y + Math.random() * (Std.random(2) * 2 - 1);
                spr3.y = y;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var itemData: Data.Item;
        var props: Data.Item_props;
        var itemData2: Data.Item;
        var itemData3: Data.Item;
        super.fixedUpdate();
        if (this.victim != null) {
            var victim4: en.Mob = this.victim;
            if (victim4.life <= 0 || victim4.destroyed || !this.victim.canBeHitBy(this)) {
                this.remove();
            }
            if (this.victim.getAffectResist(15) >= 1.0) {
                this.remove();
            }
            var victim5: en.Mob = this.victim;
            var exists2: Bool = this.activeCells.exists(Const.coordId(victim5.cx - this.cx, victim5.cy - this.cy));
            var flag: Bool;
            if (!exists2) {
                var victim6: en.Mob = this.victim;
                var dist: Float;
                if (victim6 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (victim6 == null) {
                        distSq = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (victim6.cx + victim6.xr);
                        var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (victim6.cy + victim6.yr - ctlHalf * victim6.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist >= 3.0;
            } else {
                flag = false;
            }
            if (flag) {
                this.remove();
            } else {
                if (!this.cd.has("alive")) {
                    this.remove();
                }
            }
            if (this.destroyed) {
                return;
            }
        }
        var enumParam: String;
        if (this.victim == null) {
            var reset: tool.Team.TeamMobIterator;
            if (this._team == null) {
                reset = null;
            } else {
                var team: tool.Team = this._team;
                reset = team.opponentMobsIterator.reset(team);
            }
            while (true) {
                if (reset.team.opposingTeams == null) {
                    break;
                }
                if (reset.teamIdx >= reset.team.opposingTeams.length) {
                    break;
                }
                var teamOpposingTeams: Array<tool.Team> = cast reset.team.opposingTeams;
                if (teamOpposingTeams[reset.teamIdx] != null) {
                    var teamOpposingTeams2: Array<tool.Team> = cast reset.team.opposingTeams;
                    if (reset.memberIdx >= teamOpposingTeams2[reset.teamIdx].asMobs.length) {
                        break;
                    }
                    var e: en.Mob = reset.next();
                    var exists3 = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
                    var tr0_var361_2: Bool;
                    if (exists3 && e.canBeHitBy(this)) {
                        tr0_var361_2 = this.sightCheck(e);
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
                        this.victim = e;
                        var spr: HSprite = this.spr;

                        spr.set(null, "rootTrapClosed");
                        var level2: pr.Level = this._level;
                        var fx2: Fx = level2.fx;
                        fx2.rootTrapClosed((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 8032689);
                        super.colorBlink(16777215, cast 1, 0.2);
                        var victim7: en.Mob = this.victim;
                        victim7.dx *= 0.5;
                        var victim8: en.Mob = this.victim;
                        victim8.dy *= 0.5;
                        super.cancelVelocities();
                        this.dy = -0.2;
                        this.hitDistort = 1.0;

                        var f: Float = this.victim.getDiminishingFactor(62, 4, 15, null);
                        var cd3: tool.Cooldown = this.cd;
                        var cd2: tool.Cooldown = this.cd;
                        if (this.item == null) {
                            itemData = null;
                        } else {
                            var item3: tool.InventItem = this.item;
                            if (item3._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind2: tool.InventItemKind = item3.kind;
                                switch (kind2) {
                                    case Weapon(id):
                                        enumParam = id;
                                    case Active(id):
                                        enumParam = id;
                                    case Talisman(id):
                                        enumParam = id;
                                    case BagItem(id):
                                        enumParam = id;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(id):
                                        enumParam = id;
                                    case PreciousLoot(id):
                                        enumParam = id;
                                    case Meta(id):
                                        enumParam = id;
                                    case Perk(id):
                                        enumParam = id;
                                    case Skin(id):
                                        enumParam = id;
                                    case Head(id):
                                        enumParam = id;
                                    case Aspect(id):
                                        enumParam = id;
                                    case BossRushStatueUnlock(id):
                                        enumParam = id;
                                }
                                item3._itemData = dataItem.byId.get(enumParam);
                            }
                            itemData = (item3._itemData);
                        }
                        props = itemData.props;
                        var propsDuration: Float = cast(itemData.props.duration, Float);
                        var affectResist: Float = this.victim.getAffectResist(15);
                        var value5: Float = propsDuration * (1.0 - affectResist) * f;


                        cd3.setF("alive", value5 * cd2.baseFps, false);

                        var lAudio: LevelAudio = this._level.lAudio;
                        lAudio.playEventAt(hxd.Res.sfx.active.active_trap_root, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, 1);
                        tool.atk.AttackUtils.hit(a, this.victim);
                        break;
                    }
                } else {
                    break;
                }
            }
        }
        if (this.victim != null) {
            this.victim.setAffectS(15, 0.4);
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item4.kind;
                    switch (kind3) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (item4._itemData);
            }
            var propsDps: Dynamic = itemData2.props.dps;
            var propsDps2: Float;
            if (propsDps == null) {
                propsDps2 = 0.0;
            } else {
                var typeof: Type.ValueType = Type.typeof(propsDps);
                switch (typeof) {
                    case TInt, TFloat:
                        propsDps2 = cast(propsDps, Float);
                    case TBool:
                        propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsDps3: Array<Float> = propsDps;
                        propsDps2 = (propsDps3.length == 1 ? propsDps3[0] : (propsDps3[0] + propsDps3[1]) * 0.5);
                    case TClass(String):
                        var propsDps4: String;
                        if (propsDps == null) {
                            propsDps4 = null;
                        } else {
                            propsDps4 = Std.string(propsDps);
                        }
                        enumParam = propsDps4.substr(1, 999);
                        propsDps2 = cast(Std.parseInt("0x" + enumParam), Int);
                    default:
                        propsDps2 = 0.0;
                }
            }
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item5.kind;
                    switch (kind4) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (item5._itemData);
            }
            var dmg: Float = Const.scaleHeroValueToTier(propsDps2 * cast(itemData3.props.effectCD, Float), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus());
            this.victim.setAffectS(107, 0.4, dmg, null);
            if (Std.is(this.victim.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
                (cast this.victim.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(107, cast this.item.affixes);
            }
            var victim11: en.Mob = this.victim;
            victim11.bdx *= 0.4;
            var victim12: en.Mob = this.victim;
            var dx: Float = (this.cx + this.xr) * 24.0 - (victim12.cx + victim12.xr) * 24.0;
            if ((dx < 0.0 ? -dx : dx) >= 2.0) {
                var victim13: en.Mob = this.victim;
                var victim2: en.Mob = this.victim;
                var dx: Float = (this.cx + this.xr) * 24.0 - (victim2.cx + victim2.xr) * 24.0;
                var victim3: en.Mob = this.victim;
                victim3.dx += ((this.cx + this.xr) * 24.0 < (victim13.cx + victim13.xr) * 24.0 ? -1 : 1) * (dx < 0.0 ? -dx : dx) / 24.0 * 0.4;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.RootTrap.__eclids;
    }
}
