// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import libs.heaps.slib.AnimManager;
import libs.misc.Bresenham;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class IceArmor extends Power {
    @:s public var aff: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var var7: Array<pow.IceArmor> = ([] : Array<pow.IceArmor>);
        for (var17 in (cast o._level.getRunningPowers(pow.IceArmor, o, i, ([] : Array<Power>)) : Array<pow.IceArmor>)) {
            if (var17 != this) {
                var7.push(var17);
            }
        }
        var runningPowers: Array<pow.IceArmor> = var7;
        if (runningPowers.length > 0) {
            for (p in runningPowers) {
                if (!p.destroyed) {
                    p.destroyed = true;
                    if (!p.owner.destroyed && p.owner._level != null) {
                        p.onEnd();
                    }
                }
            }
        } else {
            var var20: Rows.ItemRow2;
            var var25: String;
            if (this.item == null) {
                var20 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam196):
                            var25 = enumParam196;
                        case Active(enumParam197):
                            var25 = enumParam197;
                        case Talisman(enumParam198):
                            var25 = enumParam198;
                        case BagItem(enumParam199):
                            var25 = enumParam199;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam200):
                            var25 = enumParam200;
                        case PreciousLoot(enumParam201):
                            var25 = enumParam201;
                        case Meta(enumParam202):
                            var25 = enumParam202;
                        case Perk(enumParam203):
                            var25 = enumParam203;
                        case Skin(enumParam204):
                            var25 = enumParam204;
                        case Head(enumParam205):
                            var25 = enumParam205;
                        case Aspect(enumParam206):
                            var25 = enumParam206;
                        case BossRushStatueUnlock(enumParam207):
                            var25 = enumParam207;
                    }
                    item3._itemData = dataItem.byId.get(var25);
                }
                var20 = (cast item3._itemData);
            }
            var castTime: Null<Float> = var20.props.castTime;
            if (castTime != null && !(0.0 >= cast(castTime, Float))) {
                this.owner.spr.get_anim().play("headPopStart", null, null);
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                var var102: Float;
                var102 = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = var102;
                }
                this.owner.setAffectS(5, cast(castTime, Float));
                (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var125: Float;
                cd2._setF(-1969225728, cast(castTime, Float) * this.cd.baseFps, false);
                var lAudio2: LevelAudio;
                lAudio2 = this.owner._level.lAudio;
                var loadCache2: hxd.res.Sound;
                loadCache2 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/magic_cast1.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var owner3: Entity;
                owner3 = this.owner;
                var owner2: Entity;
                owner2 = this.owner;
                lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, null, null, null);
            } else {
                this.setArmor();
            }
            var var162: Float;
            if (this.item.hasAffix("WhiteWalker")) {
                var162 = 99999.0;
            } else {
                var var55: Rows.ItemRow2;
                if (this.item == null) {
                    var55 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam208):
                                var25 = enumParam208;
                            case Active(enumParam209):
                                var25 = enumParam209;
                            case Talisman(enumParam210):
                                var25 = enumParam210;
                            case BagItem(enumParam211):
                                var25 = enumParam211;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam212):
                                var25 = enumParam212;
                            case PreciousLoot(enumParam213):
                                var25 = enumParam213;
                            case Meta(enumParam214):
                                var25 = enumParam214;
                            case Perk(enumParam215):
                                var25 = enumParam215;
                            case Skin(enumParam216):
                                var25 = enumParam216;
                            case Head(enumParam217):
                                var25 = enumParam217;
                            case Aspect(enumParam218):
                                var25 = enumParam218;
                            case BossRushStatueUnlock(enumParam219):
                                var25 = enumParam219;
                        }
                        item4._itemData = dataItem2.byId.get(var25);
                    }
                    var55 = (cast item4._itemData);
                }
                var162 = cast(castTime, Float) + super.getModifiedDuration(cast(var55.props.duration2, Float));
            }
            super.setDurationS(var162);
            (cast this.owner : en.Hero).resetCooldownForItem(i);
        }
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "setArmor") {
            this.setArmor();
        }
    }

    public function setArmor(): Void {
        this.owner.removeAllAffects(90);
        var owner6: Entity = this.owner;
        var owner2: Entity = this.owner;
        this.owner._level.fx.frostExplosionVertical((owner6.cx + owner6.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, 24.0, 14540287, true);
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/spell_ice_release.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner7: Entity = this.owner;
        var owner3: Entity = this.owner;
        lAudio2.playEventAt(loadCache2, (owner7.cx + owner7.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, null, null, null);
        var lAudio3: LevelAudio = this.owner._level.lAudio;
        var loadCache3: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/spell_ice_hit.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner8: Entity = this.owner;
        var owner4: Entity = this.owner;
        lAudio3.playEventAt(loadCache3, (owner8.cx + owner8.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0, null, null, null);
        var owner5: Entity = this.owner;
        var var87: Float;
        if (this.item.hasAffix("WhiteWalker")) {
            var87 = 99999.0;
        } else {
            var var30: Rows.ItemRow2;
            if (this.item == null) {
                var30 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    var var34: String;
                    switch (kind2) {
                        case Weapon(enumParam117):
                            var34 = enumParam117;
                        case Active(enumParam118):
                            var34 = enumParam118;
                        case Talisman(enumParam119):
                            var34 = enumParam119;
                        case BagItem(enumParam120):
                            var34 = enumParam120;
                        case __D_Passive:
                            var34 = null;
                        case Consumable(enumParam121):
                            var34 = enumParam121;
                        case PreciousLoot(enumParam122):
                            var34 = enumParam122;
                        case Meta(enumParam123):
                            var34 = enumParam123;
                        case Perk(enumParam124):
                            var34 = enumParam124;
                        case Skin(enumParam125):
                            var34 = enumParam125;
                        case Head(enumParam126):
                            var34 = enumParam126;
                        case Aspect(enumParam127):
                            var34 = enumParam127;
                        case BossRushStatueUnlock(enumParam128):
                            var34 = enumParam128;
                    }
                    item3._itemData = dataItem.byId.get(var34);
                }
                var30 = (cast item3._itemData);
            }
            var87 = super.getModifiedDuration(cast(var30.props.duration2, Float));
        }
        owner5.setAffectS(124, var87, this.item.permanentId, null);
        this.aff = this.owner.getAffect(124, (this.item.permanentId : Float));
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (this.aff != null) {
            this.owner.removeAllAffects(90);
            var ice: en.gr.Ice = new en.gr.Ice((cast this.owner : en.Hero), this.item);
            ice.init();
            var sourceGrenade: en.Grenade = ice;
            if (ice.canTrigger() && !ice.destroyed && !ice.cd.fastCheck.exists(973078528)) {
                var cd2: tool.Cooldown;
                cd2 = ice.cd;
                var var77: Float;
                cd2._setF(973078528, 99999.0 * ice.cd.baseFps, false);
                ice.onTrigger();
                if (ice.hasReceivedAffix("OilDeploy")) {
                    var get3: Rows.AffixRow;
                    get3 = Data.affix.byId.get("OilDeploy");
                    Bresenham.iterateDisc(ice.cx, ice.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (sourceGrenade.sightCheckCase(inf, var2, (null : Null<Int>))) {
            sourceGrenade._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
                }
                if (ice.hasReceivedAffix("PoisonDeploy")) {
                    var get5: Rows.AffixRow;
                    get5 = Data.affix.byId.get("PoisonDeploy");
                    Bresenham.iterateDisc(ice.cx, ice.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (sourceGrenade.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var var10: pr.Level = sourceGrenade._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (sourceGrenade.brutalityTier + sourceGrenade.survivalTier + sourceGrenade.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * sourceGrenade.dmgMul, null);
        }
        return;
    });
                }
                if (ice.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                    var get4: Rows.MobRow;
                    get4 = Data.mob.byId.get("S_HeroChicken");
                    var get6: Rows.AffixRow;
                    get6 = Data.affix.byId.get("MiracleOfLife");
                    var propsPower: Dynamic;
                    propsPower = get6.props.power;
                    var var141: Float;
                    var var34: libs.Rand;
                    var34 = null;
                    var var139: Bool;
                    var139 = false;
                    if (propsPower == null) {
                        var141 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var141 = cast(propsPower, Float);
                            case TBool:
                                var141 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var var43: Array<Float>;
                                var43 = propsPower;
                                if (var43.length == 1) {
                                    if (var139 || Cdb.NO_RANDOM) {
                                        var141 = var43[0];
                                    } else {
                                        var var157: Float = var43[0];
                                        var var163: Float;
                                        if (var34 == null) {
                                            var163 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var168: Float = (var34.seed * 16807.0) % 2147483647.0;
                                            var34.seed = var168;
                                            var163 = 0.9 + ((Std.int(var168) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var180: Float = var157 * var163;
                                        var141 = (Type.typeof(var43[0]) == Type.ValueType.TInt ? Std.int((var180 > 0.0 ? var180 + 0.5 : (var180 < 0.0 ? var180 - 0.5 : 0.0))) : var180);
                                    }
                                } else {
                                    if (var139) {
                                        var141 = (var43[0] + var43[1]) * 0.5;
                                    } else {
                                        if (var34 == null) {
                                            var var211: Float = var43[0];
                                            var var217: Float = var43[1];
                                            var141 = var211 + Math.random() * (var217 - var211);
                                        } else {
                                            var var227: Float = var43[0];
                                            var var235: Float = (var34.seed * 16807.0) % 2147483647.0;
                                            var34.seed = var235;
                                            var141 = var227 + ((Std.int(var235) & 1073741823) : Int) % 10007 / 10007.0 * (var43[1] - var227);
                                        }
                                    }
                                }
                            case TClass(String):
                                var141 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                var141 = 0.0;
                        }
                    }
                    var var266: Int;
                    var266 = Std.int((var141 > 0.0 ? var141 + 0.5 : (var141 < 0.0 ? var141 - 0.5 : 0.0)));
                    var hero2: en.Hero;
                    hero2 = pr.Game.ME.hero;
                    var var268: Int;
                    var268 = 0;
                    var var269: Int = var266;
                    while (var268 < var269) {
                        var268++;
                        var create2: en.mob.S_HeroChicken;
                        create2 = (cast en.Mob.create(get4.id, ice._level, ice.cx, ice.cy, Std.int((ice.brutalityTier + ice.survivalTier + ice.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero2.addSideKick(create2);
                        create2.set_team(hero2._team);
                        create2.parent = hero2;
                        create2.dx = 0.2 * hero2.dir;
                        create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                    }
                }
                if (ice.explodeSound != null) {
                    ice._level.lAudio.playEventAt(ice.explodeSound, (ice.cx + ice.xr) * 24.0, (ice.cy + ice.yr) * 24.0 - ice.hei * 0.5, null, null, null);
                }
                ice.destroy();
            }
            (cast this.owner : en.Hero).removeAffects(this.aff);
            (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        }
    }
}
