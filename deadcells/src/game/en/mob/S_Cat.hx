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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_Cat);
    public static var __eclids: Array<Int> = [39194, 35936, 32068, 38538];

    public var attached: Bool;
    public var maxDistFromParent: Float;
    public var furySkill: OldSkill;
    public var furySkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var furySkillArea: tool.Area;
    public var randomClawSkill: OldSkill;
    public var randomClawSkillFollowUp: OldSkill;
    public var randomClawSkillArea: tool.Area;
    public var randomClawSkillAreaDetect: tool.Area;
    public var randomClawSkillB: OldSkill;
    public var randomClawSkillBArea: tool.Area;
    public var statusMultiplier: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem) {
        var var19: String = "";
        this.statusMultiplier = 1.0;
        super(lvl, x, y, "S_Cat", dmgTier, lifeTier, parent, item);
        this.hei = 24.0;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam55):
                    var19 = enumParam55;
                case Active(enumParam56):
                    var19 = enumParam56;
                case Talisman(enumParam57):
                    var19 = enumParam57;
                case BagItem(enumParam58):
                    var19 = enumParam58;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam59):
                    var19 = enumParam59;
                case PreciousLoot(enumParam60):
                    var19 = enumParam60;
                case Meta(enumParam61):
                    var19 = enumParam61;
                case Perk(enumParam62):
                    var19 = enumParam62;
                case Skin(enumParam63):
                    var19 = enumParam63;
                case Head(enumParam64):
                    var19 = enumParam64;
                case Aspect(enumParam65):
                    var19 = enumParam65;
                case BossRushStatueUnlock(enumParam66):
                    var19 = enumParam66;
            }
            item._itemData = dataItem.byId.get(var19);
        }
        this.maxDistFromParent = cast(item._itemData.props.distance, Float);
        super.setAffectS(5, 99999.0);
        super.setAffectS(84, 99999.0);
        this.ignoreDetection = true;
        this.attached = false;
        this.canBePet = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem): en.mob.S_Cat {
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
            this.statusMultiplier = cast((cast Data.affix.byId.get("MaineCoon") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier, Float);
            this.hei *= this.statusMultiplier;
            this.radius *= this.statusMultiplier;
        }
        super.init();
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/weapon/purpleDLC_cat_spawn.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
        var var7: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var7 = 0.0;
            } else {
                var7 = get2.frames;
            }
        } else {
            return false;
        }
        return var7 / this.cd.baseFps >= 0.1;
    });
        this.spr.get_anim().registerStateAnim("AtkSpecialLoop", 5, 1.5, () -> this.cd.fastCheck.exists(1203765248));
        this.spr.get_anim().registerStateAnim("FallLocked", 3, 1.5, function(): Bool {
        var var4: LevelMap;
        var var26: LevelMap;
        var cx2: Int;
        var var28: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        var var70: Bool;
        if (this.attached) {
            var arg0Parent: Entity = this.parent;
            if (arg0Parent._level != null) {
                if (arg0Parent._level == null) {
                    var4 = null;
                } else {
                    var4 = arg0Parent._level.map;
                }
                if (var4 != null) {
                    if (arg0Parent._level == null) {
                        var26 = null;
                    } else {
                        var26 = arg0Parent._level.map;
                    }
                    cx2 = arg0Parent.cx;
                    var28 = arg0Parent.cy + 1;
                    if (cx2 < 0 || cx2 >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[cx2 + var28 * var26.wid] & 1 != 0) {
                        yr2 = arg0Parent.yr;
                        if (arg0Parent._level == null) {
                            var9 = null;
                        } else {
                            var9 = arg0Parent._level.map;
                        }
                        groundYr = var9.getGroundYr(arg0Parent.cx, arg0Parent.cy, arg0Parent.xr, arg0Parent.yr);
                        if (yr2 >= groundYr && arg0Parent.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!arg0Parent.ignoreSlopes && Math.abs(arg0Parent.dy) < 0.1) {
                                if (arg0Parent._level == null) {
                                    var52 = null;
                                } else {
                                    var52 = arg0Parent._level.map;
                                }
                                var54 = arg0Parent.cx;
                                var55 = arg0Parent.cy;
                                var19 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!arg0Parent.ignoreSlopes && Math.abs(arg0Parent.dy) < 0.1) {
                            if (arg0Parent._level == null) {
                                var52 = null;
                            } else {
                                var52 = arg0Parent._level.map;
                            }
                            var54 = arg0Parent.cx;
                            var55 = arg0Parent.cy;
                            var19 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
            var70 = !var19;
        } else {
            var70 = false;
        }
        return var70 && this.parent.dy > 0.0;
    });
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking() && this.getMoveSpeedMul() > this.baseMoveSpeedMul);
        this.spr.get_anim().registerStateAnim("trot", 1, 1.1, () -> this.isWalking());
        this.spr.get_anim().registerStateAnim("Idle", 1, 1.1, () -> this.attached);
        this.spr.get_anim().registerStateAnim("IdleGround", 0, null, null);
        this.spr.get_anim().registerTransition("trot", "run", "TrottoRun", null, null, null);
    }

    public function mariaCineEnd(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var25: Float;
        var var61: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.setPosCase(this.parent.cx + this.parent.dir * 2, this.parent.cy, null, null);
        this.spr.get_anim().play("Petting", null, null);
        var var46: String = GetText.inlineL113(Lang.t, "DLCP_CAT_PET", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var46, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var25 = 0.0;
                } else {
                    var25 = get2.frames;
                }
                var61 = Math.ffloor(var25 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var61 < get3.frames) || !false) {
                    if (var61 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var61;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var61);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/weapon/purpleDLC_cat_pet.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getDepopSound(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function getUseSound(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/weapon/purpleDLC_cat_spawn.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public function canHit(e: Entity, area: tool.Area): Bool {
        var var36: Bool;
        var var17: Float;
        var areaRelativeTo: Entity;
        var var77: Float;
        var areaRelativeTo2: Entity;
        var var21: Bool;
        var var108: Float;
        var areaRelativeTo3: Entity;
        var areaRelativeTo4: Entity;
        var var23: Bool;
        var var168: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var var230: Float;
        var areaRelativeTo7: Entity;
        var var256: Float;
        var areaRelativeTo8: Entity;
        var var281: Bool;
        var var283: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var var336: Bool;
        var var338: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var var16: Float;
        var areaRelativeTo13: Entity;
        var var411: Float;
        var areaRelativeTo14: Entity;
        var areaRelativeTo15: Entity;
        var var453: Float;
        var var463: Float;
        var var491: Float;
        var areaRelativeTo16: Entity;
        var var521: Float;
        var areaRelativeTo17: Entity;
        var var549: Bool;
        var var552: Float;
        var areaRelativeTo18: Entity;
        var areaRelativeTo19: Entity;
        var var607: Bool;
        var var610: Float;
        var areaRelativeTo20: Entity;
        var areaRelativeTo21: Entity;
        if (Std.is(e, en.inter.Door) && ((cast e : en.inter.Door)._breakable == false || Std.is(e, en.inter.door.MoneyDoor))) {
            return false;
        }
        if (e.life > 0 && !e.destroyed && (e.canBeHitBy(this) && e.canBeDetected() || Std.is(e, en.inter.CursedChest))) {
            var parent2: Entity = this.parent;
            var36 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var36 = false;
        }
        if (var36) {
            if (this.parent.affects[48].length <= 0 && area != null) {
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var17 = area.x;
                            } else {
                                areaRelativeTo = area.relativeTo;
                                var17 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (var17 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area.relativeTo == null) {
                                    var77 = area.x;
                                } else {
                                    areaRelativeTo2 = area.relativeTo;
                                    var77 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var21 = var77 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                if (area.relativeTo == null) {
                                    var108 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo3 = area.relativeTo;
                                        var108 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo4 = area.relativeTo;
                                        var108 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                    }
                                }
                                var23 = var108 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (area.relativeTo == null) {
                                    var168 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo5 = area.relativeTo;
                                        var168 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo6 = area.relativeTo;
                                        var168 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                    }
                                }
                            } else {
                                return false;
                            }
                            return var168 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        }
                        if (area.relativeTo == null) {
                            var230 = area.x;
                        } else {
                            areaRelativeTo7 = area.relativeTo;
                            var230 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (var230 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            if (area.relativeTo == null) {
                                var256 = area.x;
                            } else {
                                areaRelativeTo8 = area.relativeTo;
                                var256 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var281 = var256 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            var281 = false;
                        }
                        if (var281) {
                            if (area.relativeTo == null) {
                                var283 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo9 = area.relativeTo;
                                    var283 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo10 = area.relativeTo;
                                    var283 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            var336 = var283 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            var336 = false;
                        }
                        if (var336) {
                            if (area.relativeTo == null) {
                                var338 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo11 = area.relativeTo;
                                    var338 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo12 = area.relativeTo;
                                    var338 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return var338 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    }
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var16 = area.x;
                        } else {
                            areaRelativeTo13 = area.relativeTo;
                            var16 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (area.relativeTo == null) {
                            var411 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                areaRelativeTo14 = area.relativeTo;
                                var411 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                areaRelativeTo15 = area.relativeTo;
                                var411 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var453 = (e.cx + e.xr) * 24.0;
                        var463 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        return (var16 - var453) * (var16 - var453) + (var411 - var463) * (var411 - var463) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    }
                    if (area.relativeTo == null) {
                        var491 = area.x;
                    } else {
                        areaRelativeTo16 = area.relativeTo;
                        var491 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    if ((e.cx + e.xr) * 24.0 >= var491 - area.widPx * 0.5 - e.radius * 0.75) {
                        if (area.relativeTo == null) {
                            var521 = area.x;
                        } else {
                            areaRelativeTo17 = area.relativeTo;
                            var521 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var549 = (e.cx + e.xr) * 24.0 < var521 + area.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var549 = false;
                    }
                    if (var549) {
                        if (area.relativeTo == null) {
                            var552 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                areaRelativeTo18 = area.relativeTo;
                                var552 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                areaRelativeTo19 = area.relativeTo;
                                var552 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        var607 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var552 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var607 = false;
                    }
                    if (var607) {
                        if (area.relativeTo == null) {
                            var610 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                areaRelativeTo20 = area.relativeTo;
                                var610 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                areaRelativeTo21 = area.relativeTo;
                                var610 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var610 + area.heiPx * 0.5 + e.radius * 0.75;
                }
                return false;
            }
        }
        return false;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJump.chargeAnimSequence = function() {
        var play2: AnimManager = this.spr.get_anim().play(this.teleJumpInf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.teleJumpInf.chargeAnimSpd, Float);
        }
    };
        this.teleJump.onJumpEndCallback = function() {
        var arg0Spr: HSprite = this.spr;
        arg0Spr.posChanged = true;
        arg0Spr.rotation = 0.0;
        this.spr.get_anim().play("jumpLand", null, null);
        this.lockAiS(0.6);
        this.aTarget = null;
    };
        var randomClawSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("randomClaw");
        this.randomClawSkill = super.createOldSkill(randomClawSkillInf.id, null);
        this.randomClawSkill.useMobSkillInfos(randomClawSkillInf, 1.0);
        var randomClawSkillFollowUpInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("randomClawFollowUp");
        this.randomClawSkillFollowUp = super.createOldSkill(randomClawSkillFollowUpInf.id, null);
        this.randomClawSkillFollowUp.useMobSkillInfos(randomClawSkillFollowUpInf, 1.0);
        this.randomClawSkillArea = new tool.Area(randomClawSkillInf.radius * this.statusMultiplier * 24.0, null);
        this.randomClawSkillArea.setRelativePos(this, cast(randomClawSkillInf.props.x, Float) * 24.0, cast(randomClawSkillInf.props.y, Float) * 24.0);
        this.randomClawSkillAreaDetect = new tool.Area(randomClawSkillInf.radius * this.statusMultiplier * 0.6 * 24.0, null);
        this.randomClawSkillAreaDetect.setRelativePos(this, cast(randomClawSkillInf.props.x, Float) * 24.0, cast(randomClawSkillInf.props.y, Float) * 24.0);
        this.randomClawSkill.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(randomClawSkillInf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(randomClawSkillInf.chargeAnimSpd, Float);
        }
        this.randomClawSkill.playChargeSfx(null, null, false, 0.0, null);
        this.lockAiS(randomClawSkillInf.charge);
        return;
    };
        this.randomClawSkill.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(randomClawSkillInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(randomClawSkillInf.execAnimSpd, Float);
        }
        this._level.fx.playWeaponFx(this, randomClawSkillInf.fxId, 1.0, null, null, null);
        this.randomClawSkill.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        this.randomClawSkill.dynOnExecute = function(__lam0: Float): Void { __anon_28489(__ClosureCtx_13756.Ctx(this, randomClawSkillInf), __lam0); };
        this.randomClawSkillFollowUp.dynOnAttackAnim = function(): Void { this.randomClawSkillFollowUp.playReleaseSfx(null, null, false, 0.0, null); };
        this.randomClawSkillFollowUp.dynOnExecute = function(__lam0: Float): Void { __anon_28491(__ClosureCtx_13756.Ctx(this, randomClawSkillFollowUpInf), __lam0); };
        var randomClawSkillBInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("randomClawB");
        this.randomClawSkillB = super.createOldSkill(randomClawSkillBInf.id, null);
        this.randomClawSkillB.useMobSkillInfos(randomClawSkillBInf, 1.0);
        this.randomClawSkillBArea = new tool.Area(randomClawSkillBInf.radius * this.statusMultiplier * 24.0, null);
        this.randomClawSkillBArea.setRelativePos(this, cast(randomClawSkillBInf.props.x, Float) * 24.0, cast(randomClawSkillBInf.props.y, Float) * 24.0);
        this.randomClawSkillB.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(randomClawSkillBInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(randomClawSkillBInf.execAnimSpd, Float);
        }
        this.randomClawSkillB.playChargeSfx(null, null, false, 0.0, null);
        this.lockAiS(randomClawSkillBInf.charge);
        return;
    };
        this.randomClawSkillB.dynOnAttackAnim = function(): Void { this.randomClawSkillB.playReleaseSfx(null, null, false, 0.0, null); };
        this.randomClawSkillB.dynOnExecute = function(__lam0: Float): Void { __anon_28494(__ClosureCtx_13756.Ctx(this, randomClawSkillBInf), __lam0); };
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
        var var18: String = "";
        var cdInst: tool.Cooldown.CdInst;
        var totalDuration: Float = cast(this.furySkillInf.props.duration, Float) + this.furySkillInf.charge;
        this.detach();
        this.lockAiS(totalDuration);
        var itemEquipped: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
        var parent3: en.Hero = (cast this.parent : en.Hero);
        if (itemEquipped._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemEquippedKind: tool.InventItemKind = itemEquipped.kind;
            switch (itemEquippedKind) {
                case Weapon(enumParam198):
                    var18 = enumParam198;
                case Active(enumParam199):
                    var18 = enumParam199;
                case Talisman(enumParam200):
                    var18 = enumParam200;
                case BagItem(enumParam201):
                    var18 = enumParam201;
                case __D_Passive:
                    var18 = null;
                case Consumable(enumParam202):
                    var18 = enumParam202;
                case PreciousLoot(enumParam203):
                    var18 = enumParam203;
                case Meta(enumParam204):
                    var18 = enumParam204;
                case Perk(enumParam205):
                    var18 = enumParam205;
                case Skin(enumParam206):
                    var18 = enumParam206;
                case Head(enumParam207):
                    var18 = enumParam207;
                case Aspect(enumParam208):
                    var18 = enumParam208;
                case BossRushStatueUnlock(enumParam209):
                    var18 = enumParam209;
            }
            itemEquipped._itemData = dataItem.byId.get(var18);
        }
        parent3.startCooldownForItem(itemEquipped, itemEquipped._itemData.props.cooldown);
        var cd2: tool.Cooldown = this.cd;
        var var79: Float = Math.ffloor(this.furySkillInf.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1205862400);
        if (get2 == null || !(var79 < get2.frames) || !false) {
            if (var79 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var79;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1205862400, var79);
                    cd2.fastCheck.set(1205862400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().play("AtkSpecialLaunch", null, null);
        this.setAffectS(4, totalDuration, true);
        var var37: Array<Float> = catInitPosX;
        var37[0] = (this.cx + this.xr) * 24.0;
        var var112: Array<Float> = catInitPosY;
        var112[0] = (this.cy + this.yr) * 24.0;
        var parent4: Entity = this.parent;
        var var128: Array<Float> = catTargetPosX;
        var128[0] = (parent4.cx + parent4.xr) * 24.0 + this.dir * cast(this.furySkillInf.props.distance, Float) * 24.0;
        var parent2: Entity = this.parent;
        var var153: Array<Float> = catTargetPosY;
        var153[0] = (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5;
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        var playCustomSequence2: AnimManager = (cast this.parent : en.Hero).spr.get_anim().playCustomSequence("AtkBatVolley", 4, 20, null);
        if (!playCustomSequence2.destroyed && playCustomSequence2.stack.length > 0) {
            playCustomSequence2.stack[playCustomSequence2.stack.length - 1].speed = cast(this.furySkillInf.props.speed, Float);
        }
        return;
    };
        this.furySkill.dynOnCharging = function(__lam0: Float): Void { __anon_28497(__ClosureCtx_13761.Ctx(this, catInitPosX, catInitPosY, catTargetPosX, catTargetPosY, furyChargeParabola), __lam0); };
        this.furySkill.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play(this.furySkillInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.furySkillInf.execAnimSpd, Float);
        }
        this._level.fx.catSpecialFury(this.parent, this.furySkillInf.fxId);
        this.furySkill.playReleaseSfx(null, null, false, 0.0, null);
    };
        this.furySkill.dynOnExecute = function(__lam0: Float): Void { __anon_28499(__ClosureCtx_13763.Ctx(this, catTargetPosX, catTargetPosY), __lam0); };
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
        var var24: Bool;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var24 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var24 = true;
        }
        if (!var24 && this.canAttach() && !en.mob.S_Cat.heroHasCatAttached) {
            var audioTmp3 = this._level.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/weapon/purpleDLC_cat_onShoulders.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
        var var20: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var20) {
            this.onDirChange(var20);
        }
        this.dir = var20;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumpToParent") {
            this.teleJump.prepare(null);
        }
    }

    public override function behaviourAi(): Void {
        var cd3: tool.Cooldown;
        var var78: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var120: tool.Team;
        var e1: Entity;
        var e1Affects: Array<Dynamic>;
        var randomClawSkillAreaDetect2: tool.Area;
        var var139: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var146: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var155: Float;
        var e1Radius: Float;
        var var157: Float;
        var widPx2: Float;
        var var168: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var175: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var186: Float;
        var e1Radius2: Float;
        var var188: Float;
        var widPx3: Float;
        var var33: Bool;
        var var199: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var215: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var228: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var239: Float;
        var e1Hei: Float;
        var var243: Float;
        var e1Hei2: Float;
        var var247: Float;
        var widPx4: Float;
        var var35: Bool;
        var var259: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var275: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var288: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var299: Float;
        var e1Hei3: Float;
        var var303: Float;
        var e1Hei4: Float;
        var var307: Float;
        var widPx5: Float;
        var var136: Bool;
        var var321: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var328: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var339: Float;
        var e1Radius3: Float;
        var var341: Float;
        var widPx6: Float;
        var var347: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var354: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var365: Float;
        var e1Radius4: Float;
        var var367: Float;
        var widPx7: Float;
        var var372: Bool;
        var var374: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var390: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var403: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var414: Float;
        var e1Hei5: Float;
        var var418: Float;
        var e1Hei6: Float;
        var var422: Float;
        var heiPx2: Float;
        var var427: Bool;
        var var429: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var445: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var458: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var469: Float;
        var e1Hei7: Float;
        var var473: Float;
        var e1Hei8: Float;
        var var477: Float;
        var heiPx3: Float;
        var var487: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var492: Float;
        var relativeTo27: Entity;
        var var503: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var517: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var531: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var545: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var551: Float;
        var e1Hei9: Float;
        var var555: Float;
        var widPx8: Float;
        var var568: Float;
        var e1Radius5: Float;
        var var570: Float;
        var widPx9: Float;
        var var572: Float;
        var e1Radius6: Float;
        var var583: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var588: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var602: Float;
        var widPx10: Float;
        var var606: Float;
        var e1Radius7: Float;
        var var613: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var618: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var630: Float;
        var widPx11: Float;
        var var636: Float;
        var e1Radius8: Float;
        var var641: Bool;
        var var644: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var658: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var672: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var686: Float;
        var e1Hei10: Float;
        var var690: Float;
        var heiPx4: Float;
        var var694: Float;
        var e1Radius9: Float;
        var var699: Bool;
        var var702: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var716: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var730: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var744: Float;
        var e1Hei11: Float;
        var var748: Float;
        var heiPx5: Float;
        var var752: Float;
        var e1Radius10: Float;
        var is2: Bool;
        var randomClawSkillAreaDetect3: tool.Area;
        var canHit2: Bool;
        var randomClawSkillBArea2: tool.Area;
        var var777: Float;
        var relativeTo44: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var784: Float;
        var relativeTo45: Entity;
        var e1Cx15: Int;
        var e1Cx16: Float;
        var e1Xr8: Float;
        var var795: Float;
        var e1Radius11: Float;
        var var797: Float;
        var widPx12: Float;
        var var809: Float;
        var relativeTo46: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var816: Float;
        var relativeTo47: Entity;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr9: Float;
        var var827: Float;
        var e1Radius12: Float;
        var var829: Float;
        var widPx13: Float;
        var var840: Bool;
        var var842: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var858: Float;
        var relativeTo50: Entity;
        var relativeTo51: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var871: Float;
        var hei9: Float;
        var e1Cy15: Int;
        var e1Cy16: Float;
        var e1Yr8: Float;
        var var882: Float;
        var e1Hei12: Float;
        var var886: Float;
        var e1Hei13: Float;
        var var890: Float;
        var widPx14: Float;
        var var40: Bool;
        var var902: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var cy34: Int;
        var cy35: Float;
        var yr18: Float;
        var var918: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var cy36: Int;
        var cy37: Float;
        var yr19: Float;
        var var931: Float;
        var hei10: Float;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr9: Float;
        var var942: Float;
        var e1Hei14: Float;
        var var946: Float;
        var e1Hei15: Float;
        var var950: Float;
        var widPx15: Float;
        var var773: Bool;
        var var964: Float;
        var relativeTo56: Entity;
        var cx20: Int;
        var cx21: Float;
        var xr11: Float;
        var var971: Float;
        var relativeTo57: Entity;
        var e1Cx19: Int;
        var e1Cx20: Float;
        var e1Xr10: Float;
        var var982: Float;
        var e1Radius13: Float;
        var var984: Float;
        var widPx16: Float;
        var var990: Float;
        var relativeTo58: Entity;
        var cx22: Int;
        var cx23: Float;
        var xr12: Float;
        var var997: Float;
        var relativeTo59: Entity;
        var e1Cx21: Int;
        var e1Cx22: Float;
        var e1Xr11: Float;
        var var1008: Float;
        var e1Radius14: Float;
        var var1010: Float;
        var widPx17: Float;
        var var1015: Bool;
        var var1017: Float;
        var relativeTo60: Entity;
        var relativeTo61: Entity;
        var cy38: Int;
        var cy39: Float;
        var yr20: Float;
        var var1033: Float;
        var relativeTo62: Entity;
        var relativeTo63: Entity;
        var cy40: Int;
        var cy41: Float;
        var yr21: Float;
        var var1046: Float;
        var hei11: Float;
        var e1Cy19: Int;
        var e1Cy20: Float;
        var e1Yr10: Float;
        var var1057: Float;
        var e1Hei16: Float;
        var var1061: Float;
        var e1Hei17: Float;
        var var1065: Float;
        var heiPx6: Float;
        var var1070: Bool;
        var var1072: Float;
        var relativeTo64: Entity;
        var relativeTo65: Entity;
        var cy42: Int;
        var cy43: Float;
        var yr22: Float;
        var var1088: Float;
        var relativeTo66: Entity;
        var relativeTo67: Entity;
        var cy44: Int;
        var cy45: Float;
        var yr23: Float;
        var var1101: Float;
        var hei12: Float;
        var e1Cy21: Int;
        var e1Cy22: Float;
        var e1Yr11: Float;
        var var1112: Float;
        var e1Hei18: Float;
        var var1116: Float;
        var e1Hei19: Float;
        var var1120: Float;
        var heiPx7: Float;
        var var1130: Float;
        var relativeTo68: Entity;
        var cx24: Int;
        var cx25: Float;
        var xr13: Float;
        var var1135: Float;
        var relativeTo69: Entity;
        var var1146: Float;
        var relativeTo70: Entity;
        var relativeTo71: Entity;
        var cy46: Int;
        var cy47: Float;
        var yr24: Float;
        var var1160: Float;
        var relativeTo72: Entity;
        var relativeTo73: Entity;
        var cy48: Int;
        var cy49: Float;
        var yr25: Float;
        var var1174: Float;
        var hei13: Float;
        var e1Cx23: Int;
        var e1Cx24: Float;
        var e1Xr12: Float;
        var var1188: Float;
        var e1Cy23: Int;
        var e1Cy24: Float;
        var e1Yr12: Float;
        var var1194: Float;
        var e1Hei20: Float;
        var var1198: Float;
        var widPx18: Float;
        var var1212: Float;
        var e1Radius15: Float;
        var var1214: Float;
        var widPx19: Float;
        var var1217: Float;
        var e1Radius16: Float;
        var var1228: Float;
        var relativeTo74: Entity;
        var cx26: Int;
        var cx27: Float;
        var xr14: Float;
        var var1233: Float;
        var relativeTo75: Entity;
        var e1Cx25: Int;
        var e1Cx26: Float;
        var e1Xr13: Float;
        var var1247: Float;
        var widPx20: Float;
        var var1251: Float;
        var e1Radius17: Float;
        var var1258: Float;
        var relativeTo76: Entity;
        var cx28: Int;
        var cx29: Float;
        var xr15: Float;
        var var1263: Float;
        var relativeTo77: Entity;
        var e1Cx27: Int;
        var e1Cx28: Float;
        var e1Xr14: Float;
        var var1275: Float;
        var widPx21: Float;
        var var1281: Float;
        var e1Radius18: Float;
        var var1286: Bool;
        var var1289: Float;
        var relativeTo78: Entity;
        var relativeTo79: Entity;
        var cy50: Int;
        var cy51: Float;
        var yr26: Float;
        var var1303: Float;
        var relativeTo80: Entity;
        var relativeTo81: Entity;
        var cy52: Int;
        var cy53: Float;
        var yr27: Float;
        var var1317: Float;
        var hei14: Float;
        var e1Cy25: Int;
        var e1Cy26: Float;
        var e1Yr13: Float;
        var var1331: Float;
        var e1Hei21: Float;
        var var1335: Float;
        var heiPx8: Float;
        var var1339: Float;
        var e1Radius19: Float;
        var var1344: Bool;
        var var1347: Float;
        var relativeTo82: Entity;
        var relativeTo83: Entity;
        var cy54: Int;
        var cy55: Float;
        var yr28: Float;
        var var1361: Float;
        var relativeTo84: Entity;
        var relativeTo85: Entity;
        var cy56: Int;
        var cy57: Float;
        var yr29: Float;
        var var1375: Float;
        var hei15: Float;
        var e1Cy27: Int;
        var e1Cy28: Float;
        var e1Yr14: Float;
        var var1389: Float;
        var e1Hei22: Float;
        var var1393: Float;
        var heiPx9: Float;
        var var1397: Float;
        var e1Radius20: Float;
        var is3: Bool;
        var randomClawSkillBArea3: tool.Area;
        var canHit3: Bool;
        if (this.parent.life <= 0 || this.cd.fastCheck.exists(73400320) || this.cd.fastCheck.exists(1205862400) || this.cd.fastCheck.exists(1203765248) || this._level.game.hasCinematic()) {
            return;
        }
        if (this.parent.get_pf() != null && this.parent.get_pf() != super.get_pf() && !this.attached) {
            if (this.aTarget != null && this.aTarget.get_pf() == super.get_pf()) {
                if (!this.cd.fastCheck.exists(1212153856)) {
                    cd3 = this.cd;
                    var78 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(1212153856);
                    if (get3 == null || !(var78 < get3.frames) || !false) {
                        if (var78 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var78;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1212153856, var78);
                                cd3.fastCheck.set(1212153856, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
                }
            } else {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(1212153856);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                this.teleJump.prepare(null);
            }
        } else {
            if (this.parent.get_pf() == super.get_pf()) {
                cd4 = this.cd;
                get4 = cd4.fastCheck.get(1212153856);
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            }
        }
        if (this.parent.affects[48].length <= 0) {
            var parent2: Entity = this.parent;
            if (parent2._team == null) {
                e = null;
            } else {
                var120 = parent2._team;
                e = var120.opponentsIterator.reset(var120);
            }
            while (e.hasNext()) {
                e1 = e.next();
                e1Affects = e1.affects;
                if (e1.affects[76].length > 0) {
                    continue;
                }
                if (e1._targetable) {
                    randomClawSkillAreaDetect2 = this.randomClawSkillAreaDetect;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (randomClawSkillAreaDetect2.isCircle) {
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var139 = randomClawSkillAreaDetect2.x;
                                } else {
                                    relativeTo3 = randomClawSkillAreaDetect2.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var146 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = randomClawSkillAreaDetect2.relativeTo;
                                    var139 = var146 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var155 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var157 = var155 - e1.radius;
                                widPx2 = randomClawSkillAreaDetect2.widPx;
                                if (var139 >= var157 - randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var168 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        relativeTo4 = randomClawSkillAreaDetect2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var175 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = randomClawSkillAreaDetect2.relativeTo;
                                        var168 = var175 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var186 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var188 = var186 + e1.radius;
                                    widPx3 = randomClawSkillAreaDetect2.widPx;
                                    var33 = var168 < var188 + randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var33 = false;
                                }
                                if (var33) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var199 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo6 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = randomClawSkillAreaDetect2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var215 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = randomClawSkillAreaDetect2.relativeTo;
                                            var199 = var215 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            relativeTo9 = randomClawSkillAreaDetect2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var228 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var199 = var228 - relativeTo9.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var239 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var243 = var239 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var247 = var243 - e1.hei * 0.5;
                                    widPx4 = randomClawSkillAreaDetect2.widPx;
                                    var35 = var199 >= var247 - randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var35 = false;
                                }
                                if (var35) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var259 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo10 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = randomClawSkillAreaDetect2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var275 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = randomClawSkillAreaDetect2.relativeTo;
                                            var259 = var275 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            relativeTo13 = randomClawSkillAreaDetect2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var288 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var259 = var288 - relativeTo13.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var299 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var303 = var299 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var307 = var303 + e1.hei * 0.5;
                                    widPx5 = randomClawSkillAreaDetect2.widPx;
                                    var136 = var259 < var307 + randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var136 = false;
                                }
                            } else {
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var321 = randomClawSkillAreaDetect2.x;
                                } else {
                                    relativeTo14 = randomClawSkillAreaDetect2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var328 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = randomClawSkillAreaDetect2.relativeTo;
                                    var321 = var328 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var339 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var341 = var339 - e1.radius;
                                widPx6 = randomClawSkillAreaDetect2.widPx;
                                if (var321 >= var341 - randomClawSkillAreaDetect2.widPx * 0.5) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var347 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        relativeTo16 = randomClawSkillAreaDetect2.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var354 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = randomClawSkillAreaDetect2.relativeTo;
                                        var347 = var354 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var365 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var367 = var365 + e1.radius;
                                    widPx7 = randomClawSkillAreaDetect2.widPx;
                                    var372 = var347 < var367 + randomClawSkillAreaDetect2.widPx * 0.5;
                                } else {
                                    var372 = false;
                                }
                                if (var372) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var374 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo18 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = randomClawSkillAreaDetect2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var390 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = randomClawSkillAreaDetect2.relativeTo;
                                            var374 = var390 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            relativeTo21 = randomClawSkillAreaDetect2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var403 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var374 = var403 - relativeTo21.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var414 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var418 = var414 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var422 = var418 - e1.hei * 0.5;
                                    heiPx2 = randomClawSkillAreaDetect2.heiPx;
                                    var427 = var374 >= var422 - randomClawSkillAreaDetect2.heiPx * 0.5;
                                } else {
                                    var427 = false;
                                }
                                if (var427) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var429 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo22 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = randomClawSkillAreaDetect2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var445 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = randomClawSkillAreaDetect2.relativeTo;
                                            var429 = var445 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            relativeTo25 = randomClawSkillAreaDetect2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var458 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var429 = var458 - relativeTo25.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var469 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var473 = var469 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var477 = var473 + e1.hei * 0.5;
                                    heiPx3 = randomClawSkillAreaDetect2.heiPx;
                                    var136 = var429 < var477 + randomClawSkillAreaDetect2.heiPx * 0.5;
                                } else {
                                    var136 = false;
                                }
                            }
                        } else {
                            if (randomClawSkillAreaDetect2.isCircle) {
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var487 = randomClawSkillAreaDetect2.x;
                                } else {
                                    relativeTo26 = randomClawSkillAreaDetect2.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var492 = cx11 + relativeTo26.xr;
                                    relativeTo27 = randomClawSkillAreaDetect2.relativeTo;
                                    var487 = var492 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var503 = randomClawSkillAreaDetect2.y;
                                } else {
                                    relativeTo28 = randomClawSkillAreaDetect2.relativeTo;
                                    if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = randomClawSkillAreaDetect2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var517 = cy19 + relativeTo29.yr;
                                        relativeTo30 = randomClawSkillAreaDetect2.relativeTo;
                                        var503 = var517 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo31 = randomClawSkillAreaDetect2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var531 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var503 = var531 * 24.0 - relativeTo31.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var545 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var551 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var555 = var551 - e1.hei * 0.5;
                                widPx8 = randomClawSkillAreaDetect2.widPx;
                                var568 = randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var570 = var568 + e1.radius;
                                widPx9 = randomClawSkillAreaDetect2.widPx;
                                var572 = randomClawSkillAreaDetect2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var136 = (var487 - var545) * (var487 - var545) + (var503 - var555) * (var503 - var555) <= var570 * (var572 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var583 = randomClawSkillAreaDetect2.x;
                                } else {
                                    relativeTo32 = randomClawSkillAreaDetect2.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var588 = cx13 + relativeTo32.xr;
                                    relativeTo33 = randomClawSkillAreaDetect2.relativeTo;
                                    var583 = var588 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var602 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = randomClawSkillAreaDetect2.widPx;
                                var606 = var583 - randomClawSkillAreaDetect2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var602 >= var606 - e1.radius * 0.75) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var613 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        relativeTo34 = randomClawSkillAreaDetect2.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var618 = cx15 + relativeTo34.xr;
                                        relativeTo35 = randomClawSkillAreaDetect2.relativeTo;
                                        var613 = var618 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var630 = e1Cx14 + e1.xr;
                                    widPx11 = randomClawSkillAreaDetect2.widPx;
                                    var636 = var613 + randomClawSkillAreaDetect2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var641 = var630 * 24.0 < var636 + e1.radius * 0.75;
                                } else {
                                    var641 = false;
                                }
                                if (var641) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var644 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo36 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = randomClawSkillAreaDetect2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var658 = cy23 + relativeTo37.yr;
                                            relativeTo38 = randomClawSkillAreaDetect2.relativeTo;
                                            var644 = var658 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            relativeTo39 = randomClawSkillAreaDetect2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var672 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var644 = var672 * 24.0 - relativeTo39.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var686 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var690 = var686 - e1.hei * 0.5;
                                    heiPx4 = randomClawSkillAreaDetect2.heiPx;
                                    var694 = var644 - randomClawSkillAreaDetect2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var699 = var690 >= var694 - e1.radius * 0.75;
                                } else {
                                    var699 = false;
                                }
                                if (var699) {
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var702 = randomClawSkillAreaDetect2.y;
                                    } else {
                                        relativeTo40 = randomClawSkillAreaDetect2.relativeTo;
                                        if (randomClawSkillAreaDetect2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = randomClawSkillAreaDetect2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var716 = cy27 + relativeTo41.yr;
                                            relativeTo42 = randomClawSkillAreaDetect2.relativeTo;
                                            var702 = var716 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            relativeTo43 = randomClawSkillAreaDetect2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var730 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var702 = var730 * 24.0 - relativeTo43.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var744 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var748 = var744 - e1.hei * 0.5;
                                    heiPx5 = randomClawSkillAreaDetect2.heiPx;
                                    var752 = var702 + randomClawSkillAreaDetect2.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var136 = var748 < var752 + e1.radius * 0.75;
                                } else {
                                    var136 = false;
                                }
                            }
                        }
                    } else {
                        var136 = false;
                    }
                } else {
                    var136 = false;
                }
                if (var136 && this.randomClawSkill.isReady()) {
                    is2 = Std.is(e1, en.Mob);
                    if (is2) {
                        this.aTarget = e1;
                    }
                    randomClawSkillAreaDetect3 = this.randomClawSkillAreaDetect;
                    canHit2 = this.canHit(e1, this.randomClawSkillAreaDetect);
                    if (canHit2) {
                        this.randomClawSkill.prepare(null);
                    }
                    break;
                }
                if (e1._targetable) {
                    randomClawSkillBArea2 = this.randomClawSkillBArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (randomClawSkillBArea2.isCircle) {
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var777 = randomClawSkillBArea2.x;
                                } else {
                                    relativeTo44 = randomClawSkillBArea2.relativeTo;
                                    cx16 = relativeTo44.cx;
                                    cx17 = relativeTo44.cx;
                                    xr9 = relativeTo44.xr;
                                    var784 = (cx17 + relativeTo44.xr) * 24.0;
                                    relativeTo45 = randomClawSkillBArea2.relativeTo;
                                    var777 = var784 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                e1Cx15 = e1.cx;
                                e1Cx16 = e1.cx;
                                e1Xr8 = e1.xr;
                                var795 = (e1Cx16 + e1.xr) * 24.0;
                                e1Radius11 = e1.radius;
                                var797 = var795 - e1.radius;
                                widPx12 = randomClawSkillBArea2.widPx;
                                if (var777 >= var797 - randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var809 = randomClawSkillBArea2.x;
                                    } else {
                                        relativeTo46 = randomClawSkillBArea2.relativeTo;
                                        cx18 = relativeTo46.cx;
                                        cx19 = relativeTo46.cx;
                                        xr10 = relativeTo46.xr;
                                        var816 = (cx19 + relativeTo46.xr) * 24.0;
                                        relativeTo47 = randomClawSkillBArea2.relativeTo;
                                        var809 = var816 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    e1Cx17 = e1.cx;
                                    e1Cx18 = e1.cx;
                                    e1Xr9 = e1.xr;
                                    var827 = (e1Cx18 + e1.xr) * 24.0;
                                    e1Radius12 = e1.radius;
                                    var829 = var827 + e1.radius;
                                    widPx13 = randomClawSkillBArea2.widPx;
                                    var840 = var809 < var829 + randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var840 = false;
                                }
                                if (var840) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var842 = randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo48 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo49 = randomClawSkillBArea2.relativeTo;
                                            cy30 = relativeTo49.cy;
                                            cy31 = relativeTo49.cy;
                                            yr16 = relativeTo49.yr;
                                            var858 = (cy31 + relativeTo49.yr) * 24.0;
                                            relativeTo50 = randomClawSkillBArea2.relativeTo;
                                            var842 = var858 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            relativeTo51 = randomClawSkillBArea2.relativeTo;
                                            cy32 = relativeTo51.cy;
                                            cy33 = relativeTo51.cy;
                                            yr17 = relativeTo51.yr;
                                            var871 = (cy33 + relativeTo51.yr) * 24.0;
                                            hei9 = relativeTo51.hei;
                                            var842 = var871 - relativeTo51.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    e1Cy15 = e1.cy;
                                    e1Cy16 = e1.cy;
                                    e1Yr8 = e1.yr;
                                    var882 = (e1Cy16 + e1.yr) * 24.0;
                                    e1Hei12 = e1.hei;
                                    var886 = var882 - e1.hei * 0.5;
                                    e1Hei13 = e1.hei;
                                    var890 = var886 - e1.hei * 0.5;
                                    widPx14 = randomClawSkillBArea2.widPx;
                                    var40 = var842 >= var890 - randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var40 = false;
                                }
                                if (var40) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var902 = randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo52 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo53 = randomClawSkillBArea2.relativeTo;
                                            cy34 = relativeTo53.cy;
                                            cy35 = relativeTo53.cy;
                                            yr18 = relativeTo53.yr;
                                            var918 = (cy35 + relativeTo53.yr) * 24.0;
                                            relativeTo54 = randomClawSkillBArea2.relativeTo;
                                            var902 = var918 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            relativeTo55 = randomClawSkillBArea2.relativeTo;
                                            cy36 = relativeTo55.cy;
                                            cy37 = relativeTo55.cy;
                                            yr19 = relativeTo55.yr;
                                            var931 = (cy37 + relativeTo55.yr) * 24.0;
                                            hei10 = relativeTo55.hei;
                                            var902 = var931 - relativeTo55.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    e1Cy17 = e1.cy;
                                    e1Cy18 = e1.cy;
                                    e1Yr9 = e1.yr;
                                    var942 = (e1Cy18 + e1.yr) * 24.0;
                                    e1Hei14 = e1.hei;
                                    var946 = var942 - e1.hei * 0.5;
                                    e1Hei15 = e1.hei;
                                    var950 = var946 + e1.hei * 0.5;
                                    widPx15 = randomClawSkillBArea2.widPx;
                                    var773 = var902 < var950 + randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var773 = false;
                                }
                            } else {
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var964 = randomClawSkillBArea2.x;
                                } else {
                                    relativeTo56 = randomClawSkillBArea2.relativeTo;
                                    cx20 = relativeTo56.cx;
                                    cx21 = relativeTo56.cx;
                                    xr11 = relativeTo56.xr;
                                    var971 = (cx21 + relativeTo56.xr) * 24.0;
                                    relativeTo57 = randomClawSkillBArea2.relativeTo;
                                    var964 = var971 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                e1Cx19 = e1.cx;
                                e1Cx20 = e1.cx;
                                e1Xr10 = e1.xr;
                                var982 = (e1Cx20 + e1.xr) * 24.0;
                                e1Radius13 = e1.radius;
                                var984 = var982 - e1.radius;
                                widPx16 = randomClawSkillBArea2.widPx;
                                if (var964 >= var984 - randomClawSkillBArea2.widPx * 0.5) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var990 = randomClawSkillBArea2.x;
                                    } else {
                                        relativeTo58 = randomClawSkillBArea2.relativeTo;
                                        cx22 = relativeTo58.cx;
                                        cx23 = relativeTo58.cx;
                                        xr12 = relativeTo58.xr;
                                        var997 = (cx23 + relativeTo58.xr) * 24.0;
                                        relativeTo59 = randomClawSkillBArea2.relativeTo;
                                        var990 = var997 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    e1Cx21 = e1.cx;
                                    e1Cx22 = e1.cx;
                                    e1Xr11 = e1.xr;
                                    var1008 = (e1Cx22 + e1.xr) * 24.0;
                                    e1Radius14 = e1.radius;
                                    var1010 = var1008 + e1.radius;
                                    widPx17 = randomClawSkillBArea2.widPx;
                                    var1015 = var990 < var1010 + randomClawSkillBArea2.widPx * 0.5;
                                } else {
                                    var1015 = false;
                                }
                                if (var1015) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1017 = randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo60 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo61 = randomClawSkillBArea2.relativeTo;
                                            cy38 = relativeTo61.cy;
                                            cy39 = relativeTo61.cy;
                                            yr20 = relativeTo61.yr;
                                            var1033 = (cy39 + relativeTo61.yr) * 24.0;
                                            relativeTo62 = randomClawSkillBArea2.relativeTo;
                                            var1017 = var1033 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            relativeTo63 = randomClawSkillBArea2.relativeTo;
                                            cy40 = relativeTo63.cy;
                                            cy41 = relativeTo63.cy;
                                            yr21 = relativeTo63.yr;
                                            var1046 = (cy41 + relativeTo63.yr) * 24.0;
                                            hei11 = relativeTo63.hei;
                                            var1017 = var1046 - relativeTo63.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    e1Cy19 = e1.cy;
                                    e1Cy20 = e1.cy;
                                    e1Yr10 = e1.yr;
                                    var1057 = (e1Cy20 + e1.yr) * 24.0;
                                    e1Hei16 = e1.hei;
                                    var1061 = var1057 - e1.hei * 0.5;
                                    e1Hei17 = e1.hei;
                                    var1065 = var1061 - e1.hei * 0.5;
                                    heiPx6 = randomClawSkillBArea2.heiPx;
                                    var1070 = var1017 >= var1065 - randomClawSkillBArea2.heiPx * 0.5;
                                } else {
                                    var1070 = false;
                                }
                                if (var1070) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1072 = randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo64 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo65 = randomClawSkillBArea2.relativeTo;
                                            cy42 = relativeTo65.cy;
                                            cy43 = relativeTo65.cy;
                                            yr22 = relativeTo65.yr;
                                            var1088 = (cy43 + relativeTo65.yr) * 24.0;
                                            relativeTo66 = randomClawSkillBArea2.relativeTo;
                                            var1072 = var1088 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            relativeTo67 = randomClawSkillBArea2.relativeTo;
                                            cy44 = relativeTo67.cy;
                                            cy45 = relativeTo67.cy;
                                            yr23 = relativeTo67.yr;
                                            var1101 = (cy45 + relativeTo67.yr) * 24.0;
                                            hei12 = relativeTo67.hei;
                                            var1072 = var1101 - relativeTo67.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    e1Cy21 = e1.cy;
                                    e1Cy22 = e1.cy;
                                    e1Yr11 = e1.yr;
                                    var1112 = (e1Cy22 + e1.yr) * 24.0;
                                    e1Hei18 = e1.hei;
                                    var1116 = var1112 - e1.hei * 0.5;
                                    e1Hei19 = e1.hei;
                                    var1120 = var1116 + e1.hei * 0.5;
                                    heiPx7 = randomClawSkillBArea2.heiPx;
                                    var773 = var1072 < var1120 + randomClawSkillBArea2.heiPx * 0.5;
                                } else {
                                    var773 = false;
                                }
                            }
                        } else {
                            if (randomClawSkillBArea2.isCircle) {
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var1130 = randomClawSkillBArea2.x;
                                } else {
                                    relativeTo68 = randomClawSkillBArea2.relativeTo;
                                    cx24 = relativeTo68.cx;
                                    cx25 = relativeTo68.cx;
                                    xr13 = relativeTo68.xr;
                                    var1135 = cx25 + relativeTo68.xr;
                                    relativeTo69 = randomClawSkillBArea2.relativeTo;
                                    var1130 = var1135 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var1146 = randomClawSkillBArea2.y;
                                } else {
                                    relativeTo70 = randomClawSkillBArea2.relativeTo;
                                    if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo71 = randomClawSkillBArea2.relativeTo;
                                        cy46 = relativeTo71.cy;
                                        cy47 = relativeTo71.cy;
                                        yr24 = relativeTo71.yr;
                                        var1160 = cy47 + relativeTo71.yr;
                                        relativeTo72 = randomClawSkillBArea2.relativeTo;
                                        var1146 = var1160 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo73 = randomClawSkillBArea2.relativeTo;
                                        cy48 = relativeTo73.cy;
                                        cy49 = relativeTo73.cy;
                                        yr25 = relativeTo73.yr;
                                        var1174 = cy49 + relativeTo73.yr;
                                        hei13 = relativeTo73.hei;
                                        var1146 = var1174 * 24.0 - relativeTo73.hei * 0.5 + randomClawSkillBArea2.y;
                                    }
                                }
                                e1Cx23 = e1.cx;
                                e1Cx24 = e1.cx;
                                e1Xr12 = e1.xr;
                                var1188 = (e1Cx24 + e1.xr) * 24.0;
                                e1Cy23 = e1.cy;
                                e1Cy24 = e1.cy;
                                e1Yr12 = e1.yr;
                                var1194 = (e1Cy24 + e1.yr) * 24.0;
                                e1Hei20 = e1.hei;
                                var1198 = var1194 - e1.hei * 0.5;
                                widPx18 = randomClawSkillBArea2.widPx;
                                var1212 = randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius15 = e1.radius;
                                var1214 = var1212 + e1.radius;
                                widPx19 = randomClawSkillBArea2.widPx;
                                var1217 = randomClawSkillBArea2.widPx / 24.0;
                                e1Radius16 = e1.radius;
                                var773 = (var1130 - var1188) * (var1130 - var1188) + (var1146 - var1198) * (var1146 - var1198) <= var1214 * (var1217 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var1228 = randomClawSkillBArea2.x;
                                } else {
                                    relativeTo74 = randomClawSkillBArea2.relativeTo;
                                    cx26 = relativeTo74.cx;
                                    cx27 = relativeTo74.cx;
                                    xr14 = relativeTo74.xr;
                                    var1233 = cx27 + relativeTo74.xr;
                                    relativeTo75 = randomClawSkillBArea2.relativeTo;
                                    var1228 = var1233 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                e1Cx25 = e1.cx;
                                e1Cx26 = e1.cx;
                                e1Xr13 = e1.xr;
                                var1247 = (e1Cx26 + e1.xr) * 24.0;
                                widPx20 = randomClawSkillBArea2.widPx;
                                var1251 = var1228 - randomClawSkillBArea2.widPx * 0.5;
                                e1Radius17 = e1.radius;
                                if (var1247 >= var1251 - e1.radius * 0.75) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1258 = randomClawSkillBArea2.x;
                                    } else {
                                        relativeTo76 = randomClawSkillBArea2.relativeTo;
                                        cx28 = relativeTo76.cx;
                                        cx29 = relativeTo76.cx;
                                        xr15 = relativeTo76.xr;
                                        var1263 = cx29 + relativeTo76.xr;
                                        relativeTo77 = randomClawSkillBArea2.relativeTo;
                                        var1258 = var1263 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    e1Cx27 = e1.cx;
                                    e1Cx28 = e1.cx;
                                    e1Xr14 = e1.xr;
                                    var1275 = e1Cx28 + e1.xr;
                                    widPx21 = randomClawSkillBArea2.widPx;
                                    var1281 = var1258 + randomClawSkillBArea2.widPx * 0.5;
                                    e1Radius18 = e1.radius;
                                    var1286 = var1275 * 24.0 < var1281 + e1.radius * 0.75;
                                } else {
                                    var1286 = false;
                                }
                                if (var1286) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1289 = randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo78 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo79 = randomClawSkillBArea2.relativeTo;
                                            cy50 = relativeTo79.cy;
                                            cy51 = relativeTo79.cy;
                                            yr26 = relativeTo79.yr;
                                            var1303 = cy51 + relativeTo79.yr;
                                            relativeTo80 = randomClawSkillBArea2.relativeTo;
                                            var1289 = var1303 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            relativeTo81 = randomClawSkillBArea2.relativeTo;
                                            cy52 = relativeTo81.cy;
                                            cy53 = relativeTo81.cy;
                                            yr27 = relativeTo81.yr;
                                            var1317 = cy53 + relativeTo81.yr;
                                            hei14 = relativeTo81.hei;
                                            var1289 = var1317 * 24.0 - relativeTo81.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    e1Cy25 = e1.cy;
                                    e1Cy26 = e1.cy;
                                    e1Yr13 = e1.yr;
                                    var1331 = (e1Cy26 + e1.yr) * 24.0;
                                    e1Hei21 = e1.hei;
                                    var1335 = var1331 - e1.hei * 0.5;
                                    heiPx8 = randomClawSkillBArea2.heiPx;
                                    var1339 = var1289 - randomClawSkillBArea2.heiPx * 0.5;
                                    e1Radius19 = e1.radius;
                                    var1344 = var1335 >= var1339 - e1.radius * 0.75;
                                } else {
                                    var1344 = false;
                                }
                                if (var1344) {
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1347 = randomClawSkillBArea2.y;
                                    } else {
                                        relativeTo82 = randomClawSkillBArea2.relativeTo;
                                        if (randomClawSkillBArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo83 = randomClawSkillBArea2.relativeTo;
                                            cy54 = relativeTo83.cy;
                                            cy55 = relativeTo83.cy;
                                            yr28 = relativeTo83.yr;
                                            var1361 = cy55 + relativeTo83.yr;
                                            relativeTo84 = randomClawSkillBArea2.relativeTo;
                                            var1347 = var1361 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            relativeTo85 = randomClawSkillBArea2.relativeTo;
                                            cy56 = relativeTo85.cy;
                                            cy57 = relativeTo85.cy;
                                            yr29 = relativeTo85.yr;
                                            var1375 = cy57 + relativeTo85.yr;
                                            hei15 = relativeTo85.hei;
                                            var1347 = var1375 * 24.0 - relativeTo85.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    e1Cy27 = e1.cy;
                                    e1Cy28 = e1.cy;
                                    e1Yr14 = e1.yr;
                                    var1389 = (e1Cy28 + e1.yr) * 24.0;
                                    e1Hei22 = e1.hei;
                                    var1393 = var1389 - e1.hei * 0.5;
                                    heiPx9 = randomClawSkillBArea2.heiPx;
                                    var1397 = var1347 + randomClawSkillBArea2.heiPx * 0.5;
                                    e1Radius20 = e1.radius;
                                    var773 = var1393 < var1397 + e1.radius * 0.75;
                                } else {
                                    var773 = false;
                                }
                            }
                        }
                    } else {
                        var773 = false;
                    }
                } else {
                    var773 = false;
                }
                if (var773 && this.cd.fastCheck.exists(1207959552)) {
                    is3 = Std.is(e1, en.Mob);
                    if (is3) {
                        this.aTarget = e1;
                    }
                    randomClawSkillBArea3 = this.randomClawSkillBArea;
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
        var dirToParent: Int;
        var var17: LevelMap;
        var var58: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var18: Bool;
        var var76: LevelMap;
        var var80: Int;
        var cy3: Int;
        var var24: Bool;
        var var154: Bool;
        var var159: LevelMap;
        var var163: Int;
        var cy4: Int;
        var var181: Bool;
        var var183: LevelMap;
        var var201: Bool;
        var var215: Bool;
        var cx3: Int;
        var left2: Int;
        var var229: Int;
        var cx4: Int;
        var pf: Platform;
        var var245: Bool;
        var var249: Int;
        var var259: Int;
        if (super.get_pf() == null || this.attached) {
            return;
        }
        var parent2: Entity = this.parent;
        if (parent2 == null) {
            dirToParent = this.dir;
        } else {
            dirToParent = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var parent3: Entity = this.parent;
        var var46: Float = parent3.cx + parent3.xr - (this.cx + this.xr);
        if (this.maxDistFromParent < (var46 < 0.0 ? -var46 : var46) && this.dir != dirToParent) {
            var var51: Int = (dirToParent >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var51) {
                this.onDirChange(var51);
            }
            this.dir = var51;
        }
        var parent4: Entity = this.parent;
        if (parent4._level != null) {
            if (parent4._level == null) {
                var17 = null;
            } else {
                var17 = parent4._level.map;
            }
            if (var17 != null && !parent4.ignoreSlopes) {
                if (parent4._level == null) {
                    var58 = null;
                } else {
                    var58 = parent4._level.map;
                }
                cx2 = parent4.cx;
                cy2 = parent4.cy;
                var18 = cx2 >= 0 && cx2 < var58.wid && cy2 >= 0 && cy2 < var58.hei && var58.collisions[cx2 + cy2 * var58.wid] & 512 != 0;
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            if (parent4.yr == 1.0) {
                if (parent4._level == null) {
                    var76 = null;
                } else {
                    var76 = parent4._level.map;
                }
                var80 = parent4.cx + parent4.dir;
                cy3 = parent4.cy;
                if (var80 >= 0 && var80 < var76.wid && cy3 >= 0 && cy3 < var76.hei) {
                    if (var80 < 0 || var80 >= var76.wid || cy3 < 0 || cy3 >= var76.hei || var76.collisions[var80 + cy3 * var76.wid] & 225 == 1) {
                        if (var80 >= 0 && var80 < var76.wid && cy3 >= 0 && cy3 < var76.hei) {
                            if (var76.collisions[var80 + cy3 * var76.wid] & 8 != 0) {
                                if (var80 < 0 || var80 >= var76.wid || cy3 + 1 < 0 || cy3 + 1 >= var76.hei || var76.collisions[var80 + (cy3 + 1) * var76.wid] & 1 != 0) {
                                    var24 = var80 >= 0 && var80 < var76.wid && cy3 - 1 >= 0 && cy3 - 1 < var76.hei && var76.collisions[var80 + (cy3 - 1) * var76.wid] & 512 != 0;
                                } else {
                                    var24 = true;
                                }
                            } else {
                                var24 = false;
                            }
                        } else {
                            var24 = false;
                        }
                        var154 = !var24;
                    } else {
                        var154 = false;
                    }
                } else {
                    var154 = false;
                }
            } else {
                var154 = true;
            }
            if (!var154) {
                if (parent4._level == null) {
                    var159 = null;
                } else {
                    var159 = parent4._level.map;
                }
                var163 = parent4.cx + parent4.dir;
                cy4 = parent4.cy;
                var181 = var163 >= 0 && var163 < var159.wid && cy4 >= 0 && cy4 < var159.hei && var159.collisions[var163 + cy4 * var159.wid] & 32 != 0;
            } else {
                var181 = true;
            }
            if (!var181) {
                if (parent4._level == null) {
                    var183 = null;
                } else {
                    var183 = parent4._level.map;
                }
                var201 = var183.collisions[parent4.cx + (parent4.cy + 1) * var183.wid] & 128 != 0;
            } else {
                var201 = true;
            }
        } else {
            var201 = false;
        }
        if (var201) {
            var parent5: Entity = this.parent;
            var var211: Float = parent5.cx + parent5.xr - (this.cx + this.xr);
            var215 = (var211 < 0.0 ? -var211 : var211) > this.maxDistFromParent;
        } else {
            var215 = false;
        }
        if (var215) {
            this.move.stop();
            return;
        }
        if (!this.move.hasTarget()) {
            if (this.dir == -1) {
                cx3 = this.cx;
                left2 = super.get_pf().left;
                if (left2 + this.pfEndMinDist >= cx3 || super.isNearSpikes()) {
                    var229 = (-this.dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var229) {
                        this.onDirChange(var229);
                    }
                    this.dir = var229;
                }
            }
            if (this.dir == 1) {
                cx4 = this.cx;
                pf = super.get_pf();
                var245 = cx4 >= pf.left + pf.wid - 1 - this.pfEndMinDist || super.isNearSpikes();
            } else {
                var245 = false;
            }
            if (var245) {
                var249 = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var249) {
                    this.onDirChange(var249);
                }
                this.dir = var249;
            }
        }
        var move2: tool.AutoMove = this.move;
        if (this.dir == -1) {
            var259 = super.get_pf().left + this.pfEndMinDist;
        } else {
            var pf2: Platform = super.get_pf();
            var259 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
        }
        move2.goto(var259, super.get_pf().walkY);
        var wid2: Int = super.get_pf().wid;
        if (wid2 <= 3) {
            this.move.stop();
        }
        if (super.isNearSpikes()) {
            this.move.stop();
        }
    }

    public override function getMoveSpeedMul(): Float {
        var parent3: Entity;
        var dir2: Int;
        var var11: Int;
        var var10: Bool;
        var moveSpeedMul: Float = this.baseMoveSpeedMul;
        var parent2: Entity = this.parent;
        var var16: Float = parent2.cx + parent2.xr - (this.cx + this.xr);
        var distToParent: Float = (var16 < 0.0 ? -var16 : var16);
        if (this.aTarget != null) {
            moveSpeedMul *= 3.0;
        } else {
            if (this.maxDistFromParent + 0.5 < distToParent) {
                parent3 = this.parent;
                dir2 = this.dir;
                if (parent3 == null) {
                    var11 = this.dir;
                } else {
                    var11 = ((parent3.cx + parent3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var10 = dir2 == var11;
            } else {
                var10 = false;
            }
            if (var10) {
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
        var var8: Float;
        var var170: String;
        var var30: String = "";
        var var18: Array<Float>;
        var var75: Float;
        var var22: Float;
        var var85: Float;
        var var97: Float;
        var var110: Float;
        var var128: Float;
        var var144: Float;
        var var152: Float;
        var target: tool.Team.TeamIterator;
        var target1: Entity;
        var var192: Float;
        var relativeTo2: Entity;
        var var223: Float;
        var relativeTo3: Entity;
        var var41: Bool;
        var var255: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var44: Bool;
        var var313: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var189: Bool;
        var var375: Float;
        var relativeTo8: Entity;
        var var401: Float;
        var relativeTo9: Entity;
        var var426: Bool;
        var var428: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var481: Bool;
        var var483: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var541: Float;
        var relativeTo14: Entity;
        var var557: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var599: Float;
        var var609: Float;
        var var637: Float;
        var relativeTo17: Entity;
        var var667: Float;
        var relativeTo18: Entity;
        var var695: Bool;
        var var698: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var753: Bool;
        var var756: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var814: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var869: Int;
        var item2: tool.InventItem = this.item;
        var furySkillInfPower: Dynamic = this.furySkillInf.power;
        if (furySkillInfPower == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(furySkillInfPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(furySkillInfPower, Float);
                case TBool:
                    var8 = (cast(furySkillInfPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (furySkillInfPower == null) {
                                var170 = null;
                            } else {
                                var170 = Std.string(furySkillInfPower);
                            }
                            var30 = var170.substr(1, 999);
                            var8 = cast(Std.parseInt("0x" + var30), Int);
                        }
                    } else {
                        var18 = furySkillInfPower;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var75 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var85 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var85;
                                    var22 = 0.9 + ((Std.int(var85) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var97 = var75 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var110 = Std.int((var97 > 0.0 ? var97 + 0.5 : (var97 < 0.0 ? var97 - 0.5 : 0.0)));
                                } else {
                                    var110 = var97;
                                }
                                var8 = var110;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var128 = var18[0];
                                    var8 = var128 + Math.random() * (var18[1] - var128);
                                } else {
                                    var144 = var18[0];
                                    var152 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var152;
                                    var8 = var144 + ((Std.int(var152) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var144);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, var8 * this.statusMultiplier);
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            target = null;
        } else {
            var var180: tool.Team = parent2._team;
            target = var180.opponentsIterator.reset(var180);
        }
        while (target.hasNext()) {
            target1 = target.next();
            if (target1._targetable) {
                var furySkillArea2: tool.Area = this.furySkillArea;
                if (target1.life > 0 && !target1.destroyed) {
                    if (target1.useRectHitbox) {
                        if (furySkillArea2.isCircle) {
                            if (furySkillArea2.relativeTo == null) {
                                var192 = furySkillArea2.x;
                            } else {
                                relativeTo2 = furySkillArea2.relativeTo;
                                var192 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                            }
                            if (var192 >= (target1.cx + target1.xr) * 24.0 - target1.radius - furySkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (furySkillArea2.relativeTo == null) {
                                    var223 = furySkillArea2.x;
                                } else {
                                    relativeTo3 = furySkillArea2.relativeTo;
                                    var223 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                                }
                                var41 = var223 < (target1.cx + target1.xr) * 24.0 + target1.radius + furySkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var41 = false;
                            }
                            if (var41) {
                                if (furySkillArea2.relativeTo == null) {
                                    var255 = furySkillArea2.y;
                                } else {
                                    if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = furySkillArea2.relativeTo;
                                        var255 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                    } else {
                                        relativeTo5 = furySkillArea2.relativeTo;
                                        var255 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + furySkillArea2.y;
                                    }
                                }
                                var44 = var255 >= (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5 - target1.hei * 0.5 - furySkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var44 = false;
                            }
                            if (var44) {
                                if (furySkillArea2.relativeTo == null) {
                                    var313 = furySkillArea2.y;
                                } else {
                                    if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = furySkillArea2.relativeTo;
                                        var313 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                    } else {
                                        relativeTo7 = furySkillArea2.relativeTo;
                                        var313 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + furySkillArea2.y;
                                    }
                                }
                                var189 = var313 < (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5 + target1.hei * 0.5 + furySkillArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var189 = false;
                            }
                        } else {
                            if (furySkillArea2.relativeTo == null) {
                                var375 = furySkillArea2.x;
                            } else {
                                relativeTo8 = furySkillArea2.relativeTo;
                                var375 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                            }
                            if (var375 >= (target1.cx + target1.xr) * 24.0 - target1.radius - furySkillArea2.widPx * 0.5) {
                                if (furySkillArea2.relativeTo == null) {
                                    var401 = furySkillArea2.x;
                                } else {
                                    relativeTo9 = furySkillArea2.relativeTo;
                                    var401 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                                }
                                var426 = var401 < (target1.cx + target1.xr) * 24.0 + target1.radius + furySkillArea2.widPx * 0.5;
                            } else {
                                var426 = false;
                            }
                            if (var426) {
                                if (furySkillArea2.relativeTo == null) {
                                    var428 = furySkillArea2.y;
                                } else {
                                    if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = furySkillArea2.relativeTo;
                                        var428 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                    } else {
                                        relativeTo11 = furySkillArea2.relativeTo;
                                        var428 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + furySkillArea2.y;
                                    }
                                }
                                var481 = var428 >= (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5 - target1.hei * 0.5 - furySkillArea2.heiPx * 0.5;
                            } else {
                                var481 = false;
                            }
                            if (var481) {
                                if (furySkillArea2.relativeTo == null) {
                                    var483 = furySkillArea2.y;
                                } else {
                                    if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = furySkillArea2.relativeTo;
                                        var483 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                    } else {
                                        relativeTo13 = furySkillArea2.relativeTo;
                                        var483 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + furySkillArea2.y;
                                    }
                                }
                                var189 = var483 < (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5 + target1.hei * 0.5 + furySkillArea2.heiPx * 0.5;
                            } else {
                                var189 = false;
                            }
                        }
                    } else {
                        if (furySkillArea2.isCircle) {
                            if (furySkillArea2.relativeTo == null) {
                                var541 = furySkillArea2.x;
                            } else {
                                relativeTo14 = furySkillArea2.relativeTo;
                                var541 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                            }
                            if (furySkillArea2.relativeTo == null) {
                                var557 = furySkillArea2.y;
                            } else {
                                if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = furySkillArea2.relativeTo;
                                    var557 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                } else {
                                    relativeTo16 = furySkillArea2.relativeTo;
                                    var557 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + furySkillArea2.y;
                                }
                            }
                            var599 = (target1.cx + target1.xr) * 24.0;
                            var609 = (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5;
                            var189 = (var541 - var599) * (var541 - var599) + (var557 - var609) * (var557 - var609) <= (furySkillArea2.widPx / 24.0 * 24.0 * 0.5 + target1.radius) * (furySkillArea2.widPx / 24.0 * 24.0 * 0.5 + target1.radius);
                        } else {
                            if (furySkillArea2.relativeTo == null) {
                                var637 = furySkillArea2.x;
                            } else {
                                relativeTo17 = furySkillArea2.relativeTo;
                                var637 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                            }
                            if ((target1.cx + target1.xr) * 24.0 >= var637 - furySkillArea2.widPx * 0.5 - target1.radius * 0.75) {
                                if (furySkillArea2.relativeTo == null) {
                                    var667 = furySkillArea2.x;
                                } else {
                                    relativeTo18 = furySkillArea2.relativeTo;
                                    var667 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + furySkillArea2.x * furySkillArea2.relativeTo.dir;
                                }
                                var695 = (target1.cx + target1.xr) * 24.0 < var667 + furySkillArea2.widPx * 0.5 + target1.radius * 0.75;
                            } else {
                                var695 = false;
                            }
                            if (var695) {
                                if (furySkillArea2.relativeTo == null) {
                                    var698 = furySkillArea2.y;
                                } else {
                                    if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = furySkillArea2.relativeTo;
                                        var698 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                    } else {
                                        relativeTo20 = furySkillArea2.relativeTo;
                                        var698 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + furySkillArea2.y;
                                    }
                                }
                                var753 = (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5 >= var698 - furySkillArea2.heiPx * 0.5 - target1.radius * 0.75;
                            } else {
                                var753 = false;
                            }
                            if (var753) {
                                if (furySkillArea2.relativeTo == null) {
                                    var756 = furySkillArea2.y;
                                } else {
                                    if (furySkillArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = furySkillArea2.relativeTo;
                                        var756 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - furySkillArea2.relativeTo.hei * 0.5 + furySkillArea2.y;
                                    } else {
                                        relativeTo22 = furySkillArea2.relativeTo;
                                        var756 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + furySkillArea2.y;
                                    }
                                }
                                var189 = (target1.cy + target1.yr) * 24.0 - target1.hei * 0.5 < var756 + furySkillArea2.heiPx * 0.5 + target1.radius * 0.75;
                            } else {
                                var189 = false;
                            }
                        }
                    }
                } else {
                    var189 = false;
                }
                var814 = !var189;
            } else {
                var814 = true;
            }
            if (!var814 && !target1.cd.fastCheck.exists(1214251008)) {
                var target1Cd: tool.Cooldown = target1.cd;
                var var827: Float = Math.ffloor(cast(this.furySkillInf.props.tick, Float) * target1.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = target1Cd.fastCheck.get(1214251008);
                if (get2 == null || !(var827 < get2.frames) || !false) {
                    if (var827 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            target1Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            target1Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var827;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1214251008, var827);
                            target1Cd.fastCheck.set(1214251008, cdInst);
                            target1Cd.cdList.push(cdInst);
                        }
                    }
                }
                attackData.setTag(2, Std.is(target1, en.Mob));
                var attackDataCritMul: Float = attackData.critMul;
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam890):
                            var30 = enumParam890;
                        case Active(enumParam891):
                            var30 = enumParam891;
                        case Talisman(enumParam892):
                            var30 = enumParam892;
                        case BagItem(enumParam893):
                            var30 = enumParam893;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam894):
                            var30 = enumParam894;
                        case PreciousLoot(enumParam895):
                            var30 = enumParam895;
                        case Meta(enumParam896):
                            var30 = enumParam896;
                        case Perk(enumParam897):
                            var30 = enumParam897;
                        case Skin(enumParam898):
                            var30 = enumParam898;
                        case Head(enumParam899):
                            var30 = enumParam899;
                        case Aspect(enumParam900):
                            var30 = enumParam900;
                        case BossRushStatueUnlock(enumParam901):
                            var30 = enumParam901;
                    }
                    item3._itemData = dataItem.byId.get(var30);
                }
                attackData.critMul = attackDataCritMul * cast(item3._itemData.props.limit, Float);
                tool.atk.AttackUtils.hit(attackData, target1);
                if (attackData.isSuccess()) {
                    if (target1 == null) {
                        var869 = this.dir;
                    } else {
                        var869 = ((target1.cx + target1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    target1.bump(var869 * cast(this.furySkillInf.props.bump, Float), -0.1, null);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var27: Float;
        var spr2: HSprite;
        var prevX: Float = (this.cx + this.xr) * 24.0;
        var prevY: Float = (this.cy + this.yr) * 24.0;
        super.postUpdate();
        if ((cast this.parent : en.Hero) != null && (cast this.parent : en.Hero).spr != null) {
            if (this.cd.fastCheck.exists(1203765248)) {
                var27 = 0.0;
            } else {
                var27 = (cast this.parent : en.Hero).spr.alpha;
            }
            super.set_sprAlpha(var27);
        }
        if (this.cd.fastCheck.exists(73400320)) {
            var diffY: Float = (this.cy + this.yr) * 24.0 - prevY;
            var diffX: Float = (this.cx + this.xr) * 24.0 - prevX;
            var angle: Float = Math.atan2(diffY, diffX);
            var catAnimAngle: Float = (this.dir == 1 ? -0.9 : -2.3);
            if (Math.abs(angle + 1.57) > 0.1) {
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.rotation = angle - catAnimAngle;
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
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var39: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var var27: String = GetText.inlineL113(Lang.t, "DLCP_CAT_NOPET", null);
        if (parent2.life > 0 && !parent2.destroyed) {
            parent2.say(var27, null, null, null);
            if (parent2.lastSay != null) {
                cd2 = parent2.cd;
                cd3 = parent2.cd;
                get2 = parent2.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                var39 = Math.ffloor(var20 / parent2.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var39 < get3.frames) || !false) {
                    if (var39 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var39);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                parent2.lastSay.hideBg();
                parent2.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var21: Float;
        var var52: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this.spr.get_anim().play("Petting", null, null);
        var var39: String = GetText.inlineL113(Lang.t, "DLCP_CAT_PET", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var39, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var21 = 0.0;
                } else {
                    var21 = get2.frames;
                }
                var52 = Math.ffloor(var21 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var52 < get3.frames) || !false) {
                    if (var52 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var52;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var52);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var audioTmp4 = this._level.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/weapon/purpleDLC_cat_pet.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getCLID(): Int {
        return en.mob.S_Cat.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.attached ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var maxDistFromParent2: Float = this.maxDistFromParent;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), maxDistFromParent2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, maxDistFromParent2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("attached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("maxDistFromParent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.S_Cat.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.statusMultiplier = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.attached = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxDistFromParent = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_Cat.__eclids;
    }

    public static function __anon_28489(arg0: __ClosureCtx_13756, randomClawSkillInf: Float): Void {
        var var10: Float;
        var var32: String;
        var var20: Array<Float>;
        var var62: Float;
        var var24: Float;
        var var72: Float;
        var var84: Float;
        var var97: Float;
        var var115: Float;
        var var131: Float;
        var var139: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var cdInst: tool.Cooldown.CdInst;
        var item2: tool.InventItem = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).item;
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_13756.Ctx(_, __param): __param; }).power;
        if (power2 == null) {
            var10 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var10 = cast(power2, Float);
                case TBool:
                    var10 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var17):
                    if (var17 != hl.types.ArrayBase) {
                        if (var17 != String) {
                            var10 = 0.0;
                        } else {
                            if (power2 == null) {
                                var32 = null;
                            } else {
                                var32 = Std.string(power2);
                            }
                            var10 = cast(Std.parseInt("0x" + var32.substr(1, 999)), Int);
                        }
                    } else {
                        var20 = power2;
                        if (var20.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var62 = var20[0];
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var72 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var72;
                                    var24 = 0.9 + ((Std.int(var72) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var84 = var62 * var24;
                                if (Type.typeof(var20[0]) == Type.ValueType.TInt) {
                                    var97 = Std.int((var84 > 0.0 ? var84 + 0.5 : (var84 < 0.0 ? var84 - 0.5 : 0.0)));
                                } else {
                                    var97 = var84;
                                }
                                var10 = var97;
                            } else {
                                var10 = var20[0];
                            }
                        } else {
                            if (false) {
                                var10 = (var20[0] + var20[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var115 = var20[0];
                                    var10 = var115 + Math.random() * (var20[1] - var115);
                                } else {
                                    var131 = var20[0];
                                    var139 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var139;
                                    var10 = var131 + ((Std.int(var139) & 1073741823) : Int) % 10007 / 10007.0 * (var20[1] - var131);
                                }
                            }
                        }
                    }
                default:
                    var10 = 0.0;
            }
        }
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }), item2, var10 * (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).statusMultiplier);
        var parent2: Entity = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var169: tool.Team = parent2._team;
            e = var169.opponentsIterator.reset(var169);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).canHit(e1, (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillArea)) {
                tool.atk.AttackUtils.hit(attackData, e1);
            }
        }
        (cast ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).parent) : en.Hero).onInvisibilityBreakingAction();
        (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillFollowUp.prepare(null);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).cd;
        var var190: Float = Math.ffloor(0.5 * (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1207959552);
        if (get2 == null || !(var190 < get2.frames) || !false) {
            if (var190 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var190;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1207959552, var190);
                    cd2.fastCheck.set(1207959552, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static function __anon_28491(arg0: __ClosureCtx_13756, randomClawSkillFollowUpInf: Float): Void {
        var var10: Float;
        var var32: String;
        var var20: Array<Float>;
        var var54: Float;
        var var24: Float;
        var var64: Float;
        var var76: Float;
        var var89: Float;
        var var107: Float;
        var var123: Float;
        var var131: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var item2: tool.InventItem = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).item;
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_13756.Ctx(_, __param): __param; }).power;
        if (power2 == null) {
            var10 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var10 = cast(power2, Float);
                case TBool:
                    var10 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var17):
                    if (var17 != hl.types.ArrayBase) {
                        if (var17 != String) {
                            var10 = 0.0;
                        } else {
                            if (power2 == null) {
                                var32 = null;
                            } else {
                                var32 = Std.string(power2);
                            }
                            var10 = cast(Std.parseInt("0x" + var32.substr(1, 999)), Int);
                        }
                    } else {
                        var20 = power2;
                        if (var20.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var54 = var20[0];
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var64 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var64;
                                    var24 = 0.9 + ((Std.int(var64) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var76 = var54 * var24;
                                if (Type.typeof(var20[0]) == Type.ValueType.TInt) {
                                    var89 = Std.int((var76 > 0.0 ? var76 + 0.5 : (var76 < 0.0 ? var76 - 0.5 : 0.0)));
                                } else {
                                    var89 = var76;
                                }
                                var10 = var89;
                            } else {
                                var10 = var20[0];
                            }
                        } else {
                            if (false) {
                                var10 = (var20[0] + var20[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var107 = var20[0];
                                    var10 = var107 + Math.random() * (var20[1] - var107);
                                } else {
                                    var123 = var20[0];
                                    var131 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var131;
                                    var10 = var123 + ((Std.int(var131) & 1073741823) : Int) % 10007 / 10007.0 * (var20[1] - var123);
                                }
                            }
                        }
                    }
                default:
                    var10 = 0.0;
            }
        }
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }), item2, var10 * (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).statusMultiplier);
        var parent2: Entity = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var161: tool.Team = parent2._team;
            e = var161.opponentsIterator.reset(var161);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).canHit(e1, (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillArea)) {
                tool.atk.AttackUtils.hit(attackData, e1);
            }
        }
    }

    public static function __anon_28494(arg0: __ClosureCtx_13756, randomClawSkillBInf: Float): Void {
        var var10: Float;
        var var159: String;
        var var32: String = "";
        var var20: Array<Float>;
        var var64: Float;
        var var24: Float;
        var var74: Float;
        var var86: Float;
        var var99: Float;
        var var117: Float;
        var var133: Float;
        var var141: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var item2: tool.InventItem = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).item;
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_13756.Ctx(_, __param): __param; }).power;
        if (power2 == null) {
            var10 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var10 = cast(power2, Float);
                case TBool:
                    var10 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var17):
                    if (var17 != hl.types.ArrayBase) {
                        if (var17 != String) {
                            var10 = 0.0;
                        } else {
                            if (power2 == null) {
                                var159 = null;
                            } else {
                                var159 = Std.string(power2);
                            }
                            var32 = var159.substr(1, 999);
                            var10 = cast(Std.parseInt("0x" + var32), Int);
                        }
                    } else {
                        var20 = power2;
                        if (var20.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var64 = var20[0];
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var74 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var74;
                                    var24 = 0.9 + ((Std.int(var74) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var86 = var64 * var24;
                                if (Type.typeof(var20[0]) == Type.ValueType.TInt) {
                                    var99 = Std.int((var86 > 0.0 ? var86 + 0.5 : (var86 < 0.0 ? var86 - 0.5 : 0.0)));
                                } else {
                                    var99 = var86;
                                }
                                var10 = var99;
                            } else {
                                var10 = var20[0];
                            }
                        } else {
                            if (false) {
                                var10 = (var20[0] + var20[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var117 = var20[0];
                                    var10 = var117 + Math.random() * (var20[1] - var117);
                                } else {
                                    var133 = var20[0];
                                    var141 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var141;
                                    var10 = var133 + ((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0 * (var20[1] - var133);
                                }
                            }
                        }
                    }
                default:
                    var10 = 0.0;
            }
        }
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }), item2, var10 * (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).statusMultiplier);
        var parent2: Entity = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var171: tool.Team = parent2._team;
            e = var171.opponentsIterator.reset(var171);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).canHit(e1, (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillBArea)) {
                attackData.setTag(2, Std.is(e1, en.Mob));
                var attackDataCritMul: Float = attackData.critMul;
                var item3: tool.InventItem = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam204):
                            var32 = enumParam204;
                        case Active(enumParam205):
                            var32 = enumParam205;
                        case Talisman(enumParam206):
                            var32 = enumParam206;
                        case BagItem(enumParam207):
                            var32 = enumParam207;
                        case __D_Passive:
                            var32 = null;
                        case Consumable(enumParam208):
                            var32 = enumParam208;
                        case PreciousLoot(enumParam209):
                            var32 = enumParam209;
                        case Meta(enumParam210):
                            var32 = enumParam210;
                        case Perk(enumParam211):
                            var32 = enumParam211;
                        case Skin(enumParam212):
                            var32 = enumParam212;
                        case Head(enumParam213):
                            var32 = enumParam213;
                        case Aspect(enumParam214):
                            var32 = enumParam214;
                        case BossRushStatueUnlock(enumParam215):
                            var32 = enumParam215;
                    }
                    item3._itemData = dataItem.byId.get(var32);
                }
                attackData.critMul = attackDataCritMul * cast(item3._itemData.props.limit, Float);
                tool.atk.AttackUtils.hit(attackData, e1);
            }
        }
        (cast ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).parent) : en.Hero).onInvisibilityBreakingAction();
    }

    public static function __anon_28497(arg0: __ClosureCtx_13761, catInitPosX: Float): Void {
        var posX: Float = (switch (arg0) { case __ClosureCtx_13761.Ctx(_, __param, _, _, _, _): __param; })[0] + ((switch (arg0) { case __ClosureCtx_13761.Ctx(_, _, _, __param, _, _): __param; })[0] - (switch (arg0) { case __ClosureCtx_13761.Ctx(_, __param, _, _, _, _): __param; })[0]) * catInitPosX;
        var posY: Float = (switch (arg0) { case __ClosureCtx_13761.Ctx(_, _, __param, _, _, _): __param; })[0] + ((switch (arg0) { case __ClosureCtx_13761.Ctx(_, _, _, _, __param, _): __param; })[0] - (switch (arg0) { case __ClosureCtx_13761.Ctx(_, _, __param, _, _, _): __param; })[0]) * catInitPosX - (switch (arg0) { case __ClosureCtx_13761.Ctx(_, _, _, _, _, __param): __param; })(catInitPosX) * 24.0;
        (switch (arg0) { case __ClosureCtx_13761.Ctx(__param, _, _, _, _, _): __param; }).setPosPixel(posX, posY);
    }

    public static function __anon_28499(arg0: __ClosureCtx_13763, catTargetPosX: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).setPosPixel((switch (arg0) { case __ClosureCtx_13763.Ctx(_, __param, _): __param; })[0], (switch (arg0) { case __ClosureCtx_13763.Ctx(_, _, __param): __param; })[0]);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).cd;
        var var39: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).furySkillInf.props.duration, Float) * (switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1203765248);
        if (get2 == null || !(var39 < get2.frames) || !false) {
            if (var39 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var39;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1203765248, var39);
                    cd2.fastCheck.set(1203765248, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }
}
