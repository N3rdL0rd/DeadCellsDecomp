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
        var iceArmors: Array<pow.IceArmor> = ([] : Array<pow.IceArmor>);
        for (runningPower in (cast o._level.getRunningPowers(pow.IceArmor, o, i, ([] : Array<Power>)) : Array<pow.IceArmor>)) {
            if (runningPower != this) {
                iceArmors.push(runningPower);
            }
        }
        var runningPowers: Array<pow.IceArmor> = iceArmors;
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
            var itemData: Rows.ItemRow2;
            var enumParam: String;
            if (this.item == null) {
                itemData = null;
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
                            enumParam = enumParam196;
                        case Active(enumParam197):
                            enumParam = enumParam197;
                        case Talisman(enumParam198):
                            enumParam = enumParam198;
                        case BagItem(enumParam199):
                            enumParam = enumParam199;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam200):
                            enumParam = enumParam200;
                        case PreciousLoot(enumParam201):
                            enumParam = enumParam201;
                        case Meta(enumParam202):
                            enumParam = enumParam202;
                        case Perk(enumParam203):
                            enumParam = enumParam203;
                        case Skin(enumParam204):
                            enumParam = enumParam204;
                        case Head(enumParam205):
                            enumParam = enumParam205;
                        case Aspect(enumParam206):
                            enumParam = enumParam206;
                        case BossRushStatueUnlock(enumParam207):
                            enumParam = enumParam207;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var castTime: Null<Float> = itemData.props.castTime;
            if (castTime != null && !(0.0 >= cast(castTime, Float))) {
                this.owner.spr.get_anim().play("headPopStart", null, null);
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                var speed: Float;
                speed = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = speed;
                }
                this.owner.setAffectS(5, cast(castTime, Float));
                (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value: Float;
                cd2._setF(-1969225728, cast(castTime, Float) * this.cd.baseFps, false);
                var lAudio: LevelAudio;
                lAudio = this.owner._level.lAudio;
                var loadCache: hxd.res.Sound;
                loadCache = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/magic_cast1.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var owner3: Entity;
                owner3 = this.owner;
                var owner2: Entity;
                owner2 = this.owner;
                lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, null, null, null);
            } else {
                this.setArmor();
            }
            var value2: Float;
            if (this.item.hasAffix("WhiteWalker")) {
                value2 = 99999.0;
            } else {
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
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
                                enumParam = enumParam208;
                            case Active(enumParam209):
                                enumParam = enumParam209;
                            case Talisman(enumParam210):
                                enumParam = enumParam210;
                            case BagItem(enumParam211):
                                enumParam = enumParam211;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam212):
                                enumParam = enumParam212;
                            case PreciousLoot(enumParam213):
                                enumParam = enumParam213;
                            case Meta(enumParam214):
                                enumParam = enumParam214;
                            case Perk(enumParam215):
                                enumParam = enumParam215;
                            case Skin(enumParam216):
                                enumParam = enumParam216;
                            case Head(enumParam217):
                                enumParam = enumParam217;
                            case Aspect(enumParam218):
                                enumParam = enumParam218;
                            case BossRushStatueUnlock(enumParam219):
                                enumParam = enumParam219;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item4._itemData);
                }
                value2 = cast(castTime, Float) + super.getModifiedDuration(cast(itemData2.props.duration2, Float));
            }
            super.setDurationS(value2);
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
        var modifiedDuration: Float;
        if (this.item.hasAffix("WhiteWalker")) {
            modifiedDuration = 99999.0;
        } else {
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem;
                item = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam117):
                            enumParam = enumParam117;
                        case Active(enumParam118):
                            enumParam = enumParam118;
                        case Talisman(enumParam119):
                            enumParam = enumParam119;
                        case BagItem(enumParam120):
                            enumParam = enumParam120;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam121):
                            enumParam = enumParam121;
                        case PreciousLoot(enumParam122):
                            enumParam = enumParam122;
                        case Meta(enumParam123):
                            enumParam = enumParam123;
                        case Perk(enumParam124):
                            enumParam = enumParam124;
                        case Skin(enumParam125):
                            enumParam = enumParam125;
                        case Head(enumParam126):
                            enumParam = enumParam126;
                        case Aspect(enumParam127):
                            enumParam = enumParam127;
                        case BossRushStatueUnlock(enumParam128):
                            enumParam = enumParam128;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
            }
            modifiedDuration = super.getModifiedDuration(cast(itemData.props.duration2, Float));
        }
        owner5.setAffectS(124, modifiedDuration, this.item.permanentId, null);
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
                var value: Float;
                cd2._setF(973078528, 99999.0 * ice.cd.baseFps, false);
                ice.onTrigger();
                if (ice.hasReceivedAffix("OilDeploy")) {
                    var inf2: Rows.AffixRow;
                    inf2 = Data.affix.byId.get("OilDeploy");
                    Bresenham.iterateDisc(ice.cx, ice.cy, Std.int(cast(inf2.props.radius, Float)), (inf, var2) -> {
        if (sourceGrenade.sightCheckCase(inf, var2, (null : Null<Int>))) {
            sourceGrenade._level.addAreaAffectS(inf, var2, cast(inf2.props.aoeDuration, Float), 94, cast(inf2.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
                }
                if (ice.hasReceivedAffix("PoisonDeploy")) {
                    var inf2: Rows.AffixRow;
                    inf2 = Data.affix.byId.get("PoisonDeploy");
                    Bresenham.iterateDisc(ice.cx, ice.cy, Std.int(cast(inf2.props.radius, Float)), (inf, var2) -> {
        if (sourceGrenade.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var level2: pr.Level = sourceGrenade._level;
            var value2: Float = 0.7 + Math.random() * 0.5;
            var value3: Float = (sourceGrenade.brutalityTier + sourceGrenade.survivalTier + sourceGrenade.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value2 * cast(inf2.props.aoeDuration, Float), 90, cast(inf2.props.duration, Float), Const.scaleHeroValueToTier(inf2.props.dps, Std.int(value3)) * sourceGrenade.dmgMul, null);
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
                    var propsPower2: Float;
                    var value3: libs.Rand;
                    value3 = null;
                    var flag: Bool;
                    flag = false;
                    if (propsPower == null) {
                        propsPower2 = 0.0;
                    } else {
                        var typeof: Type.ValueType;
                        typeof = Type.typeof(propsPower);
                        switch (typeof) {
                            case TInt, TFloat:
                                propsPower2 = cast(propsPower, Float);
                            case TBool:
                                propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var propsPower3: Array<Float>;
                                propsPower3 = propsPower;
                                if (propsPower3.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        propsPower2 = propsPower3[0];
                                    } else {
                                        var propsPower4: Float = propsPower3[0];
                                        var value4: Float;
                                        if (value3 == null) {
                                            value4 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (value3.seed * 16807.0) % 2147483647.0;
                                            value3.seed = seed;
                                            value4 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value5: Float = propsPower4 * value4;
                                        propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    }
                                } else {
                                    if (flag) {
                                        propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                    } else {
                                        if (value3 == null) {
                                            var propsPower5: Float = propsPower3[0];
                                            var propsPower6: Float = propsPower3[1];
                                            propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                        } else {
                                            var propsPower7: Float = propsPower3[0];
                                            var seed2: Float = (value3.seed * 16807.0) % 2147483647.0;
                                            value3.seed = seed2;
                                            propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                propsPower2 = 0.0;
                        }
                    }
                    var n: Int;
                    n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                    var hero: en.Hero;
                    hero = pr.Game.ME.hero;
                    var n2: Int;
                    n2 = 0;
                    var n3: Int = n;
                    while (n2 < n3) {
                        n2++;
                        var create: en.mob.S_HeroChicken;
                        create = (cast en.Mob.create(get4.id, ice._level, ice.cx, ice.cy, Std.int((ice.brutalityTier + ice.survivalTier + ice.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero.addSideKick(create);
                        create.set_team(hero._team);
                        create.parent = hero;
                        create.dx = 0.2 * hero.dir;
                        create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
