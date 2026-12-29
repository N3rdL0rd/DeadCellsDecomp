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
        var var19: String;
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
            this.statusMultiplier = cast((cast Data.affix.byId.get("MaineCoon") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.multiplier, Float);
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
            if (this.cd.fastCheck.exists(73400320)) {
                var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
                return (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps >= 0.1;
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("AtkSpecialLoop", 5, 1.5, () -> this.cd.fastCheck.exists(1203765248));
        this.spr.get_anim().registerStateAnim("FallLocked", 3, 1.5, function(): Bool {
            var var4: LevelMap;
            var var26: LevelMap;
            var yr2: Float;
            var var9: LevelMap;
            var groundYr: Float;
            var var19: Bool;
            var var52: LevelMap;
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
                        if (var26.hasColl(arg0Parent.cx, arg0Parent.cy + 1)) {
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
                                    var19 = arg0Parent.cx >= 0 && arg0Parent.cx < var52.wid && arg0Parent.cy >= 0 && arg0Parent.cy < var52.hei && var52.collisions[arg0Parent.cx + arg0Parent.cy * var52.wid] & 512 != 0;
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
                                var19 = arg0Parent.cx >= 0 && arg0Parent.cx < var52.wid && arg0Parent.cy >= 0 && arg0Parent.cy < var52.hei && var52.collisions[arg0Parent.cx + arg0Parent.cy * var52.wid] & 512 != 0;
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
        super.setPosCase(this.parent.cx + this.parent.dir * 2, this.parent.cy, null, null);
        this.spr.get_anim().play("Petting", null, null);
        var var46: String = GetText.inlineL113(Lang.t, "DLCP_CAT_PET", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var46, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var25: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var25 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/weapon/purpleDLC_cat_pet.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
        var var36: Bool;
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
                            var var17: Float;
                            if (area.relativeTo == null) {
                                var17 = area.x;
                            } else {
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                var17 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var var21: Bool;
                            if (var17 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var77: Float;
                                if (area.relativeTo == null) {
                                    var77 = area.x;
                                } else {
                                    var areaRelativeTo2: Entity;
                                    areaRelativeTo2 = area.relativeTo;
                                    var77 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var21 = var77 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            var var23: Bool;
                            if (var21) {
                                var var108: Float;
                                if (area.relativeTo == null) {
                                    var108 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo3: Entity;
                                        areaRelativeTo3 = area.relativeTo;
                                        var108 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo4: Entity;
                                        areaRelativeTo4 = area.relativeTo;
                                        var108 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                    }
                                }
                                var23 = var108 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            var var168: Float;
                            if (var23) {
                                if (area.relativeTo == null) {
                                    var168 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo5: Entity;
                                        areaRelativeTo5 = area.relativeTo;
                                        var168 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo6: Entity;
                                        areaRelativeTo6 = area.relativeTo;
                                        var168 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                    }
                                }
                            } else {
                                return false;
                            }
                            return var168 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        }
                        var var230: Float;
                        if (area.relativeTo == null) {
                            var230 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            var230 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var281: Bool;
                        if (var230 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var var256: Float;
                            if (area.relativeTo == null) {
                                var256 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                var256 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var281 = var256 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            var281 = false;
                        }
                        var var336: Bool;
                        if (var281) {
                            var var283: Float;
                            if (area.relativeTo == null) {
                                var283 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    var283 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    var283 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            var336 = var283 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            var336 = false;
                        }
                        var var338: Float;
                        if (var336) {
                            if (area.relativeTo == null) {
                                var338 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    var338 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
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
                        var var16: Float;
                        if (area.relativeTo == null) {
                            var16 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            var16 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var411: Float;
                        if (area.relativeTo == null) {
                            var411 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                var411 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                var411 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var var453: Float;
                        var453 = (e.cx + e.xr) * 24.0;
                        var var463: Float;
                        var463 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        return (var16 - var453) * (var16 - var453) + (var411 - var463) * (var411 - var463) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    }
                    var var491: Float;
                    if (area.relativeTo == null) {
                        var491 = area.x;
                    } else {
                        var areaRelativeTo16: Entity;
                        areaRelativeTo16 = area.relativeTo;
                        var491 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var549: Bool;
                    if ((e.cx + e.xr) * 24.0 >= var491 - area.widPx * 0.5 - e.radius * 0.75) {
                        var var521: Float;
                        if (area.relativeTo == null) {
                            var521 = area.x;
                        } else {
                            var areaRelativeTo17: Entity;
                            areaRelativeTo17 = area.relativeTo;
                            var521 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var549 = (e.cx + e.xr) * 24.0 < var521 + area.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var549 = false;
                    }
                    var var607: Bool;
                    if (var549) {
                        var var552: Float;
                        if (area.relativeTo == null) {
                            var552 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo18: Entity;
                                areaRelativeTo18 = area.relativeTo;
                                var552 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo19: Entity;
                                areaRelativeTo19 = area.relativeTo;
                                var552 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        var607 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var552 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var607 = false;
                    }
                    var var610: Float;
                    if (var607) {
                        if (area.relativeTo == null) {
                            var610 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo20: Entity;
                                areaRelativeTo20 = area.relativeTo;
                                var610 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo21: Entity;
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
        this.randomClawSkill.playChargeSfx(null, null);
        this.lockAiS(randomClawSkillInf.charge);
        return;
    };
        this.randomClawSkill.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(randomClawSkillInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(randomClawSkillInf.execAnimSpd, Float);
        }
        this._level.fx.playWeaponFx(this, randomClawSkillInf.fxId, 1.0, null, null, null);
        this.randomClawSkill.playReleaseSfx(null, null);
        return;
    };
        this.randomClawSkill.dynOnExecute = function(__lam0: Float): Void {
            var item2: tool.InventItem = this.item;
            var power2: Dynamic = randomClawSkillInf.power;
            var var10: Float;
            if (power2 == null) {
                var10 = 0.0;
            } else {
                switch (Type.typeof(power2)) {
                    case TInt, TFloat:
                        var10 = cast(power2, Float);
                    case TBool:
                        var10 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var arr: Array<Float> = power2;
                        var rng: libs.Rand = null;
                        var det: Bool = false;
                        if (arr.length == 1) {
                            if (det || Cdb.NO_RANDOM) {
                                var10 = arr[0];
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
                                var10 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                            }
                        } else if (det) {
                            var10 = (arr[0] + arr[1]) * 0.5;
                        } else if (rng == null) {
                            var low: Float = arr[0];
                            var high: Float = arr[1];
                            var10 = low + Math.random() * (high - low);
                        } else {
                            var base: Float = arr[0];
                            var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = rolledSeed;
                            var10 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                        }
                    case TClass(String):
                        var10 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                    default:
                        var10 = 0.0;
                }
            }
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, var10 * this.statusMultiplier);
            var parent2: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent2._team == null) {
                e = null;
            } else {
                var var169: tool.Team = parent2._team;
                e = var169.opponentsIterator.reset(var169);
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
        this.randomClawSkillFollowUp.dynOnExecute = function(__lam0: Float): Void {
            var item2: tool.InventItem = this.item;
            var power2: Dynamic = randomClawSkillFollowUpInf.power;
            var var10: Float;
            if (power2 == null) {
                var10 = 0.0;
            } else {
                switch (Type.typeof(power2)) {
                    case TInt, TFloat:
                        var10 = cast(power2, Float);
                    case TBool:
                        var10 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var arr: Array<Float> = power2;
                        var rng: libs.Rand = null;
                        var det: Bool = false;
                        if (arr.length == 1) {
                            if (det || Cdb.NO_RANDOM) {
                                var10 = arr[0];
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
                                var10 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                            }
                        } else if (det) {
                            var10 = (arr[0] + arr[1]) * 0.5;
                        } else if (rng == null) {
                            var low: Float = arr[0];
                            var high: Float = arr[1];
                            var10 = low + Math.random() * (high - low);
                        } else {
                            var base: Float = arr[0];
                            var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = rolledSeed;
                            var10 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                        }
                    case TClass(String):
                        var10 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                    default:
                        var10 = 0.0;
                }
            }
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, var10 * this.statusMultiplier);
            var parent2: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent2._team == null) {
                e = null;
            } else {
                var var161: tool.Team = parent2._team;
                e = var161.opponentsIterator.reset(var161);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                if (this.canHit(e1, this.randomClawSkillArea)) {
                    tool.atk.AttackUtils.hit(attackData, e1);
                }
            }
        };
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
        this.randomClawSkillB.playChargeSfx(null, null);
        this.lockAiS(randomClawSkillBInf.charge);
        return;
    };
        this.randomClawSkillB.dynOnAttackAnim = function(): Void { this.randomClawSkillB.playReleaseSfx(null, null); };
        this.randomClawSkillB.dynOnExecute = function(__lam0: Float): Void {
            var var32: String;
            var var24: Float;
            var e: tool.Team.TeamIterator;
            var item2: tool.InventItem = this.item;
            var power2: Dynamic = randomClawSkillBInf.power;
            var var10: Float;
            if (power2 == null) {
                var10 = 0.0;
            } else {
                switch (Type.typeof(power2)) {
                    case TInt, TFloat:
                        var10 = cast(power2, Float);
                    case TBool:
                        var10 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var arr: Array<Float> = power2;
                        var rng: libs.Rand = null;
                        var det: Bool = false;
                        if (arr.length == 1) {
                            if (det || Cdb.NO_RANDOM) {
                                var10 = arr[0];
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
                                var10 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                            }
                        } else if (det) {
                            var10 = (arr[0] + arr[1]) * 0.5;
                        } else if (rng == null) {
                            var low: Float = arr[0];
                            var high: Float = arr[1];
                            var10 = low + Math.random() * (high - low);
                        } else {
                            var base: Float = arr[0];
                            var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = rolledSeed;
                            var10 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                        }
                    case TClass(String):
                        var10 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                    default:
                        var10 = 0.0;
                }
            }
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, var10 * this.statusMultiplier);
            var parent2: Entity = this.parent;
            if (parent2._team == null) {
                e = null;
            } else {
                var var171: tool.Team = parent2._team;
                e = var171.opponentsIterator.reset(var171);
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
        var var18: String;
        var totalDuration: Float = cast(this.furySkillInf.props.duration, Float) + this.furySkillInf.charge;
        this.detach();
        this.lockAiS(totalDuration);
        var itemEquipped: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
        var parent3: en.Hero = (cast this.parent : en.Hero);
        if (itemEquipped._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (itemEquipped.kind) {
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
        var playCustomSequence2: AnimManager = (cast this.parent : en.Hero).spr.get_anim().playCustomSequence("AtkBatVolley", 4, 20, null);
        if (!playCustomSequence2.destroyed && playCustomSequence2.stack.length > 0) {
            playCustomSequence2.stack[playCustomSequence2.stack.length - 1].speed = cast(this.furySkillInf.props.speed, Float);
        }
        return;
    };
        this.furySkill.dynOnCharging = function(__lam0: Float): Void {
            this.setPosPixel((catInitPosX[0] + (catTargetPosX[0] - catInitPosX[0]) * __lam0 : Float), (catInitPosY[0] + (catTargetPosY[0] - catInitPosY[0]) * __lam0 - furyChargeParabola(__lam0) * 24.0 : Float));
        };
        this.furySkill.dynOnAttackAnim = function() {
        var play2: AnimManager = this.spr.get_anim().play(this.furySkillInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.furySkillInf.execAnimSpd, Float);
        }
        this._level.fx.catSpecialFury(this.parent, this.furySkillInf.fxId);
        this.furySkill.playReleaseSfx(null, null);
    };
        this.furySkill.dynOnExecute = function(__lam0: Float): Void {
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
            var parent2: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent2._team == null) {
                e = null;
            } else {
                var var120: tool.Team;
                var120 = parent2._team;
                e = var120.opponentsIterator.reset(var120);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (e1.affects[76].length > 0) {
                    continue;
                }
                var var136: Bool;
                if (e1._targetable) {
                    var randomClawSkillAreaDetect2: tool.Area;
                    randomClawSkillAreaDetect2 = this.randomClawSkillAreaDetect;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (randomClawSkillAreaDetect2.isCircle) {
                                var var139: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var139 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var var146: Float;
                                    var146 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = randomClawSkillAreaDetect2.relativeTo;
                                    var139 = var146 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var155: Float;
                                var155 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var var157: Float;
                                var157 = var155 - e1.radius;
                                var widPx2: Float;
                                widPx2 = randomClawSkillAreaDetect2.widPx;
                                var var33: Bool;
                                if (var139 >= var157 - randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var168: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var168 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = randomClawSkillAreaDetect2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var var175: Float;
                                        var175 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = randomClawSkillAreaDetect2.relativeTo;
                                        var168 = var175 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var var186: Float;
                                    var186 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var var188: Float;
                                    var188 = var186 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = randomClawSkillAreaDetect2.widPx;
                                    var33 = var168 < var188 + randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var33 = false;
                                }
                                var var35: Bool;
                                if (var33) {
                                    var var199: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var199 = randomClawSkillAreaDetect2.y;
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
                                            var var215: Float;
                                            var215 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = randomClawSkillAreaDetect2.relativeTo;
                                            var199 = var215 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var var228: Float;
                                            var228 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            var199 = var228 - relativeTo9.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var var239: Float;
                                    var239 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var var243: Float;
                                    var243 = var239 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var var247: Float;
                                    var247 = var243 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = randomClawSkillAreaDetect2.widPx;
                                    var35 = var199 >= var247 - randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var35 = false;
                                }
                                if (var35) {
                                    var var259: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var259 = randomClawSkillAreaDetect2.y;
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
                                            var var275: Float;
                                            var275 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = randomClawSkillAreaDetect2.relativeTo;
                                            var259 = var275 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var var288: Float;
                                            var288 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            var259 = var288 - relativeTo13.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var var299: Float;
                                    var299 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var var303: Float;
                                    var303 = var299 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var var307: Float;
                                    var307 = var303 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = randomClawSkillAreaDetect2.widPx;
                                    var136 = var259 < var307 + randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var136 = false;
                                }
                            } else {
                                var var321: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var321 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var var328: Float;
                                    var328 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = randomClawSkillAreaDetect2.relativeTo;
                                    var321 = var328 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var var339: Float;
                                var339 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var var341: Float;
                                var341 = var339 - e1.radius;
                                var widPx6: Float;
                                widPx6 = randomClawSkillAreaDetect2.widPx;
                                var var372: Bool;
                                if (var321 >= var341 - randomClawSkillAreaDetect2.widPx * 0.5) {
                                    var var347: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var347 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = randomClawSkillAreaDetect2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var var354: Float;
                                        var354 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = randomClawSkillAreaDetect2.relativeTo;
                                        var347 = var354 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var var365: Float;
                                    var365 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var var367: Float;
                                    var367 = var365 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = randomClawSkillAreaDetect2.widPx;
                                    var372 = var347 < var367 + randomClawSkillAreaDetect2.widPx * 0.5;
                                } else {
                                    var372 = false;
                                }
                                var var427: Bool;
                                if (var372) {
                                    var var374: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var374 = randomClawSkillAreaDetect2.y;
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
                                            var var390: Float;
                                            var390 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = randomClawSkillAreaDetect2.relativeTo;
                                            var374 = var390 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var var403: Float;
                                            var403 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            var374 = var403 - relativeTo21.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var var414: Float;
                                    var414 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var var418: Float;
                                    var418 = var414 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var var422: Float;
                                    var422 = var418 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = randomClawSkillAreaDetect2.heiPx;
                                    var427 = var374 >= var422 - randomClawSkillAreaDetect2.heiPx * 0.5;
                                } else {
                                    var427 = false;
                                }
                                if (var427) {
                                    var var429: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var429 = randomClawSkillAreaDetect2.y;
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
                                            var var445: Float;
                                            var445 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = randomClawSkillAreaDetect2.relativeTo;
                                            var429 = var445 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var var458: Float;
                                            var458 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            var429 = var458 - relativeTo25.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var var469: Float;
                                    var469 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var var473: Float;
                                    var473 = var469 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var var477: Float;
                                    var477 = var473 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = randomClawSkillAreaDetect2.heiPx;
                                    var136 = var429 < var477 + randomClawSkillAreaDetect2.heiPx * 0.5;
                                } else {
                                    var136 = false;
                                }
                            }
                        } else {
                            if (randomClawSkillAreaDetect2.isCircle) {
                                var var487: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var487 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var var492: Float;
                                    var492 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = randomClawSkillAreaDetect2.relativeTo;
                                    var487 = var492 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var var503: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var503 = randomClawSkillAreaDetect2.y;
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
                                        var var517: Float;
                                        var517 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = randomClawSkillAreaDetect2.relativeTo;
                                        var503 = var517 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = randomClawSkillAreaDetect2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var var531: Float;
                                        var531 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        var503 = var531 * 24.0 - relativeTo31.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var var545: Float;
                                var545 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var551: Float;
                                var551 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var var555: Float;
                                var555 = var551 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = randomClawSkillAreaDetect2.widPx;
                                var var568: Float;
                                var568 = randomClawSkillAreaDetect2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var var570: Float;
                                var570 = var568 + e1.radius;
                                var widPx9: Float;
                                widPx9 = randomClawSkillAreaDetect2.widPx;
                                var var572: Float;
                                var572 = randomClawSkillAreaDetect2.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                var136 = (var487 - var545) * (var487 - var545) + (var503 - var555) * (var503 - var555) <= var570 * (var572 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var583: Float;
                                if (randomClawSkillAreaDetect2.relativeTo == null) {
                                    var583 = randomClawSkillAreaDetect2.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = randomClawSkillAreaDetect2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var var588: Float;
                                    var588 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = randomClawSkillAreaDetect2.relativeTo;
                                    var583 = var588 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var var602: Float;
                                var602 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = randomClawSkillAreaDetect2.widPx;
                                var var606: Float;
                                var606 = var583 - randomClawSkillAreaDetect2.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var var641: Bool;
                                if (var602 >= var606 - e1.radius * 0.75) {
                                    var var613: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var613 = randomClawSkillAreaDetect2.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = randomClawSkillAreaDetect2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var var618: Float;
                                        var618 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = randomClawSkillAreaDetect2.relativeTo;
                                        var613 = var618 * 24.0 + randomClawSkillAreaDetect2.x * randomClawSkillAreaDetect2.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var var630: Float;
                                    var630 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = randomClawSkillAreaDetect2.widPx;
                                    var var636: Float;
                                    var636 = var613 + randomClawSkillAreaDetect2.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    var641 = var630 * 24.0 < var636 + e1.radius * 0.75;
                                } else {
                                    var641 = false;
                                }
                                var var699: Bool;
                                if (var641) {
                                    var var644: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var644 = randomClawSkillAreaDetect2.y;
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
                                            var var658: Float;
                                            var658 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = randomClawSkillAreaDetect2.relativeTo;
                                            var644 = var658 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var var672: Float;
                                            var672 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            var644 = var672 * 24.0 - relativeTo39.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var var686: Float;
                                    var686 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var var690: Float;
                                    var690 = var686 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = randomClawSkillAreaDetect2.heiPx;
                                    var var694: Float;
                                    var694 = var644 - randomClawSkillAreaDetect2.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    var699 = var690 >= var694 - e1.radius * 0.75;
                                } else {
                                    var699 = false;
                                }
                                if (var699) {
                                    var var702: Float;
                                    if (randomClawSkillAreaDetect2.relativeTo == null) {
                                        var702 = randomClawSkillAreaDetect2.y;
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
                                            var var716: Float;
                                            var716 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = randomClawSkillAreaDetect2.relativeTo;
                                            var702 = var716 * 24.0 - randomClawSkillAreaDetect2.relativeTo.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = randomClawSkillAreaDetect2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var var730: Float;
                                            var730 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            var702 = var730 * 24.0 - relativeTo43.hei * 0.5 + randomClawSkillAreaDetect2.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var var744: Float;
                                    var744 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var var748: Float;
                                    var748 = var744 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = randomClawSkillAreaDetect2.heiPx;
                                    var var752: Float;
                                    var752 = var702 + randomClawSkillAreaDetect2.heiPx * 0.5;
                                    var e1Radius10: Float;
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
                var var773: Bool;
                if (e1._targetable) {
                    var randomClawSkillBArea2: tool.Area;
                    randomClawSkillBArea2 = this.randomClawSkillBArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (randomClawSkillBArea2.isCircle) {
                                var var777: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var777 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo44: Entity;
                                    relativeTo44 = randomClawSkillBArea2.relativeTo;
                                    var cx16: Int;
                                    cx16 = relativeTo44.cx;
                                    var cx17: Float;
                                    cx17 = relativeTo44.cx;
                                    var xr9: Float;
                                    xr9 = relativeTo44.xr;
                                    var var784: Float;
                                    var784 = (cx17 + relativeTo44.xr) * 24.0;
                                    var relativeTo45: Entity;
                                    relativeTo45 = randomClawSkillBArea2.relativeTo;
                                    var777 = var784 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var e1Cx15: Int;
                                e1Cx15 = e1.cx;
                                var e1Cx16: Float;
                                e1Cx16 = e1.cx;
                                var e1Xr8: Float;
                                e1Xr8 = e1.xr;
                                var var795: Float;
                                var795 = (e1Cx16 + e1.xr) * 24.0;
                                var e1Radius11: Float;
                                e1Radius11 = e1.radius;
                                var var797: Float;
                                var797 = var795 - e1.radius;
                                var widPx12: Float;
                                widPx12 = randomClawSkillBArea2.widPx;
                                var var840: Bool;
                                if (var777 >= var797 - randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var809: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var809 = randomClawSkillBArea2.x;
                                    } else {
                                        var relativeTo46: Entity;
                                        relativeTo46 = randomClawSkillBArea2.relativeTo;
                                        var cx18: Int;
                                        cx18 = relativeTo46.cx;
                                        var cx19: Float;
                                        cx19 = relativeTo46.cx;
                                        var xr10: Float;
                                        xr10 = relativeTo46.xr;
                                        var var816: Float;
                                        var816 = (cx19 + relativeTo46.xr) * 24.0;
                                        var relativeTo47: Entity;
                                        relativeTo47 = randomClawSkillBArea2.relativeTo;
                                        var809 = var816 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    var e1Cx17: Int;
                                    e1Cx17 = e1.cx;
                                    var e1Cx18: Float;
                                    e1Cx18 = e1.cx;
                                    var e1Xr9: Float;
                                    e1Xr9 = e1.xr;
                                    var var827: Float;
                                    var827 = (e1Cx18 + e1.xr) * 24.0;
                                    var e1Radius12: Float;
                                    e1Radius12 = e1.radius;
                                    var var829: Float;
                                    var829 = var827 + e1.radius;
                                    var widPx13: Float;
                                    widPx13 = randomClawSkillBArea2.widPx;
                                    var840 = var809 < var829 + randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var840 = false;
                                }
                                var var40: Bool;
                                if (var840) {
                                    var var842: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var842 = randomClawSkillBArea2.y;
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
                                            var var858: Float;
                                            var858 = (cy31 + relativeTo49.yr) * 24.0;
                                            var relativeTo50: Entity;
                                            relativeTo50 = randomClawSkillBArea2.relativeTo;
                                            var842 = var858 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo51: Entity;
                                            relativeTo51 = randomClawSkillBArea2.relativeTo;
                                            var cy32: Int;
                                            cy32 = relativeTo51.cy;
                                            var cy33: Float;
                                            cy33 = relativeTo51.cy;
                                            var yr17: Float;
                                            yr17 = relativeTo51.yr;
                                            var var871: Float;
                                            var871 = (cy33 + relativeTo51.yr) * 24.0;
                                            var hei9: Float;
                                            hei9 = relativeTo51.hei;
                                            var842 = var871 - relativeTo51.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy15: Int;
                                    e1Cy15 = e1.cy;
                                    var e1Cy16: Float;
                                    e1Cy16 = e1.cy;
                                    var e1Yr8: Float;
                                    e1Yr8 = e1.yr;
                                    var var882: Float;
                                    var882 = (e1Cy16 + e1.yr) * 24.0;
                                    var e1Hei12: Float;
                                    e1Hei12 = e1.hei;
                                    var var886: Float;
                                    var886 = var882 - e1.hei * 0.5;
                                    var e1Hei13: Float;
                                    e1Hei13 = e1.hei;
                                    var var890: Float;
                                    var890 = var886 - e1.hei * 0.5;
                                    var widPx14: Float;
                                    widPx14 = randomClawSkillBArea2.widPx;
                                    var40 = var842 >= var890 - randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var40 = false;
                                }
                                if (var40) {
                                    var var902: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var902 = randomClawSkillBArea2.y;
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
                                            var var918: Float;
                                            var918 = (cy35 + relativeTo53.yr) * 24.0;
                                            var relativeTo54: Entity;
                                            relativeTo54 = randomClawSkillBArea2.relativeTo;
                                            var902 = var918 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo55: Entity;
                                            relativeTo55 = randomClawSkillBArea2.relativeTo;
                                            var cy36: Int;
                                            cy36 = relativeTo55.cy;
                                            var cy37: Float;
                                            cy37 = relativeTo55.cy;
                                            var yr19: Float;
                                            yr19 = relativeTo55.yr;
                                            var var931: Float;
                                            var931 = (cy37 + relativeTo55.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = relativeTo55.hei;
                                            var902 = var931 - relativeTo55.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy17: Int;
                                    e1Cy17 = e1.cy;
                                    var e1Cy18: Float;
                                    e1Cy18 = e1.cy;
                                    var e1Yr9: Float;
                                    e1Yr9 = e1.yr;
                                    var var942: Float;
                                    var942 = (e1Cy18 + e1.yr) * 24.0;
                                    var e1Hei14: Float;
                                    e1Hei14 = e1.hei;
                                    var var946: Float;
                                    var946 = var942 - e1.hei * 0.5;
                                    var e1Hei15: Float;
                                    e1Hei15 = e1.hei;
                                    var var950: Float;
                                    var950 = var946 + e1.hei * 0.5;
                                    var widPx15: Float;
                                    widPx15 = randomClawSkillBArea2.widPx;
                                    var773 = var902 < var950 + randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var773 = false;
                                }
                            } else {
                                var var964: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var964 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo56: Entity;
                                    relativeTo56 = randomClawSkillBArea2.relativeTo;
                                    var cx20: Int;
                                    cx20 = relativeTo56.cx;
                                    var cx21: Float;
                                    cx21 = relativeTo56.cx;
                                    var xr11: Float;
                                    xr11 = relativeTo56.xr;
                                    var var971: Float;
                                    var971 = (cx21 + relativeTo56.xr) * 24.0;
                                    var relativeTo57: Entity;
                                    relativeTo57 = randomClawSkillBArea2.relativeTo;
                                    var964 = var971 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var e1Cx19: Int;
                                e1Cx19 = e1.cx;
                                var e1Cx20: Float;
                                e1Cx20 = e1.cx;
                                var e1Xr10: Float;
                                e1Xr10 = e1.xr;
                                var var982: Float;
                                var982 = (e1Cx20 + e1.xr) * 24.0;
                                var e1Radius13: Float;
                                e1Radius13 = e1.radius;
                                var var984: Float;
                                var984 = var982 - e1.radius;
                                var widPx16: Float;
                                widPx16 = randomClawSkillBArea2.widPx;
                                var var1015: Bool;
                                if (var964 >= var984 - randomClawSkillBArea2.widPx * 0.5) {
                                    var var990: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var990 = randomClawSkillBArea2.x;
                                    } else {
                                        var relativeTo58: Entity;
                                        relativeTo58 = randomClawSkillBArea2.relativeTo;
                                        var cx22: Int;
                                        cx22 = relativeTo58.cx;
                                        var cx23: Float;
                                        cx23 = relativeTo58.cx;
                                        var xr12: Float;
                                        xr12 = relativeTo58.xr;
                                        var var997: Float;
                                        var997 = (cx23 + relativeTo58.xr) * 24.0;
                                        var relativeTo59: Entity;
                                        relativeTo59 = randomClawSkillBArea2.relativeTo;
                                        var990 = var997 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    var e1Cx21: Int;
                                    e1Cx21 = e1.cx;
                                    var e1Cx22: Float;
                                    e1Cx22 = e1.cx;
                                    var e1Xr11: Float;
                                    e1Xr11 = e1.xr;
                                    var var1008: Float;
                                    var1008 = (e1Cx22 + e1.xr) * 24.0;
                                    var e1Radius14: Float;
                                    e1Radius14 = e1.radius;
                                    var var1010: Float;
                                    var1010 = var1008 + e1.radius;
                                    var widPx17: Float;
                                    widPx17 = randomClawSkillBArea2.widPx;
                                    var1015 = var990 < var1010 + randomClawSkillBArea2.widPx * 0.5;
                                } else {
                                    var1015 = false;
                                }
                                var var1070: Bool;
                                if (var1015) {
                                    var var1017: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1017 = randomClawSkillBArea2.y;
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
                                            var var1033: Float;
                                            var1033 = (cy39 + relativeTo61.yr) * 24.0;
                                            var relativeTo62: Entity;
                                            relativeTo62 = randomClawSkillBArea2.relativeTo;
                                            var1017 = var1033 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo63: Entity;
                                            relativeTo63 = randomClawSkillBArea2.relativeTo;
                                            var cy40: Int;
                                            cy40 = relativeTo63.cy;
                                            var cy41: Float;
                                            cy41 = relativeTo63.cy;
                                            var yr21: Float;
                                            yr21 = relativeTo63.yr;
                                            var var1046: Float;
                                            var1046 = (cy41 + relativeTo63.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = relativeTo63.hei;
                                            var1017 = var1046 - relativeTo63.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy19: Int;
                                    e1Cy19 = e1.cy;
                                    var e1Cy20: Float;
                                    e1Cy20 = e1.cy;
                                    var e1Yr10: Float;
                                    e1Yr10 = e1.yr;
                                    var var1057: Float;
                                    var1057 = (e1Cy20 + e1.yr) * 24.0;
                                    var e1Hei16: Float;
                                    e1Hei16 = e1.hei;
                                    var var1061: Float;
                                    var1061 = var1057 - e1.hei * 0.5;
                                    var e1Hei17: Float;
                                    e1Hei17 = e1.hei;
                                    var var1065: Float;
                                    var1065 = var1061 - e1.hei * 0.5;
                                    var heiPx6: Float;
                                    heiPx6 = randomClawSkillBArea2.heiPx;
                                    var1070 = var1017 >= var1065 - randomClawSkillBArea2.heiPx * 0.5;
                                } else {
                                    var1070 = false;
                                }
                                if (var1070) {
                                    var var1072: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1072 = randomClawSkillBArea2.y;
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
                                            var var1088: Float;
                                            var1088 = (cy43 + relativeTo65.yr) * 24.0;
                                            var relativeTo66: Entity;
                                            relativeTo66 = randomClawSkillBArea2.relativeTo;
                                            var1072 = var1088 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo67: Entity;
                                            relativeTo67 = randomClawSkillBArea2.relativeTo;
                                            var cy44: Int;
                                            cy44 = relativeTo67.cy;
                                            var cy45: Float;
                                            cy45 = relativeTo67.cy;
                                            var yr23: Float;
                                            yr23 = relativeTo67.yr;
                                            var var1101: Float;
                                            var1101 = (cy45 + relativeTo67.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = relativeTo67.hei;
                                            var1072 = var1101 - relativeTo67.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy21: Int;
                                    e1Cy21 = e1.cy;
                                    var e1Cy22: Float;
                                    e1Cy22 = e1.cy;
                                    var e1Yr11: Float;
                                    e1Yr11 = e1.yr;
                                    var var1112: Float;
                                    var1112 = (e1Cy22 + e1.yr) * 24.0;
                                    var e1Hei18: Float;
                                    e1Hei18 = e1.hei;
                                    var var1116: Float;
                                    var1116 = var1112 - e1.hei * 0.5;
                                    var e1Hei19: Float;
                                    e1Hei19 = e1.hei;
                                    var var1120: Float;
                                    var1120 = var1116 + e1.hei * 0.5;
                                    var heiPx7: Float;
                                    heiPx7 = randomClawSkillBArea2.heiPx;
                                    var773 = var1072 < var1120 + randomClawSkillBArea2.heiPx * 0.5;
                                } else {
                                    var773 = false;
                                }
                            }
                        } else {
                            if (randomClawSkillBArea2.isCircle) {
                                var var1130: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var1130 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo68: Entity;
                                    relativeTo68 = randomClawSkillBArea2.relativeTo;
                                    var cx24: Int;
                                    cx24 = relativeTo68.cx;
                                    var cx25: Float;
                                    cx25 = relativeTo68.cx;
                                    var xr13: Float;
                                    xr13 = relativeTo68.xr;
                                    var var1135: Float;
                                    var1135 = cx25 + relativeTo68.xr;
                                    var relativeTo69: Entity;
                                    relativeTo69 = randomClawSkillBArea2.relativeTo;
                                    var1130 = var1135 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var var1146: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var1146 = randomClawSkillBArea2.y;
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
                                        var var1160: Float;
                                        var1160 = cy47 + relativeTo71.yr;
                                        var relativeTo72: Entity;
                                        relativeTo72 = randomClawSkillBArea2.relativeTo;
                                        var1146 = var1160 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                    } else {
                                        var relativeTo73: Entity;
                                        relativeTo73 = randomClawSkillBArea2.relativeTo;
                                        var cy48: Int;
                                        cy48 = relativeTo73.cy;
                                        var cy49: Float;
                                        cy49 = relativeTo73.cy;
                                        var yr25: Float;
                                        yr25 = relativeTo73.yr;
                                        var var1174: Float;
                                        var1174 = cy49 + relativeTo73.yr;
                                        var hei13: Float;
                                        hei13 = relativeTo73.hei;
                                        var1146 = var1174 * 24.0 - relativeTo73.hei * 0.5 + randomClawSkillBArea2.y;
                                    }
                                }
                                var e1Cx23: Int;
                                e1Cx23 = e1.cx;
                                var e1Cx24: Float;
                                e1Cx24 = e1.cx;
                                var e1Xr12: Float;
                                e1Xr12 = e1.xr;
                                var var1188: Float;
                                var1188 = (e1Cx24 + e1.xr) * 24.0;
                                var e1Cy23: Int;
                                e1Cy23 = e1.cy;
                                var e1Cy24: Float;
                                e1Cy24 = e1.cy;
                                var e1Yr12: Float;
                                e1Yr12 = e1.yr;
                                var var1194: Float;
                                var1194 = (e1Cy24 + e1.yr) * 24.0;
                                var e1Hei20: Float;
                                e1Hei20 = e1.hei;
                                var var1198: Float;
                                var1198 = var1194 - e1.hei * 0.5;
                                var widPx18: Float;
                                widPx18 = randomClawSkillBArea2.widPx;
                                var var1212: Float;
                                var1212 = randomClawSkillBArea2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius15: Float;
                                e1Radius15 = e1.radius;
                                var var1214: Float;
                                var1214 = var1212 + e1.radius;
                                var widPx19: Float;
                                widPx19 = randomClawSkillBArea2.widPx;
                                var var1217: Float;
                                var1217 = randomClawSkillBArea2.widPx / 24.0;
                                var e1Radius16: Float;
                                e1Radius16 = e1.radius;
                                var773 = (var1130 - var1188) * (var1130 - var1188) + (var1146 - var1198) * (var1146 - var1198) <= var1214 * (var1217 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var1228: Float;
                                if (randomClawSkillBArea2.relativeTo == null) {
                                    var1228 = randomClawSkillBArea2.x;
                                } else {
                                    var relativeTo74: Entity;
                                    relativeTo74 = randomClawSkillBArea2.relativeTo;
                                    var cx26: Int;
                                    cx26 = relativeTo74.cx;
                                    var cx27: Float;
                                    cx27 = relativeTo74.cx;
                                    var xr14: Float;
                                    xr14 = relativeTo74.xr;
                                    var var1233: Float;
                                    var1233 = cx27 + relativeTo74.xr;
                                    var relativeTo75: Entity;
                                    relativeTo75 = randomClawSkillBArea2.relativeTo;
                                    var1228 = var1233 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                }
                                var e1Cx25: Int;
                                e1Cx25 = e1.cx;
                                var e1Cx26: Float;
                                e1Cx26 = e1.cx;
                                var e1Xr13: Float;
                                e1Xr13 = e1.xr;
                                var var1247: Float;
                                var1247 = (e1Cx26 + e1.xr) * 24.0;
                                var widPx20: Float;
                                widPx20 = randomClawSkillBArea2.widPx;
                                var var1251: Float;
                                var1251 = var1228 - randomClawSkillBArea2.widPx * 0.5;
                                var e1Radius17: Float;
                                e1Radius17 = e1.radius;
                                var var1286: Bool;
                                if (var1247 >= var1251 - e1.radius * 0.75) {
                                    var var1258: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1258 = randomClawSkillBArea2.x;
                                    } else {
                                        var relativeTo76: Entity;
                                        relativeTo76 = randomClawSkillBArea2.relativeTo;
                                        var cx28: Int;
                                        cx28 = relativeTo76.cx;
                                        var cx29: Float;
                                        cx29 = relativeTo76.cx;
                                        var xr15: Float;
                                        xr15 = relativeTo76.xr;
                                        var var1263: Float;
                                        var1263 = cx29 + relativeTo76.xr;
                                        var relativeTo77: Entity;
                                        relativeTo77 = randomClawSkillBArea2.relativeTo;
                                        var1258 = var1263 * 24.0 + randomClawSkillBArea2.x * randomClawSkillBArea2.relativeTo.dir;
                                    }
                                    var e1Cx27: Int;
                                    e1Cx27 = e1.cx;
                                    var e1Cx28: Float;
                                    e1Cx28 = e1.cx;
                                    var e1Xr14: Float;
                                    e1Xr14 = e1.xr;
                                    var var1275: Float;
                                    var1275 = e1Cx28 + e1.xr;
                                    var widPx21: Float;
                                    widPx21 = randomClawSkillBArea2.widPx;
                                    var var1281: Float;
                                    var1281 = var1258 + randomClawSkillBArea2.widPx * 0.5;
                                    var e1Radius18: Float;
                                    e1Radius18 = e1.radius;
                                    var1286 = var1275 * 24.0 < var1281 + e1.radius * 0.75;
                                } else {
                                    var1286 = false;
                                }
                                var var1344: Bool;
                                if (var1286) {
                                    var var1289: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1289 = randomClawSkillBArea2.y;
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
                                            var var1303: Float;
                                            var1303 = cy51 + relativeTo79.yr;
                                            var relativeTo80: Entity;
                                            relativeTo80 = randomClawSkillBArea2.relativeTo;
                                            var1289 = var1303 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo81: Entity;
                                            relativeTo81 = randomClawSkillBArea2.relativeTo;
                                            var cy52: Int;
                                            cy52 = relativeTo81.cy;
                                            var cy53: Float;
                                            cy53 = relativeTo81.cy;
                                            var yr27: Float;
                                            yr27 = relativeTo81.yr;
                                            var var1317: Float;
                                            var1317 = cy53 + relativeTo81.yr;
                                            var hei14: Float;
                                            hei14 = relativeTo81.hei;
                                            var1289 = var1317 * 24.0 - relativeTo81.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy25: Int;
                                    e1Cy25 = e1.cy;
                                    var e1Cy26: Float;
                                    e1Cy26 = e1.cy;
                                    var e1Yr13: Float;
                                    e1Yr13 = e1.yr;
                                    var var1331: Float;
                                    var1331 = (e1Cy26 + e1.yr) * 24.0;
                                    var e1Hei21: Float;
                                    e1Hei21 = e1.hei;
                                    var var1335: Float;
                                    var1335 = var1331 - e1.hei * 0.5;
                                    var heiPx8: Float;
                                    heiPx8 = randomClawSkillBArea2.heiPx;
                                    var var1339: Float;
                                    var1339 = var1289 - randomClawSkillBArea2.heiPx * 0.5;
                                    var e1Radius19: Float;
                                    e1Radius19 = e1.radius;
                                    var1344 = var1335 >= var1339 - e1.radius * 0.75;
                                } else {
                                    var1344 = false;
                                }
                                if (var1344) {
                                    var var1347: Float;
                                    if (randomClawSkillBArea2.relativeTo == null) {
                                        var1347 = randomClawSkillBArea2.y;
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
                                            var var1361: Float;
                                            var1361 = cy55 + relativeTo83.yr;
                                            var relativeTo84: Entity;
                                            relativeTo84 = randomClawSkillBArea2.relativeTo;
                                            var1347 = var1361 * 24.0 - randomClawSkillBArea2.relativeTo.hei * 0.5 + randomClawSkillBArea2.y;
                                        } else {
                                            var relativeTo85: Entity;
                                            relativeTo85 = randomClawSkillBArea2.relativeTo;
                                            var cy56: Int;
                                            cy56 = relativeTo85.cy;
                                            var cy57: Float;
                                            cy57 = relativeTo85.cy;
                                            var yr29: Float;
                                            yr29 = relativeTo85.yr;
                                            var var1375: Float;
                                            var1375 = cy57 + relativeTo85.yr;
                                            var hei15: Float;
                                            hei15 = relativeTo85.hei;
                                            var1347 = var1375 * 24.0 - relativeTo85.hei * 0.5 + randomClawSkillBArea2.y;
                                        }
                                    }
                                    var e1Cy27: Int;
                                    e1Cy27 = e1.cy;
                                    var e1Cy28: Float;
                                    e1Cy28 = e1.cy;
                                    var e1Yr14: Float;
                                    e1Yr14 = e1.yr;
                                    var var1389: Float;
                                    var1389 = (e1Cy28 + e1.yr) * 24.0;
                                    var e1Hei22: Float;
                                    e1Hei22 = e1.hei;
                                    var var1393: Float;
                                    var1393 = var1389 - e1.hei * 0.5;
                                    var heiPx9: Float;
                                    heiPx9 = randomClawSkillBArea2.heiPx;
                                    var var1397: Float;
                                    var1397 = var1347 + randomClawSkillBArea2.heiPx * 0.5;
                                    var e1Radius20: Float;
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
        var var46: Float = parent3.cx + parent3.xr - (this.cx + this.xr);
        if (this.maxDistFromParent < (var46 < 0.0 ? -var46 : var46) && this.dir != dirToParent) {
            var var51: Int = (dirToParent >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var51) {
                this.onDirChange(var51);
            }
            this.dir = var51;
        }
        var parent4: Entity = this.parent;
        var var18: Bool;
        if (parent4._level != null) {
            var var17: LevelMap = (parent4._level == null ? null : parent4._level.map);
            if (var17 != null && !parent4.ignoreSlopes) {
                var var58: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var cx2: Int;
                cx2 = parent4.cx;
                var cy2: Int;
                cy2 = parent4.cy;
                var18 = cx2 >= 0 && cx2 < var58.wid && cy2 >= 0 && cy2 < var58.hei && var58.collisions[cx2 + cy2 * var58.wid] & 512 != 0;
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        var var201: Bool;
        if (var18) {
            var var154: Bool;
            if (parent4.yr == 1.0) {
                var var76: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var var80: Int;
                var80 = parent4.cx + parent4.dir;
                var cy3: Int;
                cy3 = parent4.cy;
                if (var80 >= 0 && var80 < var76.wid && cy3 >= 0 && cy3 < var76.hei) {
                    if (var76.hasCollEq(var80, cy3, 225, 1)) {
                        var var24: Bool;
                        if (var80 >= 0 && var80 < var76.wid && cy3 >= 0 && cy3 < var76.hei) {
                            if (var76.collisions[var80 + cy3 * var76.wid] & 8 != 0) {
                                if (var76.hasColl(var80, cy3 + 1)) {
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
            var var181: Bool;
            if (!var154) {
                var var159: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var var163: Int;
                var163 = parent4.cx + parent4.dir;
                var cy4: Int;
                cy4 = parent4.cy;
                var181 = var163 >= 0 && var163 < var159.wid && cy4 >= 0 && cy4 < var159.hei && var159.collisions[var163 + cy4 * var159.wid] & 32 != 0;
            } else {
                var181 = true;
            }
            if (!var181) {
                var var183: LevelMap = (parent4._level == null ? null : parent4._level.map);
                var201 = var183.collisions[parent4.cx + (parent4.cy + 1) * var183.wid] & 128 != 0;
            } else {
                var201 = true;
            }
        } else {
            var201 = false;
        }
        var var215: Bool;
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
                var cx3: Int;
                cx3 = this.cx;
                var left2: Int;
                left2 = super.get_pf().left;
                if (left2 + this.pfEndMinDist >= cx3 || super.isNearSpikes()) {
                    var var229: Int;
                    var229 = (-this.dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var229) {
                        this.onDirChange(var229);
                    }
                    this.dir = var229;
                }
            }
            var var245: Bool;
            if (this.dir == 1) {
                var cx4: Int;
                cx4 = this.cx;
                var pf: Platform;
                pf = super.get_pf();
                var245 = cx4 >= pf.left + pf.wid - 1 - this.pfEndMinDist || super.isNearSpikes();
            } else {
                var245 = false;
            }
            if (var245) {
                var var249: Int;
                var249 = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var249) {
                    this.onDirChange(var249);
                }
                this.dir = var249;
            }
        }
        var move2: tool.AutoMove = this.move;
        var var259: Int;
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
                var11 = (parent3 == null ? this.dir : ((parent3.cx + parent3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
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
        var var30: String;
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var869: Int;
        var item2: tool.InventItem = this.item;
        var furySkillInfPower: Dynamic = this.furySkillInf.power;
        var var8: Float;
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
                            var var170: String = (furySkillInfPower == null ? null : Std.string(furySkillInfPower));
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
                target1Cd._setF(1214251008, cast(this.furySkillInf.props.tick, Float) * target1.cd.baseFps, false);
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
        var prevX: Float = (this.cx + this.xr) * 24.0;
        var prevY: Float = (this.cy + this.yr) * 24.0;
        super.postUpdate();
        if ((cast this.parent : en.Hero) != null && (cast this.parent : en.Hero).spr != null) {
            var var27: Float = (this.cd.fastCheck.exists(1203765248) ? 0.0 : (cast this.parent : en.Hero).spr.alpha);
            super.set_sprAlpha(var27);
        }
        if (this.cd.fastCheck.exists(73400320)) {
            var diffY: Float = (this.cy + this.yr) * 24.0 - prevY;
            var diffX: Float = (this.cx + this.xr) * 24.0 - prevX;
            var angle: Float = Math.atan2(diffY, diffX);
            var catAnimAngle: Float = (this.dir == 1 ? -0.9 : -2.3);
            if (Math.abs(angle + 1.57) > 0.1) {
                var spr2: HSprite;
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
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var var27: String = GetText.inlineL113(Lang.t, "DLCP_CAT_NOPET", null);
        if (parent2.life > 0 && !parent2.destroyed) {
            parent2.say(var27, null, null, null);
            if (parent2.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = parent2.cd;
                var cd3: tool.Cooldown;
                cd3 = parent2.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = parent2.cd.fastCheck.get(226492416);
                var var20: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var20 / parent2.cd.baseFps * 0.7 * cd3.baseFps, false);
                parent2.lastSay.hideBg();
                parent2.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        this.spr.get_anim().play("Petting", null, null);
        var var39: String = GetText.inlineL113(Lang.t, "DLCP_CAT_PET", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var39, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var21: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var21 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
        var item2: tool.InventItem = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).item;
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_13756.Ctx(_, __param): __param; }).power;
        var var10: Float;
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
                            var var32: String = (power2 == null ? null : Std.string(power2));
                            var10 = cast(Std.parseInt("0x" + var32.substr(1, 999)), Int);
                        }
                    } else {
                        var var20: Array<Float>;
                        var20 = power2;
                        if (var20.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var62: Float;
                                var62 = var20[0];
                                var var24: Float;
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var72: Float;
                                    var72 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var72;
                                    var24 = 0.9 + ((Std.int(var72) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var84: Float;
                                var84 = var62 * var24;
                                var var97: Float = (Type.typeof(var20[0]) == Type.ValueType.TInt ? Std.int((var84 > 0.0 ? var84 + 0.5 : (var84 < 0.0 ? var84 - 0.5 : 0.0))) : var84);
                                var10 = var97;
                            } else {
                                var10 = var20[0];
                            }
                        } else {
                            if (false) {
                                var10 = (var20[0] + var20[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var115: Float;
                                    var115 = var20[0];
                                    var10 = var115 + Math.random() * (var20[1] - var115);
                                } else {
                                    var var131: Float;
                                    var131 = var20[0];
                                    var var139: Float;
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
        var e: tool.Team.TeamIterator;
        if (parent2._team == null) {
            e = null;
        } else {
            var var169: tool.Team = parent2._team;
            e = var169.opponentsIterator.reset(var169);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).canHit(e1, (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillArea)) {
                tool.atk.AttackUtils.hit(attackData, e1);
            }
        }
        (cast ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).parent) : en.Hero).onInvisibilityBreakingAction();
        (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillFollowUp.prepare(null);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).cd;
        cd2._setF(1207959552, 0.5 * (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).cd.baseFps, false);
    }

    public static function __anon_28491(arg0: __ClosureCtx_13756, randomClawSkillFollowUpInf: Float): Void {
        var item2: tool.InventItem = (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).item;
        var power2: Dynamic = (switch (arg0) { case __ClosureCtx_13756.Ctx(_, __param): __param; }).power;
        var var10: Float;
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
                            var var32: String = (power2 == null ? null : Std.string(power2));
                            var10 = cast(Std.parseInt("0x" + var32.substr(1, 999)), Int);
                        }
                    } else {
                        var var20: Array<Float>;
                        var20 = power2;
                        if (var20.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var54: Float;
                                var54 = var20[0];
                                var var24: Float;
                                if (null == null) {
                                    var24 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var64: Float;
                                    var64 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var64;
                                    var24 = 0.9 + ((Std.int(var64) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var76: Float;
                                var76 = var54 * var24;
                                var var89: Float = (Type.typeof(var20[0]) == Type.ValueType.TInt ? Std.int((var76 > 0.0 ? var76 + 0.5 : (var76 < 0.0 ? var76 - 0.5 : 0.0))) : var76);
                                var10 = var89;
                            } else {
                                var10 = var20[0];
                            }
                        } else {
                            if (false) {
                                var10 = (var20[0] + var20[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var107: Float;
                                    var107 = var20[0];
                                    var10 = var107 + Math.random() * (var20[1] - var107);
                                } else {
                                    var var123: Float;
                                    var123 = var20[0];
                                    var var131: Float;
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
        var e: tool.Team.TeamIterator;
        if (parent2._team == null) {
            e = null;
        } else {
            var var161: tool.Team = parent2._team;
            e = var161.opponentsIterator.reset(var161);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if ((switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).canHit(e1, (switch (arg0) { case __ClosureCtx_13756.Ctx(__param, _): __param; }).randomClawSkillArea)) {
                tool.atk.AttackUtils.hit(attackData, e1);
            }
        }
    }

    public static function __anon_28494(arg0: __ClosureCtx_13756, randomClawSkillBInf: Float): Void {
        var var32: String;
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
        var var10: Float;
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
                            var var159: String = (power2 == null ? null : Std.string(power2));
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
        (switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).setPosPixel((switch (arg0) { case __ClosureCtx_13763.Ctx(_, __param, _): __param; })[0], (switch (arg0) { case __ClosureCtx_13763.Ctx(_, _, __param): __param; })[0]);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).cd;
        cd2._setF(1203765248, cast((switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).furySkillInf.props.duration, Float) * (switch (arg0) { case __ClosureCtx_13763.Ctx(__param, _, _): __param; }).cd.baseFps, false);
    }
}
