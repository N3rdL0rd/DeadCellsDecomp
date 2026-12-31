// This file has been completely decompiled.
package tool.hero.activeSkills;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.data.GetText;
import pow.Shockwave;
import libs.misc.Bresenham;
import ui.LogManager;
import ui.hud.Skill;
import Power;
import tool.Cooldown.__ClosureCtx_22037;
import tool.Cooldown.Weapon;
import en.Active;

class BeheadedActiveSkillsManager extends tool.hero.HeroActiveSkillsManager {
    public var collectorSpinSpeedMul: Float;
    public var leechBuffSpeedMul: Float;
    public var wingsSpeedMul: Float;
    public var bubblePowers: Array<Power> = ([] : Array<Power>);

    public function new(h: en.Hero) {
        super(h);
        var activeSkills: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = ([] : Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>);
        activeSkills[1] = cast null;
        this.activeSkills = cast activeSkills;
        var id = 0;
        var count = this.activeSkills.length;
        while (id < count) {
            var slot = id++;
            this.activeSkills[slot] = new tool.hero.HeroActiveSkillsManager.HeroActiveSkill(slot);
        }
        var passivePowers: Array<PassivePower> = ([] : Array<PassivePower>);
        passivePowers[1] = cast null;
        this.passivePowers = cast passivePowers;
    }

    public override function init(): Void {
        super.init();
        this.collectorSpinSpeedMul = cast((cast Data.item.byId.get("CollectorSpin") : Rows.ItemRow2).props.speed, Float);
        this.leechBuffSpeedMul = cast((cast Data.item.byId.get("LeechBuff") : Rows.ItemRow2).props.speed, Float);
        this.wingsSpeedMul = cast((cast Data.item.byId.get("Wings") : Rows.ItemRow2).props.speed, Float);
        for (as in this.activeSkills) {
            as.restoreTimers();
        }
    }

    public override function initSkills(): Void {
        this.activeSkills[0].key = 4;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_error_l.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.activeSkills[0].uiSnd = loadCache2;
        this.activeSkills[1].key = 5;
        var loadCache3: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_error_r.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.activeSkills[1].uiSnd = loadCache3;
    }

    public override function fixedUpdate(): Void {
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var hudSkill: Skill;
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill == null) {
                continue;
            }
            var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
            as = this.activeSkills[i];
            if (this.hero.inventory.getActiveOn(i) != null) {
                var asSkill: OldSkill;
                asSkill = as.skill;
                var cooldownS: Float;
                cooldownS = asSkill.framesToSec(asSkill.coolDownF);
                var asSkill2: OldSkill;
                asSkill2 = as.skill;
                var value: Float;
                value = asSkill2.coolDownF / asSkill2.coolDownMaxF;
                var cooldownRatio: Float;
                cooldownRatio = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                if (cooldownS >= 0.0) {
                    if (as.get_usesLeft() == 0) {
                        hudSkill.setCooldown(cooldownS, cooldownRatio);
                    } else {
                        hudSkill.setCooldown(0.0, 0.0);
                    }
                } else {
                    hudSkill.setCooldown(0.0, 0.0);
                }
            } else {
                hudSkill.cancelCooldown();
            }
            hudSkill.updateAmmo();
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var item: tool.InventItem;
            item = this.hero.inventory.getActiveOn(i);
            var flag: Bool;
            if (item != null) {
                var itemKind: tool.InventItemKind;
                itemKind = item.kind;
                var enumParam: String;
                switch (itemKind) {
                    case Weapon(enumParam137):
                        enumParam = enumParam137;
                    case Active(enumParam138):
                        enumParam = enumParam138;
                    case Talisman(enumParam139):
                        enumParam = enumParam139;
                    case BagItem(enumParam140):
                        enumParam = enumParam140;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam141):
                        enumParam = enumParam141;
                    case PreciousLoot(enumParam142):
                        enumParam = enumParam142;
                    case Meta(enumParam143):
                        enumParam = enumParam143;
                    case Perk(enumParam144):
                        enumParam = enumParam144;
                    case Skin(enumParam145):
                        enumParam = enumParam145;
                    case Head(enumParam146):
                        enumParam = enumParam146;
                    case Aspect(enumParam147):
                        enumParam = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        enumParam = enumParam148;
                }
                flag = enumParam == "BackDash";
            } else {
                flag = false;
            }
            if (flag) {
                var dashDir: Int;
                dashDir = (this.hero.cd.fastCheck.exists(-1975517184 | (item.permanentId & 2097151)) ? -1 : 1);
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.hero.cd.fastCheck.get(251658240 | (item.permanentId & 2097151));
                var frames: Float;
                if (get2 == null) {
                    frames = 0.0;
                } else {
                    frames = get2.frames;
                }
                var timeLeft: Float;
                timeLeft = frames / this.hero.cd.baseFps;
                var flag2: Bool;
                if (timeLeft > 0.0) {
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    var n: Int;
                    n = -1862270976 | (item.permanentId & 2097151);
                    var value: Float;
                    value = 0.01 * this.hero.cd.baseFps;
                    var flag3: Bool;
                    if (heroCd.fastCheck.exists(n)) {
                        flag3 = true;
                    } else {
                        heroCd._setF(n, value, false);
                        flag3 = false;
                    }
                    flag2 = !flag3;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var ratio: Float;
                    ratio = timeLeft / cast((cast Data.item.byId.get("BackDash") : Rows.ItemRow2).commonProps.autoTransformAfter, Float);
                    var colEarly: Int;
                    colEarly = 65792 * Math.round(255.0 * ratio);
                    var colLate: Int;
                    colLate = Math.round(255.0 * (1.0 - ratio));
                    var col: Int;
                    col = colEarly | colLate;
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var hero2: en.Hero;
                    hero2 = this.hero;
                    this.hero._level.fx.timeKeeperDash((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, 72.0, dashDir, 1.0, col);
                }
            }
        }
    }

    public function spawnGrenadeSkill(i: tool.InventItem, infos: Rows.ItemRow2): Void {
        var g: en.Grenade;
        var infosId: String = infos.id;
        switch (infosId) {
            case "ClusterBomb":
                var clusterBomb: en.gr.ClusterBomb = new en.gr.ClusterBomb(this.hero, i);
                clusterBomb.init();
                g = clusterBomb;
            case "ExplosiveGrenade":
                var explosive: en.gr.Explosive = new en.gr.Explosive(this.hero, i);
                explosive.init();
                g = explosive;
            case "FastGrenade":
                var fastGrenade: en.gr.FastGrenade = new en.gr.FastGrenade(this.hero, i);
                fastGrenade.init();
                g = fastGrenade;
            case "FireBomb":
                var fireBomb: en.gr.FireBomb = new en.gr.FireBomb(this.hero, i);
                fireBomb.init();
                g = fireBomb;
            case "HolyWater":
                var holyWater: en.gr.HolyWater = new en.gr.HolyWater(this.hero, i);
                holyWater.init();
                g = holyWater;
            case "IceBomb":
                var ice: en.gr.Ice = new en.gr.Ice(this.hero, i);
                ice.init();
                g = ice;
            case "MagnetGrenade":
                var magnet: en.gr.Magnet = new en.gr.Magnet(this.hero, i);
                magnet.init();
                g = magnet;
            case "OilBomb":
                var oilBomb: en.gr.OilBomb = new en.gr.OilBomb(this.hero, i);
                oilBomb.init();
                g = oilBomb;
            case "Pokebomb":
                var pokebomb: en.gr.Pokebomb = new en.gr.Pokebomb(this.hero, i);
                pokebomb.init();
                g = pokebomb;
            case "RootBomb":
                var rootBomb: en.gr.RootBomb = new en.gr.RootBomb(this.hero, i);
                rootBomb.init();
                g = rootBomb;
            case "SideBomb":
                var sideBomb: en.gr.SideBomb = new en.gr.SideBomb(this.hero, i);
                sideBomb.init();
                g = sideBomb;
            case "StunningGrenade":
                var stunning: en.gr.Stunning = new en.gr.Stunning(this.hero, i);
                stunning.init();
                g = stunning;
            default:
                g = null;
        }
        if (g == null) {
            throw "Unknown grenade: " + Std.string(i);
        }
        var relevantTierFor: Int = this.hero.getRelevantTierFor(i);
        g.setBrutalityTier(relevantTierFor);
        g.setSurvivalTier(relevantTierFor);
        g.setTacticTier(relevantTierFor);
        if (g.throwOnCreate) {
            g.throwClassic(true);
            this.hero._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_throw.wav", hxd.res.Sound); }) : hxd.res.Sound), g, null, null, null);
        }
        g.set_team(this.hero._team);
    }

    public function spawnSideKickSkill(i: tool.InventItem, infos: Rows.ItemRow2): Void {
        if (infos.props.mob == null) {
            throw "There is no sideKickMob given for " + Std.string(i);
        }
        var e: en.Mob = en.Mob.createSideKick(this.hero, (infos.props : Data.Item_props).mob.id, this.hero.cx, this.hero.cy - 1, this.hero.getRelevantTierFor(i));
        if (e == null) {
            throw "Unknown sidekick: " + Std.string(i);
        }
    }

    public function spawnDeployedTrapSkill(id: Int, i: tool.InventItem, infos: Rows.ItemRow2): Void {
        var decoyExplosion: Bool = false;
        var iKind: tool.InventItemKind = i.kind;
        var enumParam: String;
        switch (iKind) {
            case Weapon(enumParam249):
                enumParam = enumParam249;
            case Active(enumParam250):
                enumParam = enumParam250;
            case Talisman(enumParam251):
                enumParam = enumParam251;
            case BagItem(enumParam252):
                enumParam = enumParam252;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam253):
                enumParam = enumParam253;
            case PreciousLoot(enumParam254):
                enumParam = enumParam254;
            case Meta(enumParam255):
                enumParam = enumParam255;
            case Perk(enumParam256):
                enumParam = enumParam256;
            case Skin(enumParam257):
                enumParam = enumParam257;
            case Head(enumParam258):
                enumParam = enumParam258;
            case Aspect(enumParam259):
                enumParam = enumParam259;
            case BossRushStatueUnlock(enumParam260):
                enumParam = enumParam260;
        }
        if (enumParam == "Decoy") {
            var decoyMobs: Array<en.mob.Decoy> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 7928);
            if (decoyMobs.length > 0) {
                for (e in decoyMobs) {
                    e.kill();
                }
                decoyExplosion = true;
            }
        }
        if (decoyExplosion) {
            return;
        }
        for (otherGrenade in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 27854) : Array<en.gr.GrenadeSkill>)) {
            var activeSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.activeSkills[id];
            var entityCount: Int = activeSkill.countEntities();
            var maxUses: Int = activeSkill.maxUses;
            var grenadeCount: Int = 0;
            if (otherGrenade.item == i) {
                grenadeCount++;
                if (grenadeCount + entityCount >= maxUses) {
                    activeSkill.killEntities(entityCount);
                }
                if (grenadeCount >= maxUses) {
                    this.hero.cd._setF(482344960, 0.2 * this.hero.cd.baseFps, false);
                    return;
                }
            }
        }
        var g: en.gr.GrenadeSkill = new en.gr.GrenadeSkill(this.hero, i);
        g.init();
        var iKind2: tool.InventItemKind = i.kind;
        var enumParam2:String;
        switch (iKind2) {
            case Weapon(enumParam261):
                enumParam2 = enumParam261;
            case Active(enumParam262):
                enumParam2 = enumParam262;
            case Talisman(enumParam263):
                enumParam2 = enumParam263;
            case BagItem(enumParam264):
                enumParam2 = enumParam264;
            case __D_Passive:
                enumParam2 = null;
            case Consumable(enumParam265):
                enumParam2 = enumParam265;
            case PreciousLoot(enumParam266):
                enumParam2 = enumParam266;
            case Meta(enumParam267):
                enumParam2 = enumParam267;
            case Perk(enumParam268):
                enumParam2 = enumParam268;
            case Skin(enumParam269):
                enumParam2 = enumParam269;
            case Head(enumParam270):
                enumParam2 = enumParam270;
            case Aspect(enumParam271):
                enumParam2 = enumParam271;
            case BossRushStatueUnlock(enumParam272):
                enumParam2 = enumParam272;
        }
        if (enumParam2 == "PortableDoor") {
            g.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_etheral_door_deploy.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var value: Float = this.hero.dx + this.hero.dir * 0.3;
            var hero3: en.Hero = this.hero;
            var flag: Bool = hero3._level != null && (hero3._level == null ? null : hero3._level.map) != null && ((hero3._level == null ? null : hero3._level.map).hasColl(hero3.cx, hero3.cy + 1) && hero3.yr >= (hero3._level == null ? null : hero3._level.map).getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr) && hero3.dy == 0.0 || !hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero3._level == null ? null : hero3._level.map); var slopeX: Int = hero3.cx; var slopeY: Int = hero3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            g.throwFree(value, (flag ? -0.2 : -0.4));
        } else {
            g.throwClassic(false);
        }
        g.bounceY = 0.8;
        g.triggerOnWall = false;
        g.triggerOnGround = true;
        g.triggerOnTouchOpponent = infos.props.triggerOnHit == true;
        g.canTrigger = () -> {
            if (g.destroyed || !g.triggerOnTouchOpponent) {
                if (g.distToGroundCase() == 0.0 || infos.commonProps.deployTimer != null) {
                    return !Entity.isObstructed(g._level, g.cx, g.cy, this.hero);
                }
                return false;
            }
            return true;
        };
        g.onGroundBounce = function() {
            var typeof: Type.ValueType;
            var str: String;
            var get7: Array<Float>;
            var value2: Float;
            var value3: Float;
            var value4: Float;
            var value5: Float;
            var value6: Float;
            var value7: Float;
            var value8: Float;
            var value9: Float;
            if (g.canTrigger() && g.canTrigger() && !g.destroyed && !g.cd.fastCheck.exists(973078528)) {
                g.cd._setF(973078528, 99999.0 * g.cd.baseFps, false);
                g.onTrigger();
                if (g.hasReceivedAffix("OilDeploy")) {
                    var grenade:en.Grenade = g;
                    var get3: Rows.AffixRow = Data.affix.byId.get("OilDeploy");
                    Bresenham.iterateDisc(g.cx, g.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
                        if (grenade.sightCheckCase(inf, var2, (null:Null<Int>))) {
                            grenade._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
                        }
                        return;
                    });
                }
                if (g.hasReceivedAffix("PoisonDeploy")) {
                    var grenade:en.Grenade = g;
                    var get5: Rows.AffixRow = Data.affix.byId.get("PoisonDeploy");
                    Bresenham.iterateDisc(g.cx, g.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
                        if (grenade.sightCheckCase(inf, var2, (null:Null<Int>))) {
                            var iKind2: pr.Level = grenade._level;
                            var value10: Float = 0.7 + Math.random() * 0.5;
                            var value11: Float = (grenade.brutalityTier + grenade.survivalTier + grenade.tacticTier) / 3.0;
                            iKind2.addAreaAffectS(inf, var2, value10 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value11)) * grenade.dmgMul, null);
                        }
                        return;
                    });
                }
                if (g.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                    var get4: Rows.MobRow = Data.mob.byId.get("S_HeroChicken");
                    var get6: Rows.AffixRow = Data.affix.byId.get("MiracleOfLife");
                    var propsPower: Dynamic = get6.props.power;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    var propsPower2: Float;
                    if (propsPower == null) {
                        propsPower2 = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                propsPower2 = cast(propsPower, Float);
                            case TBool:
                                propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float> = propsPower;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        propsPower2 = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        propsPower2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        propsPower2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            propsPower2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            propsPower2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                propsPower2 = 0.0;
                        }
                    }
                    var n: Int = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                    var hero2: en.Hero = pr.Game.ME.hero;
                    for (idx in 0...n) {
                        var create: en.mob.S_HeroChicken = (cast en.Mob.create(get4.id, g._level, g.cx, g.cy, Std.int((g.brutalityTier + g.survivalTier + g.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero2.addSideKick(create);
                        create.set_team(hero2._team);
                        create.parent = hero2;
                        create.dx = 0.2 * hero2.dir;
                        create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                    }
                }
                if (g.explodeSound != null) {
                    g._level.lAudio.playEventAt(g.explodeSound, (g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, null, null, null);
                }
                g.destroy();
            }
        };
        g.onFixedUpdate = function() {
            var iKind: LevelMap;
            var levelMap: LevelMap;
            var gCx: Int;
            var n2: Int;
            var gYr: Float;
            var enumParam: LevelMap;
            var groundYr: Float;
            var levelMap2: LevelMap;
            var n3: Int;
            var n4: Int;
            var gDx: Float = g.dx;
            if ((gDx < 0.0 ? -gDx : gDx) < 0.2) {
                g.dx = g.dir * 0.2;
            }
            var flag2: Bool = g._level != null && (g._level == null ? null : g._level.map) != null && ((g._level == null ? null : g._level.map).hasColl(g.cx, g.cy + 1) && g.yr >= (g._level == null ? null : g._level.map).getGroundYr(g.cx, g.cy, g.xr, g.yr) && g.dy == 0.0 || !g.ignoreSlopes && Math.abs(g.dy) < 0.1 && ({ var slopeMap: LevelMap = (g._level == null ? null : g._level.map); var slopeX: Int = g.cx; var slopeY: Int = g.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag2 && g.dy == 0.0) {
                g.dy = -0.1;
            }
        };
        g.onTrigger = function():Void {
            var hero2: en.Hero = this.hero;
            var enumParam4: String;
            var enumParam3: String;
            if (hero2.life <= 0 || hero2.destroyed) {
                g.destroy();
                return;
            }
            var kind2: tool.InventItemKind = i.kind;
            switch (kind2) {
                case Weapon(enumParam2):
                    enumParam4 = enumParam2;
                case Active(var50):
                    enumParam4 = var50;
                case Talisman(var51):
                    enumParam4 = var51;
                case BagItem(flag):
                    enumParam4 = flag;
                case __D_Passive:
                    enumParam4 = null;
                case Consumable(var54):
                    enumParam4 = var54;
                case PreciousLoot(levelMap2):
                    enumParam4 = levelMap2;
                case Meta(var56):
                    enumParam4 = var56;
                case Perk(n3):
                    enumParam4 = n3;
                case Skin(n4):
                    enumParam4 = n4;
                case Head(var59):
                    enumParam4 = var59;
                case Aspect(var60):
                    enumParam4 = var60;
                case BossRushStatueUnlock(var61):
                    enumParam4 = var61;
            }
            var e: en.Active;
            if (enumParam4 == null) {
                e = en.Active.create(this.hero, g, i);
                this.activeSkills[id].registerEntity(e, true);
                this.hero._level.fx.activeDeployed((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 11510906);
            } else {
                var e1: en.inter.DarknessRemover;
                var door: en.inter.door.EtheralDoor;
                var propsCount: Null<Int>;
                switch (enumParam4) {
                    case "DarknessLantern":
                        if (i._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind3: tool.InventItemKind;
                            kind3 = i.kind;
                            switch (kind3) {
                                case Weapon(enumParam256):
                                    enumParam3 = enumParam256;
                                case Active(enumParam257):
                                    enumParam3 = enumParam257;
                                case Talisman(enumParam258):
                                    enumParam3 = enumParam258;
                                case BagItem(enumParam259):
                                    enumParam3 = enumParam259;
                                case __D_Passive:
                                    enumParam3 = null;
                                case Consumable(enumParam260):
                                    enumParam3 = enumParam260;
                                case PreciousLoot(enumParam261):
                                    enumParam3 = enumParam261;
                                case Meta(enumParam262):
                                    enumParam3 = enumParam262;
                                case Perk(enumParam263):
                                    enumParam3 = enumParam263;
                                case Skin(enumParam264):
                                    enumParam3 = enumParam264;
                                case Head(enumParam265):
                                    enumParam3 = enumParam265;
                                case Aspect(enumParam266):
                                    enumParam3 = enumParam266;
                                case BossRushStatueUnlock(enumParam267):
                                    enumParam3 = enumParam267;
                            }
                            var get2: Rows.ItemRow2;
                            get2 = dataItem.byId.get(enumParam3);
                            i._itemData = get2;
                        }
                        var inf = i._itemData;
                        var value11: Null<Bool> = false;
                        if (value11 == null) {
                            value11 = false;
                        }
                        e1 = new en.inter.DarknessRemover(this.hero._level, g.cx, g.cy, inf.props.range, value11);
                        e1.init();
                        e1.turnOn();
                        this.hero._level.fx.activeDeployed((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0, 16777088);
                    case "Decoy":
                        (new en.mob.Decoy(this.hero, g, i)).init();
                    case "PortableDoor":
                        door = new en.inter.door.EtheralDoor(this.hero._level, g.cx, g.cy, 0.5, i);
                        door.init();
                        this.hero._level.needReparsePlatforms(new tool.CPoint(door.cx, door.cy));
                        this.hero._level.fx.activeDeployed((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0, 12407783);
                    case "RootTrap":
                        var idx = 0;
                        var propCount = infos.props.count;
                        while (idx < cast(propCount, Int)) {
                            var j = idx++;
                            var tx:Float = g.cx - (cast(infos.props.count, Int) - 1) * 3 * 0.5 + j * 3;
                            var cx = Std.int(tx);
                            if (!g.sightCheckCase(cx, g.cy, (null:Null<Int>))) {
                                continue;
                            }
                            e = en.Active.create(this.hero, g, i);
                            e.setPosPixel(tx * 24.0, (e.cy + e.yr) * 24.0 - 1.0);
                            this.activeSkills[id].registerEntity(e);
                            this.hero._level.fx.activeDeployed((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 11510906);
                        }
                    default:
                        e = en.Active.create(this.hero, g, i);
                        this.activeSkills[id].registerEntity(e, true);
                        this.hero._level.fx.activeDeployed((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 11510906);
                }
            }
            g.destroy();
        };
        if (infos.commonProps.deployTimer != null) {
            g.cd._setF(369098752, cast(infos.commonProps.deployTimer, Float) * g.cd.baseFps, false);
        }
        this.hero._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_throw.wav", hxd.res.Sound); }) : hxd.res.Sound), g, null, null, null);
    }

    public function spawnPowerSkill(id: Int, i: tool.InventItem, infos: Rows.ItemRow2): Bool {
        var wasPet: Bool = false;
        if (i.hasTag("PetBuff")) {
            var isPetBuffed: Null<Bool> = en.Pet.tryToBuff(this.hero, i);
            var isPetMobBuffed: Null<Bool> = en.pet.PetMob.tryToBuff(this.hero, i);
            if (!cast(isPetBuffed, Bool) && !cast(isPetMobBuffed, Bool)) {
                if (isPetBuffed == null && isPetMobBuffed == null) {
                    this.hero.transformInventoryItem(i, null);
                } else {
                    super.resetCooldownForItem(i);
                }
            }
        } else {
            if (i.hasTag("Pet")) {
                wasPet = true;
                var infosId: String;
                infosId = infos.id;
                var e: en.Pet;
                var e2: en.pet.FlyingSword;
                var e3: en.pet.Owl;
                var tier: Int;
                var count: Int;
                var j: Int;
                var cat: en.mob.S_Cat;
                var fHardy: en.mob.S_ProtectorMushroom;
                var e5: en.pet.SpeedRunner;
                switch (infosId) {
                    case "Chicken":
                        e = en.Pet.find(this.hero, i);
                        if (e == null) {
                            var e1: en.pet.Chicken;
                            e1 = new en.pet.Chicken(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                            e1.init();
                            this.hero._level.fx.petSpawn(e1, 14504226);
                        } else {
                            e.buff(null);
                        }
                    case "FlyingSword":
                        e2 = new en.pet.FlyingSword(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                        e2.init();
                        this.hero._level.fx.petSpawn(e2, 15640081);
                    case "Owl":
                        e3 = new en.pet.Owl(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                        e3.init();
                        this.hero._level.fx.petSpawn(e3, 1175206);
                    case "SpawnAdultLilStaphy", "SpawnLilStaphy":
                        tier = this.hero.getRelevantTierFor(i);
                        count = 1;
                        if (i.hasAffix("Mitosis")) {
                            count = cast((cast Data.affix.byId.get("Mitosis") : Rows.AffixRow).props.count, Int);
                        }
                        j = 0;
                        while (j < count) {
                            j++;
                            var e4: en.mob.S_LilStaphy;
                            e4 = new en.mob.S_LilStaphy(this.hero._level, this.hero.cx, this.hero.cy, tier, tier, this.hero, i, count - 1);
                            e4.init();
                            this.hero._level.fx.petSpawn(e4, 15640081);
                        }
                    case "SpawnCat":
                        tier = this.hero.getRelevantTierFor(i);
                        cat = new en.mob.S_Cat(this.hero._level, this.hero.cx, this.hero.cy, tier, tier, this.hero, i);
                        cat.init();
                        this.hero._level.fx.petSpawn(cat, 15640081);
                    case "SpawnFriendlyHardy":
                        tier = this.hero.getRelevantTierFor(i);
                        fHardy = new en.mob.S_ProtectorMushroom(this.hero._level, this.hero.cx, this.hero.cy, tier, tier, this.hero, i);
                        fHardy.init();
                        this.hero._level.fx.petSpawn(fHardy, 14504226);
                        wasPet = false;
                    case "SpeedRunner":
                        e5 = new en.pet.SpeedRunner(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                        e5.init();
                        this.hero._level.fx.petSpawn(e5, 6895050);
                    default:
                        throw "No implementation for " + infos.id;
                }
            } else {
                var infosId2: String;
                infosId2 = infos.id;
                var n: Int;
                var runningPowers: Array<pow.CollectorSpin>;
                var activeSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
                var cdPerUseF: Null<Float>;
                var cdProgressF: Null<Float>;
                var gameLog: LogManager;
                var inlineL113: String;
                var iKind: tool.InventItemKind;
                var enumParam: String;
                var e6: pow.PolloPower;
                var hero: en.Hero;
                var heroController: tool.Controller.ControllerAccess;
                var n2: Int;
                var leftDeadZone: Null<Float>;
                var value: Float;
                switch (infosId2) {
                    case "BackBlink":
                        new pow.BackBlink(this.hero, i);
                    case "BackDash":
                        new pow.Dash(this.hero, i, true);
                    case "BatVolley":
                        new pow.BatVolley(this.hero, i);
                    case "BouncingStone":
                        new pow.BouncingStone(this.hero, i);
                    case "BubbleShieldPower":
                        new pow.BubbleShieldPower(this.hero, i);
                    case "BulletKiller":
                        new pow.BulletKiller(this.hero, i);
                    case "CollectorSpin":
                        n = 0;
                        runningPowers = cast this.hero._level.getRunningPowers(pow.CollectorSpin, this.hero, i, cast this.__atkRunningPowers);
                        while (true) {
                            if (n >= runningPowers.length) {
                                break;
                            }
                            var p: pow.CollectorSpin;
                            p = runningPowers[n];
                            n++;
                            if (p.item != i && !p.destroyed) {
                                p.destroyed = true;
                                if (!p.owner.destroyed && p.owner._level != null) {
                                    p.onEnd();
                                }
                            }
                        }
                        new pow.CollectorSpin(this.hero, i);
                    case "ComboMult":
                        new pow.ComboMult(this.hero, i);
                    case "DamageAura":
                        new pow.DamageAura(this.hero, i);
                    case "DamageBuff":
                        new pow.DamageBuff(this.hero, i);
                    case "Dash":
                        new pow.Dash(this.hero, i, false);
                    case "DiverseDeckCatalyst":
                        this.activatePassivePower("DiverseDeckCatalyst", id);
                    case "DiverseDeckElectro":
                        this.activatePassivePower("DiverseDeckElectro", id);
                    case "DiverseDeckJuggernaut":
                        this.activatePassivePower("DiverseDeckJuggernaut", id);
                    case "DiverseDeckWatcher":
                        this.activatePassivePower("DiverseDeckWatcher", id);
                    case "ExtraHeal":
                        new pow.ExtraHeal(this.hero, i);
                    case "FaceFlask":
                        new pow.FaceFlask(this.hero, i);
                    case "GardenerSickles":
                        new pow.GardenerSicklesPower(this.hero, i);
                    case "GiantWhistle":
                        new pow.GiantWhistle(this.hero, i);
                    case "Hook":
                        new pow.Hook(this.hero, i);
                    case "IceArmor":
                        new pow.IceArmor(this.hero, i);
                    case "Indulgence":
                        new pow.Indulgence(this.hero, i);
                    case "KnivesCircle":
                        new pow.KnivesCircle(this.hero, i);
                    case "LeechBuff":
                        this.activatePassivePower("LeechBuff", id);
                    case "LightningRod":
                        activeSkill = this.activeSkills[id];
                        cdPerUseF = null;
                        cdProgressF = null;
                        if (activeSkill.maxUses > 1) {
                            cdPerUseF = activeSkill.cdPerUseF;
                            cdProgressF = activeSkill.oldCdF;
                        }
                        new pow.LightningRod(this.hero, i, cdPerUseF, cdProgressF);
                    case "Map":
                        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_map_use.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                        this.hero._level.fx.dispShockWave(this.hero.get_headX(), this.hero.get_headY(), 240.0, null, null);
                        this.hero._level.game.hud.minimap.revealAll();
                        gameLog = this.hero._level.game.log;
                        inlineL113 = GetText.inlineL113(Lang.t, "Les secrets des Architectes vous ont été révélés.", null);
                        iKind = i.kind;
                        switch (iKind) {
                            case Weapon(enumParam501):
                                enumParam = enumParam501;
                            case Active(enumParam502):
                                enumParam = enumParam502;
                            case Talisman(enumParam503):
                                enumParam = enumParam503;
                            case BagItem(enumParam504):
                                enumParam = enumParam504;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam505):
                                enumParam = enumParam505;
                            case PreciousLoot(enumParam506):
                                enumParam = enumParam506;
                            case Meta(enumParam507):
                                enumParam = enumParam507;
                            case Perk(enumParam508):
                                enumParam = enumParam508;
                            case Skin(enumParam509):
                                enumParam = enumParam509;
                            case Head(enumParam510):
                                enumParam = enumParam510;
                            case Aspect(enumParam511):
                                enumParam = enumParam511;
                            case BossRushStatueUnlock(enumParam512):
                                enumParam = enumParam512;
                        }
                        gameLog.text(inlineL113, null, Assets.getItem(enumParam), null);
                    case "Pokecharge":
                        new pow.Pokecharge(this.hero, i);
                    case "PolloPower":
                        e6 = new pow.PolloPower(this.hero._level, this.hero.cx, this.hero.cy);
                        e6.init();
                        e6.setInfos(i);
                    case "RichterCross":
                        new pow.RichterCross(this.hero, i);
                    case "SeismicStomp":
                        hero = this.hero;
                        heroController = this.hero.controller;
                        if (Main.ME.options.invertPlayerMovements) {
                            n2 = -1;
                        } else {
                            n2 = 1;
                        }
                        heroController.getMovementSticks(true);
                        var shared12: Int = 12;
                        var shared10: Int = 10;
                        leftDeadZone = heroController.leftDeadZone;
                        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                            var parent3: tool.Controller = heroController.parent;

                            var primary: Int = parent3.get_bindings().primary[shared12];
                            var isDown: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary));
                            var isDown2: Bool;
                            if (!isDown) {
                                var secondary: Int = parent3.get_bindings().secondary[shared12];
                                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                    isDown2 = false;
                                } else {
                                    isDown2 = hxd.Key.isDown(secondary);
                                }
                            } else {
                                isDown2 = true;
                            }
                            var isDown3: Bool;
                            if (!isDown2) {
                                var third: Int = parent3.get_bindings().third[shared12];
                                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                                    isDown3 = false;
                                } else {
                                    isDown3 = hxd.Key.isDown(third);
                                }
                            } else {
                                isDown3 = true;
                            }
                            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[shared12]) && !parent3.padIsDown(parent3.get_bindings().padB[shared12])) || parent3.padIsDown(parent3.get_bindings().padC[shared12])) {
                                value = -1.0 * n2;
                            } else {
                                var parent2: tool.Controller = heroController.parent;

                                var primary2: Int = parent2.get_bindings().primary[shared10];
                                var isDown4: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isDown(primary2));
                                var isDown5: Bool;
                                if (!isDown4) {
                                    var secondary2: Int = parent2.get_bindings().secondary[shared10];
                                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                                        isDown5 = false;
                                    } else {
                                        isDown5 = hxd.Key.isDown(secondary2);
                                    }
                                } else {
                                    isDown5 = true;
                                }
                                var isDown6: Bool;
                                if (!isDown5) {
                                    var third2: Int = parent2.get_bindings().third[shared10];
                                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0) {
                                        isDown6 = false;
                                    } else {
                                        isDown6 = hxd.Key.isDown(third2);
                                    }
                                } else {
                                    isDown6 = true;
                                }
                                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[shared10]) && !parent2.padIsDown(parent2.get_bindings().padB[shared10])) || parent2.padIsDown(parent2.get_bindings().padC[shared10])) {
                                    value = 1.0 * n2;
                                } else {
                                    value = 0.0;
                                }
                            }
                        } else {
                            value = 0.0;
                        }
                        new pow.SeismicStomp(hero, i, value < 0.0, (null : tool.FxTileCache.FxTile), (null : tool.FxTileCache.FxTile));
                    case "Shockwave":
                        new Shockwave(this.hero, i);
                    case "SlowOrb":
                        new pow.SlowOrb(this.hero, i);
                    case "SmokeBomb":
                        new pow.SmokeBomb(this.hero, i);
                    case "Taunt":
                        new pow.Taunt(this.hero, i);
                    case "TimeDistorsion":
                        new pow.TimeDistorsion(this.hero, i);
                    case "Tornado":
                        super.interruptPowers(pow.Tornado);
                        new pow.Tornado(this.hero, i);
                    case "ToxicCloud":
                        new pow.ToxicCloud(this.hero, i);
                    case "Wings":
                        if (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0) {
                            super.interruptPowers(pow.Wings);
                        } else {
                            new pow.Wings(this.hero, i);
                        }
                    default:
                        throw "No implementation for " + infos.id;
                }
            }
        }
        return wasPet;
    }

    public override function useSkillItem(id: Int, i: tool.InventItem): Void {
        var enumParam: String;
        switch (i.kind) {
            case Weapon(enumParam53):
                enumParam = enumParam53;
            case Active(enumParam54):
                enumParam = enumParam54;
            case Talisman(enumParam55):
                enumParam = enumParam55;
            case BagItem(enumParam56):
                enumParam = enumParam56;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam57):
                enumParam = enumParam57;
            case PreciousLoot(enumParam58):
                enumParam = enumParam58;
            case Meta(enumParam59):
                enumParam = enumParam59;
            case Perk(enumParam60):
                enumParam = enumParam60;
            case Skin(enumParam61):
                enumParam = enumParam61;
            case Head(enumParam62):
                enumParam = enumParam62;
            case Aspect(enumParam63):
                enumParam = enumParam63;
            case BossRushStatueUnlock(enumParam64):
                enumParam = enumParam64;
        }
        var enumParam2: String = "CollectorSpin";
        if (enumParam != "CollectorSpin") {
            super.interruptPowers(pow.CollectorSpin);
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam65):
                    enumParam2 = enumParam65;
                case Active(enumParam66):
                    enumParam2 = enumParam66;
                case Talisman(enumParam67):
                    enumParam2 = enumParam67;
                case BagItem(enumParam68):
                    enumParam2 = enumParam68;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam69):
                    enumParam2 = enumParam69;
                case PreciousLoot(enumParam70):
                    enumParam2 = enumParam70;
                case Meta(enumParam71):
                    enumParam2 = enumParam71;
                case Perk(enumParam72):
                    enumParam2 = enumParam72;
                case Skin(enumParam73):
                    enumParam2 = enumParam73;
                case Head(enumParam74):
                    enumParam2 = enumParam74;
                case Aspect(enumParam75):
                    enumParam2 = enumParam75;
                case BossRushStatueUnlock(enumParam76):
                    enumParam2 = enumParam76;
            }
            i._itemData = dataItem.byId.get(enumParam2);
        }
        var infos: Rows.ItemRow2 = i._itemData;
        var wasPet: Bool = false;
        var infosGroup: Int = infos.group;
        switch (infosGroup) {
            case 0:
                this.spawnDeployedTrapSkill(id, i, infos);
            case 1:
                this.spawnGrenadeSkill(i, infos);
            case 2:
                this.spawnSideKickSkill(i, infos);
            case 3:
                wasPet = this.spawnPowerSkill(id, i, infos);
            default:
                throw "Invalid item: " + Std.string(i);
        }
        if (wasPet || i.hasTag("ManualCooldown")) {
            super.resetCooldownForItem(i);
        }
    }

    public function activatePassivePower(k: String, id: Int): Void {
        var passivePower: PassivePower = this.passivePowers[id];
        var flag: Bool;
        if (passivePower != null) {
            var itemData: Rows.ItemRow2;
            if (passivePower.item == null) {
                itemData = null;
            } else {
                var passivePowerItem: tool.InventItem;
                passivePowerItem = passivePower.item;
                if (passivePowerItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = passivePowerItem.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam37):
                            enumParam = enumParam37;
                        case Active(enumParam38):
                            enumParam = enumParam38;
                        case Talisman(enumParam39):
                            enumParam = enumParam39;
                        case BagItem(enumParam40):
                            enumParam = enumParam40;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam41):
                            enumParam = enumParam41;
                        case PreciousLoot(enumParam42):
                            enumParam = enumParam42;
                        case Meta(enumParam43):
                            enumParam = enumParam43;
                        case Perk(enumParam44):
                            enumParam = enumParam44;
                        case Skin(enumParam45):
                            enumParam = enumParam45;
                        case Head(enumParam46):
                            enumParam = enumParam46;
                        case Aspect(enumParam47):
                            enumParam = enumParam47;
                        case BossRushStatueUnlock(enumParam48):
                            enumParam = enumParam48;
                    }
                    passivePowerItem._itemData = dataItem.byId.get(enumParam);
                }
                itemData = passivePowerItem._itemData;
            }
            flag = itemData.id == k;
        } else {
            flag = false;
        }
        if (flag) {
            passivePower.doActive();
        }
    }

    public override function canUseActiveSkill(id: Int): Bool {
        if (!super.canUseActiveSkill(id)) {
            return false;
        }
        var i: tool.InventItem = this.hero.inventory.getActiveOn(id);
        var enumParam: String;
        switch (i.kind) {
            case Weapon(enumParam261):
                enumParam = enumParam261;
            case Active(enumParam262):
                enumParam = enumParam262;
            case Talisman(enumParam263):
                enumParam = enumParam263;
            case BagItem(enumParam264):
                enumParam = enumParam264;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam265):
                enumParam = enumParam265;
            case PreciousLoot(enumParam266):
                enumParam = enumParam266;
            case Meta(enumParam267):
                enumParam = enumParam267;
            case Perk(enumParam268):
                enumParam = enumParam268;
            case Skin(enumParam269):
                enumParam = enumParam269;
            case Head(enumParam270):
                enumParam = enumParam270;
            case Aspect(enumParam271):
                enumParam = enumParam271;
            case BossRushStatueUnlock(enumParam272):
                enumParam = enumParam272;
        }
        var enumParam2: String = "CollectorSpin";
        if (enumParam == "CollectorSpin" && this.hero._level != null && this.hero._level.getRunningPowers(pow.CollectorSpin, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            if (this.hero.cells <= pow.CollectorSpin.getCellsNeeded()) {
                var hero3: en.Hero;
                hero3 = this.hero;
                var hero2: en.Hero;
                hero2 = this.hero;
                this.hero._level.fx.refusal((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, null);
                return false;
            }
        }
        switch (i.kind) {
            case Weapon(enumParam273):
                enumParam2 = enumParam273;
            case Active(enumParam274):
                enumParam2 = enumParam274;
            case Talisman(enumParam275):
                enumParam2 = enumParam275;
            case BagItem(enumParam276):
                enumParam2 = enumParam276;
            case __D_Passive:
                enumParam2 = null;
            case Consumable(enumParam277):
                enumParam2 = enumParam277;
            case PreciousLoot(enumParam278):
                enumParam2 = enumParam278;
            case Meta(enumParam279):
                enumParam2 = enumParam279;
            case Perk(enumParam280):
                enumParam2 = enumParam280;
            case Skin(enumParam281):
                enumParam2 = enumParam281;
            case Head(enumParam282):
                enumParam2 = enumParam282;
            case Aspect(enumParam283):
                enumParam2 = enumParam283;
            case BossRushStatueUnlock(enumParam284):
                enumParam2 = enumParam284;
        }
        var enumParam3: String = "ExtraHeal";
        if (enumParam2 == "ExtraHeal" && this.hero._level != null && this.hero._level.getRunningPowers(pow.ExtraHeal, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var hero4: en.Hero = this.hero;
            var hero5: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero4.cx + hero4.xr) * 24.0, (hero5.cy + hero5.yr) * 24.0 - hero5.hei * 0.5, null);
            return false;
        }
        switch (i.kind) {
            case Weapon(enumParam285):
                enumParam3 = enumParam285;
            case Active(enumParam286):
                enumParam3 = enumParam286;
            case Talisman(enumParam287):
                enumParam3 = enumParam287;
            case BagItem(enumParam288):
                enumParam3 = enumParam288;
            case __D_Passive:
                enumParam3 = null;
            case Consumable(enumParam289):
                enumParam3 = enumParam289;
            case PreciousLoot(enumParam290):
                enumParam3 = enumParam290;
            case Meta(enumParam291):
                enumParam3 = enumParam291;
            case Perk(enumParam292):
                enumParam3 = enumParam292;
            case Skin(enumParam293):
                enumParam3 = enumParam293;
            case Head(enumParam294):
                enumParam3 = enumParam294;
            case Aspect(enumParam295):
                enumParam3 = enumParam295;
            case BossRushStatueUnlock(enumParam296):
                enumParam3 = enumParam296;
        }
        var enumParam4: String = "LeechBuff";
        if (enumParam3 == "LeechBuff" && this.hero.life == 1) {
            var hero6: en.Hero = this.hero;
            var hero7: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero6.cx + hero6.xr) * 24.0, (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5, null);
            return false;
        }
        switch (i.kind) {
            case Weapon(enumParam297):
                enumParam4 = enumParam297;
            case Active(enumParam298):
                enumParam4 = enumParam298;
            case Talisman(enumParam299):
                enumParam4 = enumParam299;
            case BagItem(enumParam300):
                enumParam4 = enumParam300;
            case __D_Passive:
                enumParam4 = null;
            case Consumable(enumParam301):
                enumParam4 = enumParam301;
            case PreciousLoot(enumParam302):
                enumParam4 = enumParam302;
            case Meta(enumParam303):
                enumParam4 = enumParam303;
            case Perk(enumParam304):
                enumParam4 = enumParam304;
            case Skin(enumParam305):
                enumParam4 = enumParam305;
            case Head(enumParam306):
                enumParam4 = enumParam306;
            case Aspect(enumParam307):
                enumParam4 = enumParam307;
            case BossRushStatueUnlock(enumParam308):
                enumParam4 = enumParam308;
        }
        var enumParam5: String = "GardenerSickles";
        if (enumParam4 == "GardenerSickles" && this.hero._level != null && this.hero._level.getRunningPowers(pow.GardenerSicklesPower, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var hero8: en.Hero = this.hero;
            var hero9: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero8.cx + hero8.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, null);
            return false;
        }
        switch (i.kind) {
            case Weapon(enumParam309):
                enumParam5 = enumParam309;
            case Active(enumParam310):
                enumParam5 = enumParam310;
            case Talisman(enumParam311):
                enumParam5 = enumParam311;
            case BagItem(enumParam312):
                enumParam5 = enumParam312;
            case __D_Passive:
                enumParam5 = null;
            case Consumable(enumParam313):
                enumParam5 = enumParam313;
            case PreciousLoot(enumParam314):
                enumParam5 = enumParam314;
            case Meta(enumParam315):
                enumParam5 = enumParam315;
            case Perk(enumParam316):
                enumParam5 = enumParam316;
            case Skin(enumParam317):
                enumParam5 = enumParam317;
            case Head(enumParam318):
                enumParam5 = enumParam318;
            case Aspect(enumParam319):
                enumParam5 = enumParam319;
            case BossRushStatueUnlock(enumParam320):
                enumParam5 = enumParam320;
        }
        var enumParam6: String = "DamageAura";
        if (enumParam5 == "DamageAura" && this.hero._level != null && this.hero._level.getRunningPowers(pow.DamageAura, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var hero10: en.Hero = this.hero;
            var hero11: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero10.cx + hero10.xr) * 24.0, (hero11.cy + hero11.yr) * 24.0 - hero11.hei * 0.5, null);
            return false;
        }
        switch (i.kind) {
            case Weapon(enumParam321):
                enumParam6 = enumParam321;
            case Active(enumParam322):
                enumParam6 = enumParam322;
            case Talisman(enumParam323):
                enumParam6 = enumParam323;
            case BagItem(enumParam324):
                enumParam6 = enumParam324;
            case __D_Passive:
                enumParam6 = null;
            case Consumable(enumParam325):
                enumParam6 = enumParam325;
            case PreciousLoot(enumParam326):
                enumParam6 = enumParam326;
            case Meta(enumParam327):
                enumParam6 = enumParam327;
            case Perk(enumParam328):
                enumParam6 = enumParam328;
            case Skin(enumParam329):
                enumParam6 = enumParam329;
            case Head(enumParam330):
                enumParam6 = enumParam330;
            case Aspect(enumParam331):
                enumParam6 = enumParam331;
            case BossRushStatueUnlock(enumParam332):
                enumParam6 = enumParam332;
        }
        if (enumParam6 == "BouncingStone" && this.hero._level != null && this.hero._level.getRunningPowers(pow.BouncingStone, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            super.hudGetSkillPower(id).highlight(16711680, 0.3);
            return false;
        }
        return true;
    }

    public override function hasAnySpeedBuff(): Bool {
        if (!super.hasAnySpeedBuff()) {
            return this.hero.affects[78].length > 0;
        }
        return true;
    }

    public override function speedBuffTimeLeftS(): Float {
        var speedBuffTimeLeftS2: Float = super.speedBuffTimeLeftS();
        var highestAffectDurationS: Float = this.hero.getHighestAffectDurationS(78);
        return (highestAffectDurationS < speedBuffTimeLeftS2 ? speedBuffTimeLeftS2 : highestAffectDurationS);
    }

    public override function getRunSpeedMul(): Float {
        var runSpeedMul: Float = super.getRunSpeedMul();
        var collectorSpinSpeedMul: Float = (this.hero.affects[62].length > 0 ? this.collectorSpinSpeedMul : 0.0);
        var value: Float = runSpeedMul + collectorSpinSpeedMul;
        var leechBuffSpeedMul: Float = (this.hero.affects[78].length > 0 ? this.leechBuffSpeedMul : 0.0);
        var value2: Float = value + leechBuffSpeedMul;
        var wingsSpeedMul: Float = (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0 ? this.wingsSpeedMul : 0.0);
        return value2 + wingsSpeedMul;
    }

    public override function getDodgeSpeedMul(): Float {
        var dodgeSpeedMul: Float = super.getDodgeSpeedMul();
        var leechBuffSpeedMul: Float = (this.hero.affects[78].length > 0 ? this.leechBuffSpeedMul : 0.0);
        var value: Float = dodgeSpeedMul + leechBuffSpeedMul;
        var wingsSpeedMul: Float = (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0 ? this.wingsSpeedMul : 0.0);
        return value + wingsSpeedMul;
    }

    public override function getClimbSpeedMul(): Float {
        var climbSpeedMul: Float = super.getClimbSpeedMul();
        var leechBuffSpeedMul: Float = (this.hero.affects[78].length > 0 ? this.leechBuffSpeedMul : 0.0);
        var value: Float = climbSpeedMul + leechBuffSpeedMul;
        var wingsSpeedMul: Float = (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0 ? this.wingsSpeedMul : 0.0);
        return value + wingsSpeedMul;
    }

    public override function onTryApplyAttackResult(a: tool.atk.AttackData): Bool {
        this.hero._level.getRunningPowers(pow.BubbleShieldPower, this.hero, null, cast this.bubblePowers);
        if (this.bubblePowers.length > 0) {
            for (p in this.bubblePowers) {
                (cast p : pow.BubbleShieldPower).applyOwnerAttackResult(a);
            }
            this.hero.setAffectS(29, 0.05);
            return false;
        }
        if (this.applyAttackResultOnIceArmor(a)) {
            return false;
        }
        return super.onTryApplyAttackResult(a);
    }

    public function applyAttackResultOnIceArmor(a: tool.atk.AttackData): Bool {
        if (this.hero.affects[124].length <= 0 || a.hitResult == HitResult.Block) {
            return false;
        }
        var iceArmorPowers: Array<pow.IceArmor> = cast this.hero._level.getRunningPowers(pow.IceArmor, this.hero, null, ([] : Array<Power>));
        if (iceArmorPowers.length == 0) {
            this.hero.removeAllAffects(124);
        } else {
            var oldestPower: pow.IceArmor = iceArmorPowers[0];
            for (p in iceArmorPowers) {
                if (p.aff.t < oldestPower.aff.t) {
                    oldestPower = p;
                }
            }
            if (!oldestPower.destroyed) {
                oldestPower.destroyed = true;
                if (!oldestPower.owner.destroyed && oldestPower.owner._level != null) {
                    oldestPower.onEnd();
                }
            }
            var s: OldSkill = super.getOldSkill(oldestPower.item);
            if (s != null) {
                var oldestPowerItem: tool.InventItem;
                oldestPowerItem = oldestPower.item;
                if (oldestPowerItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = oldestPowerItem.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam133):
                            enumParam = enumParam133;
                        case Active(enumParam134):
                            enumParam = enumParam134;
                        case Talisman(enumParam135):
                            enumParam = enumParam135;
                        case BagItem(enumParam136):
                            enumParam = enumParam136;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam137):
                            enumParam = enumParam137;
                        case PreciousLoot(enumParam138):
                            enumParam = enumParam138;
                        case Meta(enumParam139):
                            enumParam = enumParam139;
                        case Perk(enumParam140):
                            enumParam = enumParam140;
                        case Skin(enumParam141):
                            enumParam = enumParam141;
                        case Head(enumParam142):
                            enumParam = enumParam142;
                        case Aspect(enumParam143):
                            enumParam = enumParam143;
                        case BossRushStatueUnlock(enumParam144):
                            enumParam = enumParam144;
                    }
                    oldestPowerItem._itemData = dataItem.byId.get(enumParam);
                }
                var secToFrames: Float;
                secToFrames = s.secToFrames(cast(oldestPowerItem._itemData.props.lock, Float));
                s.coolDownF = secToFrames;
                s.onSetCooldown(secToFrames);
            }
        }
        if (a.source != null && (Std.is(a.source, en.ltrap.Spikes) || Std.is(a.source, en.ltrap.AutoRetractableSpikes) || Std.is(a.source, en.ltrap.RetractableSpikes) || Std.is(a.source, en.ltrap.TriggeredSpikes))) {
            var heroCd: tool.Cooldown = this.hero.cd;
            heroCd._setF(1826619392, (cast 2) * this.hero.cd.baseFps, false);
            this.hero.bumpAwayFrom(a.source, 1.5, null);
        }
        return true;
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        if (k == "LeechBuffEnd") {
            var hero: en.Hero = this.hero;
            hero.customStatuses.remove("affectLeech");
            hero.refreshIcons();
        }
    }
}
