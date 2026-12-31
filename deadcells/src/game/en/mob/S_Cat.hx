// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_13756;
import tool.Cooldown.__ClosureCtx_13761;
import tool.Cooldown.__ClosureCtx_13763;
import tool.Cooldown.Weapon;
import en.Active;

class S_Cat extends en.pet.PetMob {
    public static var heroHasCatAttached: Bool;
    @:generated public static var __eclids: Array<Int> = [39194, 35936, 32068, 38538];

    @:s public var attached: Bool;
    @:s public var maxDistFromParent: Float;
    public var furySkill: OldSkill;
    public var furySkillInf: Rows.MobSkillRow;
    public var furySkillArea: tool.Area;
    public var randomClawSkill: OldSkill;
    public var randomClawSkillFollowUp: OldSkill;
    public var randomClawSkillArea: tool.Area;
    public var randomClawSkillAreaDetect: tool.Area;
    public var randomClawSkillB: OldSkill;
    public var randomClawSkillBArea: tool.Area;
    public var statusMultiplier: Float = 1.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem) {
        var enumParam: String;
        super(lvl, x, y, "S_Cat", dmgTier, lifeTier, parent, item);
        this.hei = 24.0;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam55):
                    enumParam = enumParam55;
                case Active(enumParam56):
                    enumParam = enumParam56;
                case Talisman(enumParam57):
                    enumParam = enumParam57;
                case BagItem(enumParam58):
                    enumParam = enumParam58;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam59):
                    enumParam = enumParam59;
                case PreciousLoot(enumParam60):
                    enumParam = enumParam60;
                case Meta(enumParam61):
                    enumParam = enumParam61;
                case Perk(enumParam62):
                    enumParam = enumParam62;
                case Skin(enumParam63):
                    enumParam = enumParam63;
                case Head(enumParam64):
                    enumParam = enumParam64;
                case Aspect(enumParam65):
                    enumParam = enumParam65;
                case BossRushStatueUnlock(enumParam66):
                    enumParam = enumParam66;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        this.maxDistFromParent = cast(item._itemData.props.distance, Float);
        super.setAffectS(5, 99999.0);
        super.setAffectS(84, 99999.0);
        this.ignoreDetection = true;
        this.attached = false;
        this.canBePet = true;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem): en.mob.S_Cat {
        var e: en.mob.S_Cat = new en.mob.S_Cat(lvl, x, y, dmgTier, lifeTier, parent, item);
        e.init();
        return e;
    }

    public override function aiLocked(): Bool {
        if (super.aiLocked() && !this.cd.fastCheck.exists(1205862400)) {
            return !this.cd.fastCheck.exists(1203765248);
        }
        return false;
    }

    public override function init(): Void {
        if (this.item.hasAffix("MaineCoon")) {
            this.statusMultiplier = cast((cast Data.affix.byId.get("MaineCoon") : Rows.AffixRow).props.multiplier, Float);
            this.hei *= this.statusMultiplier;
            this.radius *= this.statusMultiplier;
        }
        super.init();
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/weapon/purpleDLC_cat_spawn.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        en.mob.S_Cat.heroHasCatAttached = this.attached;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.item.hasAffix("MaineCoon")) {
            var get3: SpriteLib = Assets.lib.get("atlas/CatBig.atlas");
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/CatBig0_n.png", hxd.res.Image) : hxd.res.Image)));
        } else {
            var get4: SpriteLib = Assets.lib.get("atlas/Cat.atlas");
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(get4, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader2.loadCache("atlas/Cat0_n.png", hxd.res.Image) : hxd.res.Image)));
        }
        this.spr.get_anim().registerStateAnim("jumpFly", 20, null, function(): Bool {
            if (this.cd.fastCheck.exists(73400320)) {
                var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
                return (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps >= 0.1;
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("AtkSpecialLoop", 5, 1.5, () -> this.cd.fastCheck.exists(1203765248));
        this.spr.get_anim().registerStateAnim("FallLocked", 3, 1.5, function(): Bool {
            var levelMap: LevelMap;
            var levelMap2: LevelMap;
            var yr2: Float;
            var levelMap3: LevelMap;
            var groundYr: Float;
            var flag: Bool;
            var levelMap4: LevelMap;
            var flag2: Bool;
            if (this.attached) {
                var arg0Parent: Entity = this.parent;
                if (arg0Parent._level != null) {
                    if (arg0Parent._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = arg0Parent._level.map;
                    }
                    if (levelMap != null) {
                        if (arg0Parent._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = arg0Parent._level.map;
                        }
                        if (levelMap2.hasColl(arg0Parent.cx, arg0Parent.cy + 1)) {
                            yr2 = arg0Parent.yr;
                            if (arg0Parent._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = arg0Parent._level.map;
                            }
                            groundYr = levelMap3.getGroundYr(arg0Parent.cx, arg0Parent.cy, arg0Parent.xr, arg0Parent.yr);
                            if (yr2 >= groundYr && arg0Parent.dy == 0.0) {
                                flag = true;
                            } else {
                                if (!arg0Parent.ignoreSlopes && Math.abs(arg0Parent.dy) < 0.1) {
                                    if (arg0Parent._level == null) {
                                        levelMap4 = null;
                                    } else {
                                        levelMap4 = arg0Parent._level.map;
                                    }
                                    flag = arg0Parent.cx >= 0 && arg0Parent.cx < levelMap4.wid && arg0Parent.cy >= 0 && arg0Parent.cy < levelMap4.hei && levelMap4.collisions[arg0Parent.cx + arg0Parent.cy * levelMap4.wid] & 512 != 0;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (!arg0Parent.ignoreSlopes && Math.abs(arg0Parent.dy) < 0.1) {
                                if (arg0Parent._level == null) {
                                    levelMap4 = null;
                                } else {
                                    levelMap4 = arg0Parent._level.map;
                                }
                                flag = arg0Parent.cx >= 0 && arg0Parent.cx < levelMap4.wid && arg0Parent.cy >= 0 && arg0Parent.cy < levelMap4.hei && levelMap4.collisions[arg0Parent.cx + arg0Parent.cy * levelMap4.wid] & 512 != 0;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            return flag2 && this.parent.dy > 0.0;
        });
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking() && this.getMoveSpeedMul() > this.baseMoveSpeedMul);
        this.spr.get_anim().registerStateAnim("trot", 1, 1.1, () -> this.isWalking());
        this.spr.get_anim().registerStateAnim("Idle", 1, 1.1, () -> this.attached);
        this.spr.get_anim().registerStateAnim("IdleGround", 0, null, null);
        this.spr.get_anim().registerTransition("trot", "run", "TrottoRun", null, null, null);
    }

    public function mariaCineEnd(): Void {
        super.setPosCase(this.parent.cx + this.parent.dir * 2, this.parent.cy, null, null);
        this.spr.get_anim().play("Petting", null, null);
        var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_CAT_PET", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(inlineL113, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/weapon/purpleDLC_cat_pet.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getDepopSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function getUseSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_cat_spawn.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public function canHit(e: Entity, area: tool.Area): Bool {
        if (Std.is(e, en.inter.Door) && ((cast e : en.inter.Door)._breakable == false || Std.is(e, en.inter.door.MoneyDoor))) {
            return false;
        }
        var flag: Bool;
        if (e.life > 0 && !e.destroyed && (e.canBeHitBy(this) && e.canBeDetected() || Std.is(e, en.inter.CursedChest))) {
            var parent: Entity = this.parent;
            flag = parent.life > 0 && !parent.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            if (this.parent.affects[48].length <= 0 && area != null) {
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (area.relativeTo == null) {
                                    value2 = area.x;
                                } else {
                                    var areaRelativeTo2: Entity;
                                    areaRelativeTo2 = area.relativeTo;
                                    value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag2 = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (area.relativeTo == null) {
                                    value3 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo3: Entity;
                                        areaRelativeTo3 = area.relativeTo;
                                        value3 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo4: Entity;
                                        areaRelativeTo4 = area.relativeTo;
                                        value3 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            var value4: Float;
                            if (flag3) {
                                if (area.relativeTo == null) {
                                    value4 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo5: Entity;
                                        areaRelativeTo5 = area.relativeTo;
                                        value4 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo6: Entity;
                                        areaRelativeTo6 = area.relativeTo;
                                        value4 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                    }
                                }
                            } else {
                                return false;
                            }
                            return value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        }
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value6 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                value7 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value7 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    value8 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value8 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var value9: Float;
                        if (flag5) {
                            if (area.relativeTo == null) {
                                value9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    value9 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return value9 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    }
                    if (area.isCircle) {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            value5 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var value11: Float;
                        value11 = (e.cx + e.xr) * 24.0;
                        var value12: Float;
                        value12 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        return (value5 - value11) * (value5 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    }
                    var value13: Float;
                    if (area.relativeTo == null) {
                        value13 = area.x;
                    } else {
                        var areaRelativeTo16: Entity;
                        areaRelativeTo16 = area.relativeTo;
                        value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag6: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                        var value14: Float;
                        if (area.relativeTo == null) {
                            value14 = area.x;
                        } else {
                            var areaRelativeTo17: Entity;
                            areaRelativeTo17 = area.relativeTo;
                            value14 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag6 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag6 = false;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        var value15: Float;
                        if (area.relativeTo == null) {
                            value15 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo18: Entity;
                                areaRelativeTo18 = area.relativeTo;
                                value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo19: Entity;
                                areaRelativeTo19 = area.relativeTo;
                                value15 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        flag7 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        flag7 = false;
                    }
                    var value16: Float;
                    if (flag7) {
                        if (area.relativeTo == null) {
                            value16 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo20: Entity;
                                areaRelativeTo20 = area.relativeTo;
                                value16 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo21: Entity;
                                areaRelativeTo21 = area.relativeTo;
                                value16 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                }
                return false;
            }
        }
        return false;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJump.chargeAnimSequence = function() {
        var play: AnimManager = this.spr.get_anim().play(this.teleJumpInf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.teleJumpInf.chargeAnimSpd, Float);
        }
    };
        this.teleJump.onJumpEndCallback = function() {
        var arg0Spr: HSprite = this.spr;
        arg0Spr.rotation = 0.0;
        this.spr.get_anim().play("jumpLand", null, null);
        this.lockAiS(0.6);
        this.aTarget = null;
    };
        var randomClawSkillInf: Rows.MobSkillRow = super.getOldSkillInfos("randomClaw");
        this.randomClawSkill = super.createOldSkill(randomClawSkillInf.id, null);
        this.randomClawSkill.useMobSkillInfos(randomClawSkillInf, 1.0);
        var randomClawSkillFollowUpInf: Rows.MobSkillRow = super.getOldSkillInfos("randomClawFollowUp");
        this.randomClawSkillFollowUp = super.createOldSkill(randomClawSkillFollowUpInf.id, null);
        this.randomClawSkillFollowUp.useMobSkillInfos(randomClawSkillFollowUpInf, 1.0);
        this.randomClawSkillArea = new tool.Area(randomClawSkillInf.radius * this.statusMultiplier * 24.0, null);
        this.randomClawSkillArea.setRelativePos(this, cast(randomClawSkillInf.props.x, Float) * 24.0, cast(randomClawSkillInf.props.y, Float) * 24.0);
        this.randomClawSkillAreaDetect = new tool.Area(randomClawSkillInf.radius * this.statusMultiplier * 0.6 * 24.0, null);
        this.randomClawSkillAreaDetect.setRelativePos(this, cast(randomClawSkillInf.props.x, Float) * 24.0, cast(randomClawSkillInf.props.y, Float) * 24.0);
        this.randomClawSkill.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(randomClawSkillInf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(randomClawSkillInf.chargeAnimSpd, Float);
        }
        this.randomClawSkill.playChargeSfx(null, null);
        this.lockAiS(randomClawSkillInf.charge);
        return;
    };
        this.randomClawSkill.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(randomClawSkillInf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(randomClawSkillInf.execAnimSpd, Float);
        }
        this._level.fx.playWeaponFx(this, randomClawSkillInf.fxId, 1.0, null, null, null);
        this.randomClawSkill.playReleaseSfx(null, null);
        return;
    };
        this.randomClawSkill.dynOnExecute = function(value: Float): Void {
            var item2: tool.InventItem = this.item;
            var power: Dynamic = randomClawSkillInf.power;
            var power3: Float;
            if (power == null) {
                power3 = 0.0;
            } else {
                switch (Type.typeof(power)) {
                    case TInt, TFloat:
                        power3 = cast(power, Float);
                    case TBool:
                        power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var arr: Array<Float> = power;
                        var rng: libs.Rand = null;
                        var det: Bool = false;
                        if (arr.length == 1) {
                            if (det || Cdb.NO_RANDOM) {
                                power3 = arr[0];
                            } else {
                                var first: Float = arr[0];
                                var spread: Float;
                                if (rng == null) {
                                    spread = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var nextSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                                    rng.seed = nextSeed;
                                    spread = 0.9 + ((Std.int(nextSeed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var rolled: Float = first * spread;
                                power3 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                            }
                        } else if (det) {
                            power3 = (arr[0] + arr[1]) * 0.5;
                        } else if (rng == null) {
                            var low: Float = arr[0];
                            var high: Float = arr[1];
                            power3 = low + Math.random() * (high - low);
                        } else {
                            var base: Float = arr[0];
                            var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = rolledSeed;
                            power3 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                        }
                    case TClass(String):
                        power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                    default:
                        power3 = 0.0;
                }
            }
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, power3 * this.statusMultiplier);
            var parent2: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent2._team == null) {
                e = null;
            } else {
                var team: tool.Team = parent2._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                if (this.canHit(e1, this.randomClawSkillArea)) {
                    tool.atk.AttackUtils.hit(attackData, e1);
                }
            }
            (cast (this.parent) : en.Hero).onInvisibilityBreakingAction();
            this.randomClawSkillFollowUp.prepare(null);
            this.cd._setF(1207959552, 0.5 * this.cd.baseFps, false);
        };
        this.randomClawSkillFollowUp.dynOnAttackAnim = function(): Void { this.randomClawSkillFollowUp.playReleaseSfx(null, null); };
        this.randomClawSkillFollowUp.dynOnExecute = function(value: Float): Void {
            var item2: tool.InventItem = this.item;
            var power: Dynamic = randomClawSkillFollowUpInf.power;
            var power3: Float;
            if (power == null) {
                power3 = 0.0;
            } else {
                switch (Type.typeof(power)) {
                    case TInt, TFloat:
                        power3 = cast(power, Float);
                    case TBool:
                        power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var arr: Array<Float> = power;
                        var rng: libs.Rand = null;
                        var det: Bool = false;
                        if (arr.length == 1) {
                            if (det || Cdb.NO_RANDOM) {
                                power3 = arr[0];
                            } else {
                                var first: Float = arr[0];
                                var spread: Float;
                                if (rng == null) {
                                    spread = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var nextSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                                    rng.seed = nextSeed;
                                    spread = 0.9 + ((Std.int(nextSeed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var rolled: Float = first * spread;
                                power3 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                            }
                        } else if (det) {
                            power3 = (arr[0] + arr[1]) * 0.5;
                        } else if (rng == null) {
                            var low: Float = arr[0];
                            var high: Float = arr[1];
                            power3 = low + Math.random() * (high - low);
                        } else {
                            var base: Float = arr[0];
                            var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = rolledSeed;
                            power3 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                        }
                    case TClass(String):
                        power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                    default:
                        power3 = 0.0;
                }
            }
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, power3 * this.statusMultiplier);
            var parent2: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent2._team == null) {
                e = null;
            } else {
                var team2: tool.Team = parent2._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                if (this.canHit(e1, this.randomClawSkillArea)) {
                    tool.atk.AttackUtils.hit(attackData, e1);
                }
            }
        };
        var randomClawSkillBInf: Rows.MobSkillRow = super.getOldSkillInfos("randomClawB");
        this.randomClawSkillB = super.createOldSkill(randomClawSkillBInf.id, null);
        this.randomClawSkillB.useMobSkillInfos(randomClawSkillBInf, 1.0);
        this.randomClawSkillBArea = new tool.Area(randomClawSkillBInf.radius * this.statusMultiplier * 24.0, null);
        this.randomClawSkillBArea.setRelativePos(this, cast(randomClawSkillBInf.props.x, Float) * 24.0, cast(randomClawSkillBInf.props.y, Float) * 24.0);
        this.randomClawSkillB.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(randomClawSkillBInf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(randomClawSkillBInf.execAnimSpd, Float);
        }
        this.randomClawSkillB.playChargeSfx(null, null);
        this.lockAiS(randomClawSkillBInf.charge);
        return;
    };
        this.randomClawSkillB.dynOnAttackAnim = function(): Void { this.randomClawSkillB.playReleaseSfx(null, null); };
        this.randomClawSkillB.dynOnExecute = function(value: Float): Void {
            var enumParam: String;
            var value2: Float;
            var e: tool.Team.TeamIterator;
            var item2: tool.InventItem = this.item;
            var power: Dynamic = randomClawSkillBInf.power;
            var power3: Float;
            if (power == null) {
                power3 = 0.0;
            } else {
                switch (Type.typeof(power)) {
                    case TInt, TFloat:
                        power3 = cast(power, Float);
                    case TBool:
                        power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var arr: Array<Float> = power;
                        var rng: libs.Rand = null;
                        var det: Bool = false;
                        if (arr.length == 1) {
                            if (det || Cdb.NO_RANDOM) {
                                power3 = arr[0];
                            } else {
                                var first: Float = arr[0];
                                var spread: Float;
                                if (rng == null) {
                                    spread = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var nextSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                                    rng.seed = nextSeed;
                                    spread = 0.9 + ((Std.int(nextSeed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var rolled: Float = first * spread;
                                power3 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                            }
                        } else if (det) {
                            power3 = (arr[0] + arr[1]) * 0.5;
                        } else if (rng == null) {
                            var low: Float = arr[0];
                            var high: Float = arr[1];
                            power3 = low + Math.random() * (high - low);
                        } else {
                            var base: Float = arr[0];
                            var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = rolledSeed;
                            power3 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                        }
                    case TClass(String):
                        power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                    default:
                        power3 = 0.0;
                }
            }
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, power3 * this.statusMultiplier);
            var parent2: Entity = this.parent;
            if (parent2._team == null) {
                e = null;
            } else {
                var team3: tool.Team = parent2._team;
                e = team3.opponentsIterator.reset(team3);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                if (this.canHit(e1, this.randomClawSkillBArea)) {
                    attackData.setTag(2, Std.is(e1, en.Mob));
                    var attackDataCritMul: Float = attackData.critMul;
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (item3.kind) {
                            case Weapon(enumParam204):
                                enumParam = enumParam204;
                            case Active(enumParam205):
                                enumParam = enumParam205;
                            case Talisman(enumParam206):
                                enumParam = enumParam206;
                            case BagItem(enumParam207):
                                enumParam = enumParam207;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam208):
                                enumParam = enumParam208;
                            case PreciousLoot(enumParam209):
                                enumParam = enumParam209;
                            case Meta(enumParam210):
                                enumParam = enumParam210;
                            case Perk(enumParam211):
                                enumParam = enumParam211;
                            case Skin(enumParam212):
                                enumParam = enumParam212;
                            case Head(enumParam213):
                                enumParam = enumParam213;
                            case Aspect(enumParam214):
                                enumParam = enumParam214;
                            case BossRushStatueUnlock(enumParam215):
                                enumParam = enumParam215;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    attackData.critMul = attackDataCritMul * cast(item3._itemData.props.limit, Float);
                    tool.atk.AttackUtils.hit(attackData, e1);
                }
            }
            (cast (this.parent) : en.Hero).onInvisibilityBreakingAction();
        };
        this.furySkillInf = super.getOldSkillInfos("clawFury");
        this.furySkill = super.createOldSkill(this.furySkillInf.id, null);
        this.furySkill.useMobSkillInfos(this.furySkillInf, 1.0);
        this.furySkillArea = new tool.Area(this.furySkillInf.radius * this.statusMultiplier * 24.0, cast(this.furySkillInf.props.height, Float) * this.statusMultiplier * 24.0);
        this.furySkillArea.setRelativePos(this, (cast(this.furySkillInf.props.x, Float) + this.furySkillInf.radius / 2.0) * 24.0, cast(this.furySkillInf.props.y, Float) * 24.0);
        var catInitPosX: Array<Float> = ([] : Array<Float>);
        var catInitPosY: Array<Float> = ([] : Array<Float>);
        var catTargetPosX: Array<Float> = ([] : Array<Float>);
        var catTargetPosY: Array<Float> = ([] : Array<Float>);
        var furyChargeParabola: ((Float) -> Float) = (ratio) -> 4.0 * (1.0 - ratio) * ratio;
        this.furySkill.dynOnChargeStart = () -> {
        var enumParam2: String;
        var totalDuration: Float = cast(this.furySkillInf.props.duration, Float) + this.furySkillInf.charge;
        this.detach();
        this.lockAiS(totalDuration);
        var itemEquipped: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
        var parent3: en.Hero = (cast this.parent : en.Hero);
        if (itemEquipped._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (itemEquipped.kind) {
                case Weapon(enumParam198):
                    enumParam2 = enumParam198;
                case Active(enumParam199):
                    enumParam2 = enumParam199;
                case Talisman(enumParam200):
                    enumParam2 = enumParam200;
                case BagItem(enumParam201):
                    enumParam2 = enumParam201;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam202):
                    enumParam2 = enumParam202;
                case PreciousLoot(enumParam203):
                    enumParam2 = enumParam203;
                case Meta(enumParam204):
                    enumParam2 = enumParam204;
                case Perk(enumParam205):
                    enumParam2 = enumParam205;
                case Skin(enumParam206):
                    enumParam2 = enumParam206;
                case Head(enumParam207):
                    enumParam2 = enumParam207;
                case Aspect(enumParam208):
                    enumParam2 = enumParam208;
                case BossRushStatueUnlock(enumParam209):
                    enumParam2 = enumParam209;
            }
            itemEquipped._itemData = dataItem.byId.get(enumParam2);
        }
        parent3.startCooldownForItem(itemEquipped, itemEquipped._itemData.props.cooldown);
        this.cd._setF(1205862400, this.furySkillInf.charge * this.cd.baseFps, false);
        this.spr.get_anim().play("AtkSpecialLaunch", null, null);
        this.setAffectS(4, totalDuration, true);
        catInitPosX[0] = (this.cx + this.xr) * 24.0;
        catInitPosY[0] = (this.cy + this.yr) * 24.0;
        var parent4: Entity = this.parent;
        catTargetPosX[0] = (parent4.cx + parent4.xr) * 24.0 + this.dir * cast(this.furySkillInf.props.distance, Float) * 24.0;
        var parent2: Entity = this.parent;
        catTargetPosY[0] = (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5;
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        var playCustomSequence: AnimManager = (cast this.parent : en.Hero).spr.get_anim().playCustomSequence("AtkBatVolley", 4, 20, null);
        if (!playCustomSequence.destroyed && playCustomSequence.stack.length > 0) {
            playCustomSequence.stack[playCustomSequence.stack.length - 1].speed = cast(this.furySkillInf.props.speed, Float);
        }
        return;
    };
        this.furySkill.dynOnCharging = function(value: Float): Void {
            this.setPosPixel((catInitPosX[0] + (catTargetPosX[0] - catInitPosX[0]) * value : Float), (catInitPosY[0] + (catTargetPosY[0] - catInitPosY[0]) * value - furyChargeParabola(value) * 24.0 : Float));
        };
        this.furySkill.dynOnAttackAnim = function() {
        var play: AnimManager = this.spr.get_anim().play(this.furySkillInf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.furySkillInf.execAnimSpd, Float);
        }
        this._level.fx.catSpecialFury(this.parent, this.furySkillInf.fxId);
        this.furySkill.playReleaseSfx(null, null);
    };
        this.furySkill.dynOnExecute = function(value: Float): Void {
            this.setPosPixel(catTargetPosX[0], catTargetPosY[0]);
            this.cd._setF(1203765248, cast(this.furySkillInf.props.duration, Float) * this.cd.baseFps, false);
        };
    }

    public override function onBuff(): Void {
        if (!this.attached) {
            this.attach();
        } else {
            this.furySkill.prepare(null);
            super.lockAiS(0.3);
        }
    }

    public override function onDebuff(): Void {
    }

    public function canAttach(): Bool {
        if (this.parent.collisionMode != CollisionMode.Ladder) {
            return !this.cd.fastCheck.exists(1210056704);
        }
        return false;
    }

    public function attach(): Void {
        var flag: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (!flag && this.canAttach() && !en.mob.S_Cat.heroHasCatAttached) {
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/weapon/purpleDLC_cat_onShoulders.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this.attached = true;
            en.mob.S_Cat.heroHasCatAttached = true;
            this.trackParent();
            this._level.fx.teleportArrival((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 11270835);
            return;
        }
    }

    public function detach(): Void {
        this.attached = false;
        en.mob.S_Cat.heroHasCatAttached = false;
    }

    public function trackParent(): Void {
        this.dx = this.dy = 0.0;
        super.setPosPixel(this.parent.get_headX() - this.dir * 24 * 0.3, this.parent.get_headY() + 9.600000000000001);
        var dir: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumpToParent") {
            this.teleJump.prepare(null);
        }
    }

    public override function behaviourAi(): Void {
        if (this.parent.life <= 0 || this.cd.fastCheck.exists(73400320) || this.cd.fastCheck.exists(1205862400) || this.cd.fastCheck.exists(1203765248) || this._level.game.hasCinematic()) {
            return;
        }
        if (this.parent.get_pf() != null && this.parent.get_pf() != super.get_pf() && !this.attached) {
            if (!(this.aTarget != null && this.aTarget.get_pf() == super.get_pf())) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1212153856);
                this.teleJump.prepare(null);
            } else {
                if (!this.cd.fastCheck.exists(1212153856)) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._setF(1212153856, this.cd.baseFps, false);
                }
            }
        } else {
            if (this.parent.get_pf() == super.get_pf()) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4._unsetK(1212153856);
            }
        }
        if (this.parent.affects[48].length <= 0) {
            var parent: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = parent._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (e1.affects[76].length > 0) {
                    continue;
                }
                var flag: Bool;
                if (e1._targetable) {
                    var randomClawSkillAreaDetect2: tool.Area;
                    randomClawSkillAreaDetect2 = this.randomClawSkillAreaDetect;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (randomClawSkillAreaDetect2.isCircle) {
                                var value: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    value = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var value2: Float;
                                    value2 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = randomClawSkillAreaDetect2.relativeTo;
                                    value = value2 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var value3: Float;
                                value3 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var value4: Float;
                                value4 = value3 - e1.radius;
                                var widPx2: Float;
                                widPx2 = randomClawSkillAreaDetect2.widPx;
                                var flag2: Bool;
                                if (value >= value4 - randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value5 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = randomClawSkillAreaDetect2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var value6: Float;
                                        value6 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = randomClawSkillAreaDetect2.relativeTo;
                                        value5 = value6 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var value7: Float;
                                    value7 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var value8: Float;
                                    value8 = value7 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = randomClawSkillAreaDetect2.widPx;
                                    flag2 = value5 < value8 + randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value9 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var value10: Float;
                                            value10 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = randomClawSkillAreaDetect2.relativeTo;
                                            value9 = value10 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var value11: Float;
                                            value11 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            value9 = value11 - relativeTo9.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var value12: Float;
                                    value12 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var value13: Float;
                                    value13 = value12 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var value14: Float;
                                    value14 = value13 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = randomClawSkillAreaDetect2.widPx;
                                    flag3 = value9 >= value14 - randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value15 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var value16: Float;
                                            value16 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = randomClawSkillAreaDetect2.relativeTo;
                                            value15 = value16 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var value17: Float;
                                            value17 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            value15 = value17 - relativeTo13.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var value18: Float;
                                    value18 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var value19: Float;
                                    value19 = value18 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var value20: Float;
                                    value20 = value19 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = randomClawSkillAreaDetect2.widPx;
                                    flag = value15 < value20 + randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value21: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    value21 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var value22: Float;
                                    value22 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = randomClawSkillAreaDetect2.relativeTo;
                                    value21 = value22 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var value23: Float;
                                value23 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var value24: Float;
                                value24 = value23 - e1.radius;
                                var widPx6: Float;
                                widPx6 = randomClawSkillAreaDetect2.widPx;
                                var flag4: Bool;
                                if (value21 >= value24 - randomClawSkillAreaDetect2.widPx * 0.5) {
                                    var value25: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value25 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = randomClawSkillAreaDetect2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var value26: Float;
                                        value26 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = randomClawSkillAreaDetect2.relativeTo;
                                        value25 = value26 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var value27: Float;
                                    value27 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var value28: Float;
                                    value28 = value27 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = randomClawSkillAreaDetect2.widPx;
                                    flag4 = value25 < value28 + randomClawSkillAreaDetect2.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value29: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value29 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var value30: Float;
                                            value30 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = randomClawSkillAreaDetect2.relativeTo;
                                            value29 = value30 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var value31: Float;
                                            value31 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            value29 = value31 - relativeTo21.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var value32: Float;
                                    value32 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var value33: Float;
                                    value33 = value32 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var value34: Float;
                                    value34 = value33 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = randomClawSkillAreaDetect2.heiPx;
                                    flag5 = value29 >= value34 - randomClawSkillAreaDetect2.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value35: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value35 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var value36: Float;
                                            value36 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = randomClawSkillAreaDetect2.relativeTo;
                                            value35 = value36 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var value37: Float;
                                            value37 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            value35 = value37 - relativeTo25.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var value38: Float;
                                    value38 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var value39: Float;
                                    value39 = value38 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var value40: Float;
                                    value40 = value39 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = randomClawSkillAreaDetect2.heiPx;
                                    flag = value35 < value40 + randomClawSkillAreaDetect2.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (randomClawSkillAreaDetect2.isCircle) {
                                var value41: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    value41 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var value42: Float;
                                    value42 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = randomClawSkillAreaDetect2.relativeTo;
                                    value41 = value42 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var value43: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    value43 = randomClawSkillAreaDetect2.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = randomClawSkillAreaDetect2.relativeTo;
                                    if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = randomClawSkillAreaDetect2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var value44: Float;
                                        value44 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = randomClawSkillAreaDetect2.relativeTo;
                                        value43 = value44 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = randomClawSkillAreaDetect2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var value45: Float;
                                        value45 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var value46: Float;
                                value46 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var value47: Float;
                                value47 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var value48: Float;
                                value48 = value47 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = randomClawSkillAreaDetect2.widPx;
                                var value49: Float;
                                value49 = randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var value50: Float;
                                value50 = value49 + e1.radius;
                                var widPx9: Float;
                                widPx9 = randomClawSkillAreaDetect2.widPx;
                                var value51: Float;
                                value51 = randomClawSkillAreaDetect2.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value52: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    value52 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var value53: Float;
                                    value53 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = randomClawSkillAreaDetect2.relativeTo;
                                    value52 = value53 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var value54: Float;
                                value54 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = randomClawSkillAreaDetect2.widPx;
                                var value55: Float;
                                value55 = value52 - randomClawSkillAreaDetect2.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var flag7: Bool;
                                if (value54 >= value55 - e1.radius * 0.75) {
                                    var value56: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value56 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = randomClawSkillAreaDetect2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var value57: Float;
                                        value57 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = randomClawSkillAreaDetect2.relativeTo;
                                        value56 = value57 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var value58: Float;
                                    value58 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = randomClawSkillAreaDetect2.widPx;
                                    var value59: Float;
                                    value59 = value56 + randomClawSkillAreaDetect2.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    flag7 = value58 * 24.0 < value59 + e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value60: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value60 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var value61: Float;
                                            value61 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = randomClawSkillAreaDetect2.relativeTo;
                                            value60 = value61 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var value62: Float;
                                            value62 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var value63: Float;
                                    value63 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var value64: Float;
                                    value64 = value63 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = randomClawSkillAreaDetect2.heiPx;
                                    var value65: Float;
                                    value65 = value60 - randomClawSkillAreaDetect2.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    flag8 = value64 >= value65 - e1.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value66: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        value66 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var value67: Float;
                                            value67 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = randomClawSkillAreaDetect2.relativeTo;
                                            value66 = value67 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var value68: Float;
                                            value68 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var value69: Float;
                                    value69 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var value70: Float;
                                    value70 = value69 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = randomClawSkillAreaDetect2.heiPx;
                                    var value71: Float;
                                    value71 = value66 + randomClawSkillAreaDetect2.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e1.radius;
                                    flag = value70 < value71 + e1.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag && this.randomClawSkill.isReady()) {
                    var is2: Bool;
                    is2 = Std.is(e1, en.Mob);
                    if (is2) {
                        this.aTarget = e1;
                    }
                    var randomClawSkillAreaDetect3: tool.Area;
                    randomClawSkillAreaDetect3 = this.randomClawSkillAreaDetect;
                    var canHit2: Bool;
                    canHit2 = this.canHit(e1, this.randomClawSkillAreaDetect);
                    if (canHit2) {
                        this.randomClawSkill.prepare(null);
                    }
                    break;
                }
                var flag9: Bool;
                if (e1._targetable) {
                    var randomClawSkillBArea2: tool.Area;
                    randomClawSkillBArea2 = this.randomClawSkillBArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (randomClawSkillBArea2.isCircle) {
                                var value72: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    value72 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo44: Entity;
                                    relativeTo44 = randomClawSkillBArea2.relativeTo;
                                    var cx16: Int;
                                    cx16 = relativeTo44.cx;
                                    var cx17: Float;
                                    cx17 = relativeTo44.cx;
                                    var xr9: Float;
                                    xr9 = relativeTo44.xr;
                                    var value73: Float;
                                    value73 = (cx17 + relativeTo44.xr) * 24.0;
                                    var relativeTo45: Entity;
                                    relativeTo45 = randomClawSkillBArea2.relativeTo;
                                    value72 = value73 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var e1Cx15: Int;
                                e1Cx15 = e1.cx;
                                var e1Cx16: Float;
                                e1Cx16 = e1.cx;
                                var e1Xr8: Float;
                                e1Xr8 = e1.xr;
                                var value74: Float;
                                value74 = (e1Cx16 + e1.xr) * 24.0;
                                var e1Radius11: Float;
                                e1Radius11 = e1.radius;
                                var value75: Float;
                                value75 = value74 - e1.radius;
                                var widPx12: Float;
                                widPx12 = randomClawSkillBArea2.widPx;
                                var flag10: Bool;
                                if (value72 >= value75 - randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value76: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value76 = randomClawSkillBArea2.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = randomClawSkillBArea2.relativeTo;
                                        var cx18: Int;
                                        cx18 = relativeTo46.cx;
                                        var cx19: Float;
                                        cx19 = relativeTo46.cx;
                                        var xr10: Float;
                                        xr10 = relativeTo46.xr;
                                        var value77: Float;
                                        value77 = (cx19 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = randomClawSkillBArea2.relativeTo;
                                        value76 = value77 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    var e1Cx17: Int;
                                    e1Cx17 = e1.cx;
                                    var e1Cx18: Float;
                                    e1Cx18 = e1.cx;
                                    var e1Xr9: Float;
                                    e1Xr9 = e1.xr;
                                    var value78: Float;
                                    value78 = (e1Cx18 + e1.xr) * 24.0;
                                    var e1Radius12: Float;
                                    e1Radius12 = e1.radius;
                                    var value79: Float;
                                    value79 = value78 + e1.radius;
                                    var widPx13: Float;
                                    widPx13 = randomClawSkillBArea2.widPx;
                                    flag10 = value76 < value79 + randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag10 = false;
                                }
                                var flag6: Bool;
                                if (flag10) {
                                    var value80: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value80 = randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo48: Entity;
                                        relativeTo48 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo49: Entity;
                                            relativeTo49 = randomClawSkillBArea2.relativeTo;
                                            var cy30: Int;
                                            cy30 = relativeTo49.cy;
                                            var cy31: Float;
                                            cy31 = relativeTo49.cy;
                                            var yr16: Float;
                                            yr16 = relativeTo49.yr;
                                            var value81: Float;
                                            value81 = (cy31 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = randomClawSkillBArea2.relativeTo;
                                            value80 = value81 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = randomClawSkillBArea2.relativeTo;
                                            var cy32: Int;
                                            cy32 = relativeTo51.cy;
                                            var cy33: Float;
                                            cy33 = relativeTo51.cy;
                                            var yr17: Float;
                                            yr17 = relativeTo51.yr;
                                            var value82: Float;
                                            value82 = (cy33 + relativeTo51.yr) * 24.0;
                                            var hei9: Float;
                                            hei9 = relativeTo51.hei;
                                            value80 = value82 - relativeTo51.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy15: Int;
                                    e1Cy15 = e1.cy;
                                    var e1Cy16: Float;
                                    e1Cy16 = e1.cy;
                                    var e1Yr8: Float;
                                    e1Yr8 = e1.yr;
                                    var value83: Float;
                                    value83 = (e1Cy16 + e1.yr) * 24.0;
                                    var e1Hei12: Float;
                                    e1Hei12 = e1.hei;
                                    var value84: Float;
                                    value84 = value83 - e1.hei * 0.5;
                                    var e1Hei13: Float;
                                    e1Hei13 = e1.hei;
                                    var value85: Float;
                                    value85 = value84 - e1.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = randomClawSkillBArea2.widPx;
                                    flag6 = value80 >= value85 - randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var value86: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value86 = randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo52: Entity;
                                        relativeTo52 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo53: Entity;
                                            relativeTo53 = randomClawSkillBArea2.relativeTo;
                                            var cy34: Int;
                                            cy34 = relativeTo53.cy;
                                            var cy35: Float;
                                            cy35 = relativeTo53.cy;
                                            var yr18: Float;
                                            yr18 = relativeTo53.yr;
                                            var value87: Float;
                                            value87 = (cy35 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = randomClawSkillBArea2.relativeTo;
                                            value86 = value87 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = randomClawSkillBArea2.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo55.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo55.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo55.yr;
                                            var value88: Float;
                                            value88 = (cy37 + relativeTo55.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = relativeTo55.hei;
                                            value86 = value88 - relativeTo55.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy17: Int;
                                    e1Cy17 = e1.cy;
                                    var e1Cy18: Float;
                                    e1Cy18 = e1.cy;
                                    var e1Yr9: Float;
                                    e1Yr9 = e1.yr;
                                    var value89: Float;
                                    value89 = (e1Cy18 + e1.yr) * 24.0;
                                    var e1Hei14: Float;
                                    e1Hei14 = e1.hei;
                                    var value90: Float;
                                    value90 = value89 - e1.hei * 0.5;
                                    var e1Hei15: Float;
                                    e1Hei15 = e1.hei;
                                    var value91: Float;
                                    value91 = value90 + e1.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = randomClawSkillBArea2.widPx;
                                    flag9 = value86 < value91 + randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                var value92: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    value92 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = randomClawSkillBArea2.relativeTo;
                                    var cx20: Int;
                                    cx20 = relativeTo56.cx;
                                    var cx21: Float;
                                    cx21 = relativeTo56.cx;
                                    var xr11: Float;
                                    xr11 = relativeTo56.xr;
                                    var value93: Float;
                                    value93 = (cx21 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = randomClawSkillBArea2.relativeTo;
                                    value92 = value93 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var e1Cx19: Int;
                                e1Cx19 = e1.cx;
                                var e1Cx20: Float;
                                e1Cx20 = e1.cx;
                                var e1Xr10: Float;
                                e1Xr10 = e1.xr;
                                var value94: Float;
                                value94 = (e1Cx20 + e1.xr) * 24.0;
                                var e1Radius13: Float;
                                e1Radius13 = e1.radius;
                                var value95: Float;
                                value95 = value94 - e1.radius;
                                var widPx16: Float;
                                widPx16 = randomClawSkillBArea2.widPx;
                                var flag11: Bool;
                                if (value92 >= value95 - randomClawSkillBArea2.widPx * 0.5) {
                                    var value96: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value96 = randomClawSkillBArea2.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = randomClawSkillBArea2.relativeTo;
                                        var cx22: Int;
                                        cx22 = relativeTo58.cx;
                                        var cx23: Float;
                                        cx23 = relativeTo58.cx;
                                        var xr12: Float;
                                        xr12 = relativeTo58.xr;
                                        var value97: Float;
                                        value97 = (cx23 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = randomClawSkillBArea2.relativeTo;
                                        value96 = value97 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    var e1Cx21: Int;
                                    e1Cx21 = e1.cx;
                                    var e1Cx22: Float;
                                    e1Cx22 = e1.cx;
                                    var e1Xr11: Float;
                                    e1Xr11 = e1.xr;
                                    var value98: Float;
                                    value98 = (e1Cx22 + e1.xr) * 24.0;
                                    var e1Radius14: Float;
                                    e1Radius14 = e1.radius;
                                    var value99: Float;
                                    value99 = value98 + e1.radius;
                                    var widPx17: Float;
                                    widPx17 = randomClawSkillBArea2.widPx;
                                    flag11 = value96 < value99 + randomClawSkillBArea2.widPx * 0.5;
                                } else {
                                    flag11 = false;
                                }
                                var flag12: Bool;
                                if (flag11) {
                                    var value100: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value100 = randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo60: Entity;
                                        relativeTo60 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo61: Entity;
                                            relativeTo61 = randomClawSkillBArea2.relativeTo;
                                            var cy38: Int;
                                            cy38 = relativeTo61.cy;
                                            var cy39: Float;
                                            cy39 = relativeTo61.cy;
                                            var yr20: Float;
                                            yr20 = relativeTo61.yr;
                                            var value101: Float;
                                            value101 = (cy39 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = randomClawSkillBArea2.relativeTo;
                                            value100 = value101 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = randomClawSkillBArea2.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo63.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo63.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo63.yr;
                                            var value102: Float;
                                            value102 = (cy41 + relativeTo63.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = relativeTo63.hei;
                                            value100 = value102 - relativeTo63.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy19: Int;
                                    e1Cy19 = e1.cy;
                                    var e1Cy20: Float;
                                    e1Cy20 = e1.cy;
                                    var e1Yr10: Float;
                                    e1Yr10 = e1.yr;
                                    var value103: Float;
                                    value103 = (e1Cy20 + e1.yr) * 24.0;
                                    var e1Hei16: Float;
                                    e1Hei16 = e1.hei;
                                    var value104: Float;
                                    value104 = value103 - e1.hei * 0.5;
                                    var e1Hei17: Float;
                                    e1Hei17 = e1.hei;
                                    var value105: Float;
                                    value105 = value104 - e1.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = randomClawSkillBArea2.heiPx;
                                    flag12 = value100 >= value105 - randomClawSkillBArea2.heiPx * 0.5;
                                } else {
                                    flag12 = false;
                                }
                                if (flag12) {
                                    var value106: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value106 = randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo64: Entity;
                                        relativeTo64 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo65: Entity;
                                            relativeTo65 = randomClawSkillBArea2.relativeTo;
                                            var cy42: Int;
                                            cy42 = relativeTo65.cy;
                                            var cy43: Float;
                                            cy43 = relativeTo65.cy;
                                            var yr22: Float;
                                            yr22 = relativeTo65.yr;
                                            var value107: Float;
                                            value107 = (cy43 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = randomClawSkillBArea2.relativeTo;
                                            value106 = value107 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = randomClawSkillBArea2.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo67.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo67.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo67.yr;
                                            var value108: Float;
                                            value108 = (cy45 + relativeTo67.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo67.hei;
                                            value106 = value108 - relativeTo67.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy21: Int;
                                    e1Cy21 = e1.cy;
                                    var e1Cy22: Float;
                                    e1Cy22 = e1.cy;
                                    var e1Yr11: Float;
                                    e1Yr11 = e1.yr;
                                    var value109: Float;
                                    value109 = (e1Cy22 + e1.yr) * 24.0;
                                    var e1Hei18: Float;
                                    e1Hei18 = e1.hei;
                                    var value110: Float;
                                    value110 = value109 - e1.hei * 0.5;
                                    var e1Hei19: Float;
                                    e1Hei19 = e1.hei;
                                    var value111: Float;
                                    value111 = value110 + e1.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = randomClawSkillBArea2.heiPx;
                                    flag9 = value106 < value111 + randomClawSkillBArea2.heiPx * 0.5;
                                } else {
                                    flag9 = false;
                                }
                            }
                        } else {
                            if (randomClawSkillBArea2.isCircle) {
                                var value112: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    value112 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = randomClawSkillBArea2.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo68.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo68.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo68.xr;
                                    var value113: Float;
                                    value113 = cx25 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = randomClawSkillBArea2.relativeTo;
                                    value112 = value113 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var value114: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    value114 = randomClawSkillBArea2.y;
                                } else {
                                    var relativeTo70: Entity;
                                    relativeTo70 = randomClawSkillBArea2.relativeTo;
                                    if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo71: Entity;
                                        relativeTo71 = randomClawSkillBArea2.relativeTo;
                                        var cy46: Int;
                                        cy46 = relativeTo71.cy;
                                        var cy47: Float;
                                        cy47 = relativeTo71.cy;
                                        var yr24: Float;
                                        yr24 = relativeTo71.yr;
                                        var value115: Float;
                                        value115 = cy47 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = randomClawSkillBArea2.relativeTo;
                                        value114 = value115 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = randomClawSkillBArea2.relativeTo;
                                        var cy48: Int;
                                        cy48 = relativeTo73.cy;
                                        var cy49: Float;
                                        cy49 = relativeTo73.cy;
                                        var yr25: Float;
                                        yr25 = relativeTo73.yr;
                                        var value116: Float;
                                        value116 = cy49 + relativeTo73.yr;
                                        var hei13: Float;
                                        hei13 = relativeTo73.hei;
                                        value114 = value116 * 24.0 - relativeTo73.hei * 0.5 + randomClawSkillBArea2.y;
                                    }
                                }
                                var e1Cx23: Int;
                                e1Cx23 = e1.cx;
                                var e1Cx24: Float;
                                e1Cx24 = e1.cx;
                                var e1Xr12: Float;
                                e1Xr12 = e1.xr;
                                var value117: Float;
                                value117 = (e1Cx24 + e1.xr) * 24.0;
                                var e1Cy23: Int;
                                e1Cy23 = e1.cy;
                                var e1Cy24: Float;
                                e1Cy24 = e1.cy;
                                var e1Yr12: Float;
                                e1Yr12 = e1.yr;
                                var value118: Float;
                                value118 = (e1Cy24 + e1.yr) * 24.0;
                                var e1Hei20: Float;
                                e1Hei20 = e1.hei;
                                var value119: Float;
                                value119 = value118 - e1.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = randomClawSkillBArea2.widPx;
                                var value120: Float;
                                value120 = randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius15: Float;
                                e1Radius15 = e1.radius;
                                var value121: Float;
                                value121 = value120 + e1.radius;
                                var widPx19: Float;
                                widPx19 = randomClawSkillBArea2.widPx;
                                var value122: Float;
                                value122 = randomClawSkillBArea2.widPx / 24.0;
                                var e1Radius16: Float;
                                e1Radius16 = e1.radius;
                                flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (value122 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value123: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    value123 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = randomClawSkillBArea2.relativeTo;
                                    var cx26: Int;
                                    cx26 = relativeTo74.cx;
                                    var cx27: Float;
                                    cx27 = relativeTo74.cx;
                                    var xr14: Float;
                                    xr14 = relativeTo74.xr;
                                    var value124: Float;
                                    value124 = cx27 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = randomClawSkillBArea2.relativeTo;
                                    value123 = value124 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var e1Cx25: Int;
                                e1Cx25 = e1.cx;
                                var e1Cx26: Float;
                                e1Cx26 = e1.cx;
                                var e1Xr13: Float;
                                e1Xr13 = e1.xr;
                                var value125: Float;
                                value125 = (e1Cx26 + e1.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = randomClawSkillBArea2.widPx;
                                var value126: Float;
                                value126 = value123 - randomClawSkillBArea2.widPx * 0.5;
                                var e1Radius17: Float;
                                e1Radius17 = e1.radius;
                                var flag13: Bool;
                                if (value125 >= value126 - e1.radius * 0.75) {
                                    var value127: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value127 = randomClawSkillBArea2.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = randomClawSkillBArea2.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo76.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo76.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo76.xr;
                                        var value128: Float;
                                        value128 = cx29 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = randomClawSkillBArea2.relativeTo;
                                        value127 = value128 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    var e1Cx27: Int;
                                    e1Cx27 = e1.cx;
                                    var e1Cx28: Float;
                                    e1Cx28 = e1.cx;
                                    var e1Xr14: Float;
                                    e1Xr14 = e1.xr;
                                    var value129: Float;
                                    value129 = e1Cx28 + e1.xr;
                                    var widPx21: Float;
                                    widPx21 = randomClawSkillBArea2.widPx;
                                    var value130: Float;
                                    value130 = value127 + randomClawSkillBArea2.widPx * 0.5;
                                    var e1Radius18: Float;
                                    e1Radius18 = e1.radius;
                                    flag13 = value129 * 24.0 < value130 + e1.radius * 0.75;
                                } else {
                                    flag13 = false;
                                }
                                var flag14: Bool;
                                if (flag13) {
                                    var value131: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value131 = randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo78: Entity;
                                        relativeTo78 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo79: Entity;
                                            relativeTo79 = randomClawSkillBArea2.relativeTo;
                                            var cy50: Int;
                                            cy50 = relativeTo79.cy;
                                            var cy51: Float;
                                            cy51 = relativeTo79.cy;
                                            var yr26: Float;
                                            yr26 = relativeTo79.yr;
                                            var value132: Float;
                                            value132 = cy51 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = randomClawSkillBArea2.relativeTo;
                                            value131 = value132 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = randomClawSkillBArea2.relativeTo;
                                            var cy52: Int;
                                            cy52 = relativeTo81.cy;
                                            var cy53: Float;
                                            cy53 = relativeTo81.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo81.yr;
                                            var value133: Float;
                                            value133 = cy53 + relativeTo81.yr;
                                            var hei14: Float;
                                            hei14 = relativeTo81.hei;
                                            value131 = value133 * 24.0 - relativeTo81.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy25: Int;
                                    e1Cy25 = e1.cy;
                                    var e1Cy26: Float;
                                    e1Cy26 = e1.cy;
                                    var e1Yr13: Float;
                                    e1Yr13 = e1.yr;
                                    var value134: Float;
                                    value134 = (e1Cy26 + e1.yr) * 24.0;
                                    var e1Hei21: Float;
                                    e1Hei21 = e1.hei;
                                    var value135: Float;
                                    value135 = value134 - e1.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = randomClawSkillBArea2.heiPx;
                                    var value136: Float;
                                    value136 = value131 - randomClawSkillBArea2.heiPx * 0.5;
                                    var e1Radius19: Float;
                                    e1Radius19 = e1.radius;
                                    flag14 = value135 >= value136 - e1.radius * 0.75;
                                } else {
                                    flag14 = false;
                                }
                                if (flag14) {
                                    var value137: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        value137 = randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo82: Entity;
                                        relativeTo82 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo83: Entity;
                                            relativeTo83 = randomClawSkillBArea2.relativeTo;
                                            var cy54: Int;
                                            cy54 = relativeTo83.cy;
                                            var cy55: Float;
                                            cy55 = relativeTo83.cy;
                                            var yr28: Float;
                                            yr28 = relativeTo83.yr;
                                            var value138: Float;
                                            value138 = cy55 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = randomClawSkillBArea2.relativeTo;
                                            value137 = value138 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = randomClawSkillBArea2.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo85.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo85.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo85.yr;
                                            var value139: Float;
                                            value139 = cy57 + relativeTo85.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo85.hei;
                                            value137 = value139 * 24.0 - relativeTo85.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy27: Int;
                                    e1Cy27 = e1.cy;
                                    var e1Cy28: Float;
                                    e1Cy28 = e1.cy;
                                    var e1Yr14: Float;
                                    e1Yr14 = e1.yr;
                                    var value140: Float;
                                    value140 = (e1Cy28 + e1.yr) * 24.0;
                                    var e1Hei22: Float;
                                    e1Hei22 = e1.hei;
                                    var value141: Float;
                                    value141 = value140 - e1.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = randomClawSkillBArea2.heiPx;
                                    var value142: Float;
                                    value142 = value137 + randomClawSkillBArea2.heiPx * 0.5;
                                    var e1Radius20: Float;
                                    e1Radius20 = e1.radius;
                                    flag9 = value141 < value142 + e1.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                            }
                        }
                    } else {
                        flag9 = false;
                    }
                } else {
                    flag9 = false;
                }
                if (flag9 && this.cd.fastCheck.exists(1207959552)) {
                    var is3: Bool;
                    is3 = Std.is(e1, en.Mob);
                    if (is3) {
                        this.aTarget = e1;
                    }
                    var randomClawSkillBArea3: tool.Area;
                    randomClawSkillBArea3 = this.randomClawSkillBArea;
                    var canHit3: Bool;
                    canHit3 = this.canHit(e1, this.randomClawSkillBArea);
                    if (!canHit3) {
                        break;
                    }
                    this.randomClawSkillB.prepare(null);
                }
            }
        }
        if (this.aTarget != null) {
            if (this.parent.affects[48].length <= 0) {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
                return;
            }
        }
        if (this._level.map.infos.group != 1) {
            this.behaviour_platformPatrol();
        }
    }

    public override function behaviour_platformPatrol(): Void {
        if (super.get_pf() == null || this.attached) {
            return;
        }
        var parent2: Entity = this.parent;
        var dirToParent: Int = (parent2 == null ? this.dir : ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var parent3: Entity = this.parent;
        var value: Float = parent3.cx + parent3.xr - (this.cx + this.xr);
        if (this.maxDistFromParent < (value < 0.0 ? -value : value) && this.dir != dirToParent) {
            var dir: Int = (dirToParent >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
        var parent4: Entity = this.parent;
        var flag: Bool;
        if (parent4._level != null) {
            var levelMap: LevelMap = (parent4._level == null ? null : parent4._level.map);
            if (levelMap != null && !parent4.ignoreSlopes) {
                var levelMap2: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var cx2: Int;
                cx2 = parent4.cx;
                var cy2: Int;
                cy2 = parent4.cy;
                flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var flag3: Bool;
            if (parent4.yr == 1.0) {
                var levelMap3: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var n: Int;
                n = parent4.cx + parent4.dir;
                var cy3: Int;
                cy3 = parent4.cy;
                if (n >= 0 && n < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei) {
                    if (levelMap3.hasCollEq(n, cy3, 225, 1)) {
                        var flag4: Bool;
                        if (n >= 0 && n < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei) {
                            if (levelMap3.collisions[n + cy3 * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(n, cy3 + 1)) {
                                    flag4 = n >= 0 && n < levelMap3.wid && cy3 - 1 >= 0 && cy3 - 1 < levelMap3.hei && levelMap3.collisions[n + (cy3 - 1) * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                        flag3 = !flag4;
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            var flag5: Bool;
            if (!flag3) {
                var levelMap4: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var n2: Int;
                n2 = parent4.cx + parent4.dir;
                var cy4: Int;
                cy4 = parent4.cy;
                flag5 = n2 >= 0 && n2 < levelMap4.wid && cy4 >= 0 && cy4 < levelMap4.hei && levelMap4.collisions[n2 + cy4 * levelMap4.wid] & 32 != 0;
            } else {
                flag5 = true;
            }
            if (!flag5) {
                var levelMap5: LevelMap = (parent4._level == null ? null : parent4._level.map);
                flag2 = levelMap5.collisions[parent4.cx + (parent4.cy + 1) * levelMap5.wid] & 128 != 0;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        var flag6: Bool;
        if (flag2) {
            var parent5: Entity = this.parent;
            var value2: Float = parent5.cx + parent5.xr - (this.cx + this.xr);
            flag6 = (value2 < 0.0 ? -value2 : value2) > this.maxDistFromParent;
        } else {
            flag6 = false;
        }
        if (flag6) {
            this.move.stop();
            return;
        }
        if (!this.move.hasTarget()) {
            if (this.dir == -1) {
                var cx3: Int;
                cx3 = this.cx;
                var left: Int;
                left = super.get_pf().left;
                if (left + this.pfEndMinDist >= cx3 || super.isNearSpikes()) {
                    var dir2: Int;
                    dir2 = (-this.dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir2) {
                        this.onDirChange(dir2);
                    }
                    @:bypassAccessor this.dir = dir2;
                }
            }
            var flag7: Bool;
            if (this.dir == 1) {
                var cx4: Int;
                cx4 = this.cx;
                var pf: Platform;
                pf = super.get_pf();
                flag7 = cx4 >= pf.left + pf.wid - 1 - this.pfEndMinDist || super.isNearSpikes();
            } else {
                flag7 = false;
            }
            if (flag7) {
                var dir3: Int;
                dir3 = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir3) {
                    this.onDirChange(dir3);
                }
                @:bypassAccessor this.dir = dir3;
            }
        }
        var move: tool.AutoMove = this.move;
        var n3: Int;
        if (this.dir == -1) {
            n3 = super.get_pf().left + this.pfEndMinDist;
        } else {
            var pf2: Platform = super.get_pf();
            n3 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
        }
        move.goto(n3, super.get_pf().walkY);
        var wid: Int = super.get_pf().wid;
        if (wid <= 3) {
            this.move.stop();
        }
        if (super.isNearSpikes()) {
            this.move.stop();
        }
    }

    public override function getMoveSpeedMul(): Float {
        var parent3: Entity;
        var dir: Int;
        var dir3: Int;
        var flag: Bool;
        var moveSpeedMul: Float = this.baseMoveSpeedMul;
        var parent2: Entity = this.parent;
        var value: Float = parent2.cx + parent2.xr - (this.cx + this.xr);
        var distToParent: Float = (value < 0.0 ? -value : value);
        if (this.aTarget != null) {
            moveSpeedMul *= 3.0;
        } else {
            if (this.maxDistFromParent + 0.5 < distToParent) {
                parent3 = this.parent;
                dir = this.dir;
                dir3 = (parent3 == null ? this.dir : ((parent3.cx + parent3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                flag = dir == dir3;
            } else {
                flag = false;
            }
            if (flag) {
                moveSpeedMul *= 4.0;
                if (1.5 * this.maxDistFromParent < distToParent) {
                    moveSpeedMul *= 1.5;
                }
            }
        }
        return moveSpeedMul;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.attached && !this.canAttach()) {
            this.detach();
        }
        if (this.cd.fastCheck.exists(1203765248)) {
            this.clawFuryUpdate();
        }
    }

    public function clawFuryUpdate(): Void {
        var substr: String;
        var value: Float;
        var value2: Float;
        var target: tool.Team.TeamIterator;
        var hits: Bool;
        var flag: Bool;
        var dir: Int;
        var item2: tool.InventItem = this.item;
        var furySkillInfPower: Dynamic = this.furySkillInf.power;
        var rand: libs.Rand = null;
        var flag2: Bool = false;
        var furySkillInfPower3: Float;
        if (furySkillInfPower == null) {
            furySkillInfPower3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(furySkillInfPower);
            switch (typeof) {
                case TInt, TFloat:
                    furySkillInfPower3 = cast(furySkillInfPower, Float);
                case TBool:
                    furySkillInfPower3 = (cast(furySkillInfPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (!(var15 != hl.types.ArrayBase)) {
                        var furySkillInfPower2: Array<Float> = furySkillInfPower;
                        if (furySkillInfPower2.length == 1) {
                            if (flag2 || Cdb.NO_RANDOM) {
                                furySkillInfPower3 = furySkillInfPower2[0];
                            } else {
                                var furySkillInfPower4: Float = furySkillInfPower2[0];
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + rand.rand() * 0.20000000000000007;
                                }
                                var value3: Float = furySkillInfPower4 * value;
                                value2 = (Type.typeof(furySkillInfPower2[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                                furySkillInfPower3 = value2;
                            }
                        } else {
                            if (flag2) {
                                furySkillInfPower3 = (furySkillInfPower2[0] + furySkillInfPower2[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var furySkillInfPower5: Float = furySkillInfPower2[0];
                                    var furySkillInfPower6: Float = furySkillInfPower2[1];
                                    furySkillInfPower3 = furySkillInfPower5 + Math.random() * (furySkillInfPower6 - furySkillInfPower5);
                                } else {
                                    var furySkillInfPower7: Float = furySkillInfPower2[0];
                                    furySkillInfPower3 = furySkillInfPower7 + rand.rand() * (furySkillInfPower2[1] - furySkillInfPower7);
                                }
                            }
                        }
                    } else {
                        if (var15 != String) {
                            furySkillInfPower3 = 0.0;
                        } else {
                            var furySkillInfPower8: String = (furySkillInfPower == null ? null : Std.string(furySkillInfPower));
                            substr = furySkillInfPower8.substr(1, 999);
                            furySkillInfPower3 = cast(Std.parseInt("0x" + substr), Int);
                        }
                    }
                default:
                    furySkillInfPower3 = 0.0;
            }
        }
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, furySkillInfPower3 * this.statusMultiplier);
        var parent: Entity = this.parent;
        if (parent._team == null) {
            target = null;
        } else {
            var team: tool.Team = parent._team;
            target = team.opponentsIterator.reset(team);
        }
        while (target.hasNext()) {
            var target1: Entity = target.next();
            if (target1._targetable) {
                var furySkillArea: tool.Area = this.furySkillArea;
                hits = furySkillArea.hits(target1);
                flag = !hits;
            } else {
                flag = true;
            }
            if (!flag && !target1.cd.fastCheck.exists(1214251008)) {
                var target1Cd: tool.Cooldown = target1.cd;
                target1Cd._setF(1214251008, cast(this.furySkillInf.props.tick, Float) * target1.cd.baseFps, false);
                attackData.setTag(2, Std.is(target1, en.Mob));
                var attackDataCritMul: Float = attackData.critMul;
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind: tool.InventItemKind = item3.kind;
                    switch (kind) {
                        case Weapon(enumParam890):
                            substr = enumParam890;
                        case Active(enumParam891):
                            substr = enumParam891;
                        case Talisman(enumParam892):
                            substr = enumParam892;
                        case BagItem(enumParam893):
                            substr = enumParam893;
                        case __D_Passive:
                            substr = null;
                        case Consumable(enumParam894):
                            substr = enumParam894;
                        case PreciousLoot(enumParam895):
                            substr = enumParam895;
                        case Meta(enumParam896):
                            substr = enumParam896;
                        case Perk(enumParam897):
                            substr = enumParam897;
                        case Skin(enumParam898):
                            substr = enumParam898;
                        case Head(enumParam899):
                            substr = enumParam899;
                        case Aspect(enumParam900):
                            substr = enumParam900;
                        case BossRushStatueUnlock(enumParam901):
                            substr = enumParam901;
                    }
                    item3._itemData = dataItem.byId.get(substr);
                }
                attackData.critMul = attackDataCritMul * cast(item3._itemData.props.limit, Float);
                tool.atk.AttackUtils.hit(attackData, target1);
                if (attackData.isSuccess()) {
                    dir = (target1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (target1.cx + target1.xr) * 24.0 ? -1 : 1));
                    target1.bump(dir * cast(this.furySkillInf.props.bump, Float), -0.1, null);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var prevX: Float = (this.cx + this.xr) * 24.0;
        var prevY: Float = (this.cy + this.yr) * 24.0;
        super.postUpdate();
        if ((cast this.parent : en.Hero) != null && (cast this.parent : en.Hero).spr != null) {
            var alpha: Float = (this.cd.fastCheck.exists(1203765248) ? 0.0 : (cast this.parent : en.Hero).spr.alpha);
            super.set_sprAlpha(alpha);
        }
        if (this.cd.fastCheck.exists(73400320)) {
            var diffY: Float = (this.cy + this.yr) * 24.0 - prevY;
            var diffX: Float = (this.cx + this.xr) * 24.0 - prevX;
            var angle: Float = Math.atan2(diffY, diffX);
            var catAnimAngle: Float = (this.dir == 1 ? -0.9 : -2.3);
            if (Math.abs(angle + 1.57) > 0.1) {
                var spr: HSprite;
                spr = this.spr;
                spr.rotation = angle - catAnimAngle;
            }
        }
        if (this.attached) {
            this.trackParent();
        }
    }

    public override function onTouch(e: Entity): Void {
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.attached;
        }
        return false;
    }

    public override function noPetReaction(): Void {
        var parent: en.Hero = (cast this.parent : en.Hero);
        var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_CAT_NOPET", null);
        if (parent.life > 0 && !parent.destroyed) {
            parent.say(inlineL113, null, null, null);
            if (parent.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = parent.cd;
                var cd3: tool.Cooldown;
                cd3 = parent.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = parent.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / parent.cd.baseFps * 0.7 * cd3.baseFps, false);
                parent.lastSay.hideBg();
                parent.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        this.spr.get_anim().play("Petting", null, null);
        var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_CAT_PET", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(inlineL113, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/weapon/purpleDLC_cat_pet.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_Cat.__eclids;
    }
}
