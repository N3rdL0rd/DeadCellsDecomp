// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Spiker extends en.Mob {
    public static var __eclids: Array<Int> = [43653, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Spiker);

    public var left: Int;
    public var right: Int;
    public var tcy: Int;
    public var skewTimer: Float;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var squash: Float;
    public var spikePt: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spiker", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 19.200000000000003;
        super.setAffectResist(8, 1.0);
        super.setAffectResist(9, 1.0);
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.onScreenPadding = 550;
        this.spikePt = new tool.CPoint(0, 0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spiker {
        var e: en.mob.Spiker = new en.mob.Spiker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.skewTimer = 0.0;
        this.squash = 0.0;
        this.spikes = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        var get2: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/mushroom_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.createLight(cast(this._infos.glowInnerColor, Int), cast 2, cast 8, null);
    }

    public override function dispose(): Void {
        var eE: HSprite;
        super.dispose();
        for (e in this.spikes) {
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.spikes = null;
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public function willSpikeAtPoint(pt: tool.CPoint): Bool {
        var oldSkill: OldSkill = super.getOldSkill("spikes");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spikes";
        }
        return Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0 && pt.cy == this.tcy && pt.cx >= this.left && pt.cy <= this.right;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccDist: Int = 7;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spikes");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = (this_) -> {
        var var10: Float;
        var var68: Float;
        var var77: Float;
        var var93: Float;
        var var9: Entity;
        var var23: Bool;
        var var22: LevelMap;
        var this_Cx: Int;
        var this_Cy: Int;
        var var134: Bool;
        var var145: Int;
        var var161: Int;
        var var170: Int;
        var var183: Int;
        var var184: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var186: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var272: LevelMap;
        var var274: Int;
        var var277: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var282: Int;
        var var288: LevelMap;
        var var39: LevelMap;
        var var47: Bool;
        var var379: LevelMap;
        var var381: Int;
        var var384: Int;
        var var48: Bool;
        var var389: SpotFlags;
        var var393: Int;
        var var398: Bool;
        var var401: Int;
        var var402: Int;
        var var404: Int;
        var var406: Int;
        var var407: Bool;
        var var408: Int;
        var var409: Int;
        var var410: Int;
        var var411: Int;
        var var413: Int;
        var var417: Int;
        var var52: Int;
        var var53: Int;
        var var418: Bool;
        var var55: Int;
        var var421: LevelMap;
        var wid2: Int;
        var var440: Bool;
        var wid3: Int;
        var var454: LevelMap;
        var var61: Bool;
        var var508: LevelMap;
        var var510: Int;
        var wid4: Int;
        var var513: Int;
        var var63: Bool;
        var var518: SpotFlags;
        var var522: Int;
        var var528: Int;
        var var534: Int;
        var var537: LevelMap;
        var wid5: Int;
        var var559: Bool;
        var wid6: Int;
        var var573: LevelMap;
        var var628: Bool;
        var var630: LevelMap;
        var var632: Int;
        var wid7: Int;
        var var635: Int;
        var var638: Bool;
        var var641: SpotFlags;
        var var645: Int;
        var var651: Int;
        var var655: Int;
        var var656: Int;
        var var657: Int;
        var var658: Int;
        var var64: ((Int, Int) -> Bool);
        var var664: Int;
        var var665: Int;
        var var667: Int;
        var var669: Int;
        var var670: Bool;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var674: Int;
        var var678: Int;
        var var682: Int;
        var var683: Int;
        var var684: Int;
        var var685: Bool;
        var var688: Int;
        var var692: Int;
        var var698: Int;
        var var702: Int;
        var var707: Bool;
        var var716: LevelMap;
        var var722: LevelMap;
        if (this._level.game.hasCinematic()) {
            return false;
        }
        var diffLayer2: Int = this.diffLayer;
        if (diffLayer2 >= 1) {
            if (this_ == null) {
                var10 = 99999.0;
            } else {
                if (this_ == null) {
                    var68 = 99999.0;
                } else {
                    var77 = this.cx + this.xr - (this_.cx + this_.xr);
                    var93 = this.cy + this.yr - 0.020833333333333332 * this.hei - (this_.cy + this_.yr - 0.020833333333333332 * this_.hei);
                    var68 = var77 * var77 + var93 * var93;
                }
                var10 = Math.sqrt(var68);
            }
            if (!(ccDist < var10)) {
                var9 = this;
                if (!Std.is(this_, en.inter.Door) && !Std.is(this_, en.active.EtheralDoorSocle)) {
                    var23 = false;
                } else {
                    if (this._level == null) {
                        var22 = null;
                    } else {
                        var22 = this._level.map;
                    }
                    this_Cx = this_.cx;
                    this_Cy = this_.cy;
                    var23 = this_Cx < 0 || this_Cx >= var22.wid || this_Cy < 0 || this_Cy >= var22.hei || var22.collisions[this_Cx + this_Cy * var22.wid] & 1 != 0;
                }
                if (var23) {
                    var134 = this.sightCheckCase(this_.cx - 1, this_.cy, false, null) || this.sightCheckCase(this_.cx + 1, this_.cy, false, null);
                } else {
                    var145 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var161 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var170 = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                    var183 = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                    if (null != null) {
                        var184 = var145;
                        var33 = var161;
                        var34 = var170;
                        var35 = var183;
                        if (var9._level == null) {
                            var186 = null;
                        } else {
                            var186 = var9._level.map;
                        }
                        if (var145 >= 0 && var145 < var186.wid && var161 >= 0 && var161 < var186.hei) {
                            if (var145 < 0 || var145 >= var186.wid || var161 < 0 || var161 >= var186.hei || var186.collisions[var145 + var161 * var186.wid] & 1 != 0 && var186.collisions[var145 + var161 * var186.wid] & 4 == 0) {
                                if (false) {
                                    if (var9._level == null) {
                                        var26 = null;
                                    } else {
                                        var26 = var9._level.map;
                                    }
                                    if (var145 >= 0 && var145 < var26.wid && var161 >= 0 && var161 < var26.hei) {
                                        if (var26.collisions[var145 + var161 * var26.wid] & 8 != 0) {
                                            if (var145 < 0 || var145 >= var26.wid || var161 + 1 < 0 || var161 + 1 >= var26.hei || var26.collisions[var145 + (var161 + 1) * var26.wid] & 1 != 0) {
                                                var41 = var145 >= 0 && var145 < var26.wid && var161 - 1 >= 0 && var161 - 1 < var26.hei && var26.collisions[var145 + (var161 - 1) * var26.wid] & 512 != 0;
                                            } else {
                                                var41 = true;
                                            }
                                        } else {
                                            var41 = false;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = true;
                            }
                        } else {
                            if (false) {
                                if (var9._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = var9._level.map;
                                }
                                if (var145 >= 0 && var145 < var26.wid && var161 >= 0 && var161 < var26.hei) {
                                    if (var26.collisions[var145 + var161 * var26.wid] & 8 != 0) {
                                        if (var145 < 0 || var145 >= var26.wid || var161 + 1 < 0 || var161 + 1 >= var26.hei || var26.collisions[var145 + (var161 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var145 >= 0 && var145 < var26.wid && var161 - 1 >= 0 && var161 - 1 < var26.hei && var26.collisions[var145 + (var161 - 1) * var26.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        }
                        if (!var41) {
                            if (var9._level == null) {
                                var272 = null;
                            } else {
                                var272 = var9._level.map;
                            }
                            var274 = cast(null, Int);
                            var277 = var145 + var161 * var272.wid;
                            if (var277 >= var272.fastSpots.length) {
                                var44 = false;
                            } else {
                                var45 = var272.fastSpots[var277];
                                if (var45 != null) {
                                    if (var274 > 31) {
                                        var282 = var45.high;
                                    } else {
                                        var282 = var45.low;
                                    }
                                    var44 = var282 & 1 << var274 != 0;
                                } else {
                                    var44 = false;
                                }
                            }
                        } else {
                            var44 = true;
                        }
                        if (var44) {
                            if (var9._level == null) {
                                var288 = null;
                            } else {
                                var288 = var9._level.map;
                            }
                            if (var170 >= 0 && var170 < var288.wid && var183 >= 0 && var183 < var288.hei) {
                                if (var170 < 0 || var170 >= var288.wid || var183 < 0 || var183 >= var288.hei || var288.collisions[var170 + var183 * var288.wid] & 1 != 0 && var288.collisions[var170 + var183 * var288.wid] & 4 == 0) {
                                    if (false) {
                                        if (var9._level == null) {
                                            var39 = null;
                                        } else {
                                            var39 = var9._level.map;
                                        }
                                        if (var170 >= 0 && var170 < var39.wid && var183 >= 0 && var183 < var39.hei) {
                                            if (var39.collisions[var170 + var183 * var39.wid] & 8 != 0) {
                                                if (var170 < 0 || var170 >= var39.wid || var183 + 1 < 0 || var183 + 1 >= var39.hei || var39.collisions[var170 + (var183 + 1) * var39.wid] & 1 != 0) {
                                                    var47 = var170 >= 0 && var170 < var39.wid && var183 - 1 >= 0 && var183 - 1 < var39.hei && var39.collisions[var170 + (var183 - 1) * var39.wid] & 512 != 0;
                                                } else {
                                                    var47 = true;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (false) {
                                    if (var9._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = var9._level.map;
                                    }
                                    if (var170 >= 0 && var170 < var39.wid && var183 >= 0 && var183 < var39.hei) {
                                        if (var39.collisions[var170 + var183 * var39.wid] & 8 != 0) {
                                            if (var170 < 0 || var170 >= var39.wid || var183 + 1 < 0 || var183 + 1 >= var39.hei || var39.collisions[var170 + (var183 + 1) * var39.wid] & 1 != 0) {
                                                var47 = var170 >= 0 && var170 < var39.wid && var183 - 1 >= 0 && var183 - 1 < var39.hei && var39.collisions[var170 + (var183 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            }
                            if (!var47) {
                                if (var9._level == null) {
                                    var379 = null;
                                } else {
                                    var379 = var9._level.map;
                                }
                                var381 = cast(null, Int);
                                var384 = var170 + var183 * var379.wid;
                                if (var384 >= var379.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    var389 = var379.fastSpots[var384];
                                    if (var389 != null) {
                                        if (var381 > 31) {
                                            var393 = var389.high;
                                        } else {
                                            var393 = var389.low;
                                        }
                                        var48 = var393 & 1 << var381 != 0;
                                    } else {
                                        var48 = false;
                                    }
                                }
                            } else {
                                var48 = true;
                            }
                            var398 = !var48;
                        } else {
                            var398 = true;
                        }
                        if (var398) {
                            var134 = false;
                        } else {
                            var401 = var183 - var161;
                            var402 = var170 - var145;
                            var404 = (var401 < 0 ? -var401 : var401);
                            var406 = (var402 < 0 ? -var402 : var402);
                            var407 = var404 > var406;
                            if (var404 > var406) {
                                var184 = var161;
                                var33 = var145;
                                var34 = var183;
                                var35 = var170;
                            }
                            if (var34 < var184) {
                                var408 = var184;
                                var184 = var34;
                                var34 = var408;
                                var409 = var33;
                                var33 = var35;
                                var35 = var409;
                            }
                            var410 = var34 - var184;
                            var411 = var35 - var33;
                            var413 = Math.floor((var35 - var33 < 0 ? -var411 : var411));
                            var417 = Math.floor(var410 / 2.0);
                            var52 = var33;
                            var53 = (var33 < var35 ? 1 : -1);
                            var418 = true;
                            if (var407) {
                                var55 = var34 + 1;
                                for (var419 in var184...var55) {
                                    if (var9._level == null) {
                                        var421 = null;
                                    } else {
                                        var421 = var9._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var421.wid && var419 >= 0 && var419 < var421.hei) {
                                        if (var52 >= 0 && var52 < var421.wid && var419 >= 0 && var419 < var421.hei) {
                                            wid2 = var421.wid;
                                            var440 = var421.collisions[var52 + var419 * var421.wid] & 1 != 0;
                                        } else {
                                            var440 = true;
                                        }
                                        if (var440) {
                                            wid3 = var421.wid;
                                            if (var421.collisions[var52 + var419 * var421.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var9._level == null) {
                                                        var454 = null;
                                                    } else {
                                                        var454 = var9._level.map;
                                                    }
                                                    if (var52 >= 0 && var52 < var454.wid && var419 >= 0 && var419 < var454.hei) {
                                                        if (var454.collisions[var52 + var419 * var454.wid] & 8 != 0) {
                                                            if (var52 < 0 || var52 >= var454.wid || var419 + 1 < 0 || var419 + 1 >= var454.hei || var454.collisions[var52 + (var419 + 1) * var454.wid] & 1 != 0) {
                                                                var61 = var52 >= 0 && var52 < var454.wid && var419 - 1 >= 0 && var419 - 1 < var454.hei && var454.collisions[var52 + (var419 - 1) * var454.wid] & 512 != 0;
                                                            } else {
                                                                var61 = true;
                                                            }
                                                        } else {
                                                            var61 = false;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var9._level == null) {
                                                var454 = null;
                                            } else {
                                                var454 = var9._level.map;
                                            }
                                            if (var52 >= 0 && var52 < var454.wid && var419 >= 0 && var419 < var454.hei) {
                                                if (var454.collisions[var52 + var419 * var454.wid] & 8 != 0) {
                                                    if (var52 < 0 || var52 >= var454.wid || var419 + 1 < 0 || var419 + 1 >= var454.hei || var454.collisions[var52 + (var419 + 1) * var454.wid] & 1 != 0) {
                                                        var61 = var52 >= 0 && var52 < var454.wid && var419 - 1 >= 0 && var419 - 1 < var454.hei && var454.collisions[var52 + (var419 - 1) * var454.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                    if (!var61) {
                                        if (var9._level == null) {
                                            var508 = null;
                                        } else {
                                            var508 = var9._level.map;
                                        }
                                        var510 = cast(null, Int);
                                        wid4 = var508.wid;
                                        var513 = var52 + var419 * var508.wid;
                                        if (var513 >= var508.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            var518 = var508.fastSpots[var513];
                                            if (var518 != null) {
                                                if (var510 > 31) {
                                                    var522 = var518.high;
                                                } else {
                                                    var522 = var518.low;
                                                }
                                                var63 = var522 & 1 << var510 != 0;
                                            } else {
                                                var63 = false;
                                            }
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                    if (!var63) {
                                        var418 = false;
                                        break;
                                    }
                                    var528 = var417 - var413;
                                    var417 = var528;
                                    if (var528 < 0) {
                                        var52 += var53;
                                        var417 += var410;
                                    }
                                }
                            } else {
                                var534 = var34 + 1;
                                for (var535 in var184...var534) {
                                    if (var9._level == null) {
                                        var537 = null;
                                    } else {
                                        var537 = var9._level.map;
                                    }
                                    if (var535 >= 0 && var535 < var537.wid && var52 >= 0 && var52 < var537.hei) {
                                        if (var535 >= 0 && var535 < var537.wid && var52 >= 0 && var52 < var537.hei) {
                                            wid5 = var537.wid;
                                            var559 = var537.collisions[var535 + var52 * var537.wid] & 1 != 0;
                                        } else {
                                            var559 = true;
                                        }
                                        if (var559) {
                                            wid6 = var537.wid;
                                            if (var537.collisions[var535 + var52 * var537.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var9._level == null) {
                                                        var573 = null;
                                                    } else {
                                                        var573 = var9._level.map;
                                                    }
                                                    if (var535 >= 0 && var535 < var573.wid && var52 >= 0 && var52 < var573.hei) {
                                                        if (var573.collisions[var535 + var52 * var573.wid] & 8 != 0) {
                                                            if (var535 < 0 || var535 >= var573.wid || var52 + 1 < 0 || var52 + 1 >= var573.hei || var573.collisions[var535 + (var52 + 1) * var573.wid] & 1 != 0) {
                                                                var628 = var535 >= 0 && var535 < var573.wid && var52 - 1 >= 0 && var52 - 1 < var573.hei && var573.collisions[var535 + (var52 - 1) * var573.wid] & 512 != 0;
                                                            } else {
                                                                var628 = true;
                                                            }
                                                        } else {
                                                            var628 = false;
                                                        }
                                                    } else {
                                                        var628 = false;
                                                    }
                                                } else {
                                                    var628 = false;
                                                }
                                            } else {
                                                var628 = true;
                                            }
                                        } else {
                                            var628 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var9._level == null) {
                                                var573 = null;
                                            } else {
                                                var573 = var9._level.map;
                                            }
                                            if (var535 >= 0 && var535 < var573.wid && var52 >= 0 && var52 < var573.hei) {
                                                if (var573.collisions[var535 + var52 * var573.wid] & 8 != 0) {
                                                    if (var535 < 0 || var535 >= var573.wid || var52 + 1 < 0 || var52 + 1 >= var573.hei || var573.collisions[var535 + (var52 + 1) * var573.wid] & 1 != 0) {
                                                        var628 = var535 >= 0 && var535 < var573.wid && var52 - 1 >= 0 && var52 - 1 < var573.hei && var573.collisions[var535 + (var52 - 1) * var573.wid] & 512 != 0;
                                                    } else {
                                                        var628 = true;
                                                    }
                                                } else {
                                                    var628 = false;
                                                }
                                            } else {
                                                var628 = false;
                                            }
                                        } else {
                                            var628 = false;
                                        }
                                    }
                                    if (!var628) {
                                        if (var9._level == null) {
                                            var630 = null;
                                        } else {
                                            var630 = var9._level.map;
                                        }
                                        var632 = cast(null, Int);
                                        wid7 = var630.wid;
                                        var635 = var535 + var52 * var630.wid;
                                        if (var635 >= var630.fastSpots.length) {
                                            var638 = false;
                                        } else {
                                            var641 = var630.fastSpots[var635];
                                            if (var641 != null) {
                                                if (var632 > 31) {
                                                    var645 = var641.high;
                                                } else {
                                                    var645 = var641.low;
                                                }
                                                var638 = var645 & 1 << var632 != 0;
                                            } else {
                                                var638 = false;
                                            }
                                        }
                                    } else {
                                        var638 = true;
                                    }
                                    if (!var638) {
                                        var418 = false;
                                        break;
                                    }
                                    var651 = var417 - var413;
                                    var417 = var651;
                                    if (var651 < 0) {
                                        var52 += var53;
                                        var417 += var410;
                                    }
                                }
                            }
                            var134 = var418;
                        }
                    } else {
                        var655 = var145;
                        var656 = var161;
                        var657 = var170;
                        var658 = var183;
                        if (false) {
                            var64 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var64 = this.isPositionEmpty;
                        }
                        if (var64(var145, var161) && var64(var170, var183)) {
                            var664 = var183 - var161;
                            var665 = var170 - var145;
                            var667 = (var664 < 0 ? -var664 : var664);
                            var669 = (var665 < 0 ? -var665 : var665);
                            var670 = var667 > var669;
                            if (var667 > var669) {
                                var655 = var161;
                                var656 = var145;
                                var657 = var183;
                                var658 = var170;
                            }
                            if (var657 < var655) {
                                var671 = var655;
                                var655 = var657;
                                var657 = var671;
                                var672 = var656;
                                var656 = var658;
                                var658 = var672;
                            }
                            var673 = var657 - var655;
                            var674 = var658 - var656;
                            var678 = Math.floor((var658 - var656 < 0 ? -var674 : var674));
                            var682 = Math.floor(var673 / 2.0);
                            var683 = var656;
                            var684 = (var656 < var658 ? 1 : -1);
                            var685 = true;
                            if (var670) {
                                var688 = var657 + 1;
                                for (var689 in var655...var688) {
                                    if (!var64(var683, var689)) {
                                        var685 = false;
                                        break;
                                    }
                                    var692 = var682 - var678;
                                    var682 = var692;
                                    if (var692 < 0) {
                                        var683 += var684;
                                        var682 += var673;
                                    }
                                }
                            } else {
                                var698 = var657 + 1;
                                for (var699 in var655...var698) {
                                    if (!var64(var699, var683)) {
                                        var685 = false;
                                        break;
                                    }
                                    var702 = var682 - var678;
                                    var682 = var702;
                                    if (var702 < 0) {
                                        var683 += var684;
                                        var682 += var673;
                                    }
                                }
                            }
                            var134 = var685;
                        } else {
                            var134 = false;
                        }
                    }
                }
                var707 = !var134;
            } else {
                var707 = true;
            }
        } else {
            var707 = false;
        }
        if (var707) {
            return false;
        }
        if (this_.distToGroundCase() > 3.0) {
            return false;
        }
        if (this._level == null) {
            var716 = null;
        } else {
            var716 = this._level.map;
        }
        var this_Cx2: Int = this_.cx;
        if (this._level == null) {
            var722 = null;
        } else {
            var722 = this._level.map;
        }
        var groundY: Int = var722.getGroundY(this_.cx, this_.cy);
        var pf: Platform = var716.platformGrid[this_Cx2 + groundY * var716.wid];
        if (pf == null) {
            return false;
        }
        return pf.wid >= 3;
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = () -> {
        var baseX: Int;
        var baseY: Int;
        var var8: LevelMap;
        var var55: LevelMap;
        var var19: Bool;
        var var78: LevelMap;
        var var103: Bool;
        var var121: LevelMap;
        var var148: Bool;
        var var151: LevelMap;
        var var177: Bool;
        this.skewTimer = 0.0;
        var diffLayer2: Int = this.diffLayer;
        if (diffLayer2 == 0) {
            baseX = this.aTarget.cx;
        } else {
            baseX = this.cx;
        }
        var diffLayer3: Int = this.diffLayer;
        if (diffLayer3 == 0) {
            baseY = this.aTarget.cy;
        } else {
            baseY = this.cy;
        }
        var var43: en.mob.Spiker = this;
        if (this._level == null) {
            var8 = null;
        } else {
            var8 = this._level.map;
        }
        var43.tcy = var8.getGroundY(baseX, baseY);
        this.left = baseX;
        while (true) {
            var var51: Float = this.left - baseX;
            var var13: Float = (var51 < 0.0 ? -var51 : var51);
            var propsDistance: Float = cast(inf.props.distance, Float);
            if (propsDistance >= var13) {
                if (this._level == null) {
                    var55 = null;
                } else {
                    var55 = this._level.map;
                }
                var var60: Int = this.left - 1;
                var var63: Int = this.tcy + 1;
                var19 = var60 < 0 || var60 >= var55.wid || var63 < 0 || var63 >= var55.hei || var55.collisions[var60 + var63 * var55.wid] & 1 != 0;
            } else {
                var19 = false;
            }
            if (var19) {
                if (this._level == null) {
                    var78 = null;
                } else {
                    var78 = this._level.map;
                }
                var var84: Int = this.left - 1;
                var tcy2: Int = this.tcy;
                var103 = !(var84 < 0 || var84 >= var78.wid || tcy2 < 0 || tcy2 >= var78.hei || var78.collisions[var84 + tcy2 * var78.wid] & 1 != 0);
            } else {
                var103 = false;
            }
            if (!var103) {
                break;
            }
            var var104: en.mob.Spiker = this;
            var104.left--;
        }
        this.right = baseX;
        while (true) {
            var var112: Float = this.right - baseX;
            var var114: Float = (var112 < 0.0 ? -var112 : var112);
            var propsDistance2: Float = cast(inf.props.distance, Float);
            if (propsDistance2 >= var114) {
                if (this._level == null) {
                    var121 = null;
                } else {
                    var121 = this._level.map;
                }
                var var127: Int = this.right + 1;
                var var131: Int = this.tcy + 1;
                var148 = var127 < 0 || var127 >= var121.wid || var131 < 0 || var131 >= var121.hei || var121.collisions[var127 + var131 * var121.wid] & 1 != 0;
            } else {
                var148 = false;
            }
            if (var148) {
                if (this._level == null) {
                    var151 = null;
                } else {
                    var151 = this._level.map;
                }
                var var157: Int = this.right + 1;
                var tcy3: Int = this.tcy;
                var177 = !(var157 < 0 || var157 >= var151.wid || tcy3 < 0 || tcy3 >= var151.hei || var151.collisions[var157 + tcy3 * var151.wid] & 1 != 0);
            } else {
                var177 = false;
            }
            if (!var177) {
                break;
            }
            var var178: en.mob.Spiker = this;
            var178.right++;
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.left * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        this._level.fx.lightningBolt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.right + 1) * 24, (this.tcy + 1) * 24, 20.0, 13277009, 10766406, null, null, null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var20: LevelMap;
        var var50: Int;
        var arg0Cd: tool.Cooldown = this.cd;
        var var28: Float = 0.06 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(473956352)) {
            var10 = true;
        } else {
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(473956352);
            if (get2 == null || var31 >= get2.frames || !false) {
                if (var31 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var31;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(473956352, var31);
                        arg0Cd.fastCheck.set(473956352, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var var48: Int = this.right + 1;
            for (tcx in this.left...var48) {
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                var50 = this.tcy + 1;
                if (tcx < 0 || tcx >= var20.wid || var50 < 0 || var50 >= var20.hei || var20.collisions[tcx + var50 * var20.wid] & 1 != 0) {
                    this._level.fx.mushroomAnnounce((tcx + 0.5) * 24.0, (this.tcy + 1) * 24, r);
                }
            }
        }
    };
        atk.dynOnChargeComplete = () -> {
        var var8: LevelMap;
        var var77: en.mob.Spiker;
        var tcy2: Int;
        var var78: Int;
        var n: Int;
        var eName: String;
        var e: HSprite;
        var assetsGameElements: SpriteLib;
        var var99: LibGroup;
        var eFrame: Int;
        var var111: Bool;
        var assetsGameElements2: SpriteLib;
        var var108: String;
        var get2: LibGroup;
        var var41: Null<Int>;
        var ePivot: SpritePivot;
        var var125: Null<Int>;
        var ePivot2: SpritePivot;
        var ePivot3: SpritePivot;
        var var143: en.mob.Spiker;
        var var144: pr.Level;
        var var155: en.mob.Spiker;
        var tcy3: Int;
        var var160: Float;
        var var165: Float;
        var var172: Float;
        var s: Float;
        var var181: Float;
        var e1: tool.Team.TeamIterator;
        var e2: Entity;
        this.skewTimer = 0.0;
        this.squash = 1.0;
        var var73: Int = this.right + 1;
        for (tcx in this.left...var73) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var77 = this;
            tcy2 = var77.tcy;
            var78 = var77.tcy + 1;
            if (tcx < 0 || tcx >= var8.wid || var78 < 0 || var78 >= var8.hei || var8.collisions[tcx + var78 * var8.wid] & 1 != 0) {
                n = 3 + Std.random(2);
                for (i in 0...n) {
                    eName = "mushroomSpike";
                    e = null;
                    assetsGameElements = Assets.gameElements;
                    if (eName == null || 0 < 0 || !assetsGameElements.groups.exists(eName) || (assetsGameElements.groups.get(eName) : LibGroup).frames.length <= 0) {
                        throw "Unknown group " + eName;
                    }
                    if (eName == null) {
                        var99 = assetsGameElements.currentGroup;
                    } else {
                        var99 = assetsGameElements.groups.get(eName);
                    }
                    eFrame = (null == null ? Std.random : null)(var99.frames.length);
                    if (Main.ME != null && Main.ME.options.noBlood == false) {
                        var111 = false;
                    } else {
                        assetsGameElements2 = Assets.gameElements;
                        var108 = eName + "_noblood";
                        if (var108 != null && eFrame >= 0 && assetsGameElements2.groups.exists(var108)) {
                            get2 = assetsGameElements2.groups.get(var108);
                            var111 = eFrame < get2.frames.length && get2.frames[eFrame] != null;
                        } else {
                            var111 = false;
                        }
                    }
                    if (var111) {
                        var41 = eFrame;
                        if (var41 == null) {
                            var41 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName + "_noblood", var41, null);
                        if (null != null) {
                            null.addChild(e);
                        }
                        ePivot = e.pivot;
                        ePivot.centerFactorX = 0.0;
                        ePivot.centerFactorY = 0.0;
                        ePivot.usingFactor = true;
                        ePivot.isUndefined = false;
                        if (null != null) {
                            e.smooth = null;
                        }
                    } else {
                        var125 = eFrame;
                        if (var125 == null) {
                            var125 = 0;
                        }
                        e = new HSprite(Assets.gameElements, eName, var125, null);
                        if (null != null) {
                            null.addChild(e);
                        }
                        ePivot2 = e.pivot;
                        ePivot2.centerFactorX = 0.0;
                        ePivot2.centerFactorY = 0.0;
                        ePivot2.usingFactor = true;
                        ePivot2.isUndefined = false;
                        if (null != null) {
                            e.smooth = null;
                        }
                    }
                    ePivot3 = e.pivot;
                    ePivot3.centerFactorX = 0.05;
                    ePivot3.centerFactorY = 0.5;
                    ePivot3.usingFactor = true;
                    ePivot3.isUndefined = false;
                    var143 = this;
                    var144 = var143._level;
                    var143._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT);
                    e.posChanged = true;
                    e.x = (tcx + 0.2 + 0.6 * i / n) * 24.0;
                    var155 = this;
                    tcy3 = var155.tcy;
                    var160 = (var155.tcy + 1) * 24;
                    e.posChanged = true;
                    e.y = var160;
                    var165 = Math.random() * 0.2;
                    var172 = Std.random(2) * 2 - 1;
                    e.posChanged = true;
                    e.rotation = -1.57 + var165 * var172;
                    s = 0.5 + Math.random() * 0.5;
                    var181 = s * 1.5;
                    e.posChanged = true;
                    e.scaleX = var181;
                    e.posChanged = true;
                    e.scaleY = var181;
                    this.spikes.push(cast { e: e, s: s, t: -0.2 + Math.random() * 0.2 });
                }
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        a.addTag(9);
        if (this._team == null) {
            e1 = null;
        } else {
            var var198: tool.Team = this._team;
            e1 = var198.opponentsIterator.reset(var198);
        }
        while (e1.hasNext()) {
            e2 = e1.next();
            if (e2.cx >= this.left && this.right >= e2.cx) {
                if (e2.cy != this.tcy && !(e2.cy == this.tcy - 1 && e2.yr >= 0.33)) {
                    continue;
                }
                tool.atk.AttackUtils.hit(a, e2);
            }
        }
        atk.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public override function postUpdate(): Void {
        var eE: HSprite;
        var scaleX2: Float;
        var var38: Float;
        var eE2: HSprite;
        var scaleY2: Float;
        var var48: Float;
        var eE3: HSprite;
        var scaleX3: Float;
        var var62: Float;
        var eE4: HSprite;
        var scaleY3: Float;
        var var74: Float;
        var eE5: HSprite;
        var scaleX4: Float;
        var var86: Float;
        var eE6: HSprite;
        var scaleY4: Float;
        var var96: Float;
        var eE7: HSprite;
        var r: Float;
        var var112: Float;
        super.postUpdate();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                eE = e.e;
                eE.posChanged = true;
                scaleX2 = eE.scaleX;
                var38 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var38;
                eE2 = e.e;
                eE2.posChanged = true;
                scaleY2 = eE2.scaleY;
                var48 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var48;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    eE3 = e.e;
                    eE3.posChanged = true;
                    scaleX3 = eE3.scaleX;
                    var62 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var62 * 0.1;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    scaleY3 = eE4.scaleY;
                    var74 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var74 * 0.1;
                } else {
                    eE5 = e.e;
                    eE5.posChanged = true;
                    scaleX4 = eE5.scaleX;
                    var86 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var86;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    scaleY4 = eE6.scaleY;
                    var96 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var96;
                    if (e.e.scaleY <= 0.05) {
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.spikes.remove(e);
                    }
                }
            }
        }
        if (super.hasSkillCharging()) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var112 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (var112 < 0.0 ? 0.0 : (var112 > 1.0 ? 1.0 : var112));
            }
            this.skewTimer += super.get_tmod() * (0.1 + 0.3 * r);
            var spr2: HSprite = this.spr;
            var var133: Float = 1.0 + (0.1 - 0.05 * r) * Math.sin(this.skewTimer);
            spr2.posChanged = true;
            spr2.scaleX = var133;
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.scaleY = 1.0 / this.spr.scaleX;
        }
        if (this.squash > 0.0) {
            this.skewTimer += super.get_tmod() * 0.5;
            var spr4: HSprite = this.spr;
            var var156: Float = 1.0 + this.squash * 0.5 * Math.sin(this.skewTimer);
            spr4.posChanged = true;
            spr4.scaleX = var156;
            var spr5: HSprite = this.spr;
            spr5.posChanged = true;
            spr5.scaleY = 1.0 / this.spr.scaleX;
            this.squash *= Math.pow(0.96, super.get_tmod());
            if (this.squash <= 0.03) {
                this.squash = 0.0;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spiker.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Spiker.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var left2: Int = this.left;
        if (left2 >= 0 && left2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = left2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), left2);
            @:privateAccess out4.pos += 4;
        }
        var right2: Int = this.right;
        if (right2 >= 0 && right2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = right2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), right2);
            @:privateAccess out7.pos += 4;
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = tcy2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), tcy2);
            @:privateAccess out10.pos += 4;
        }
        __ctx.addKnownRef(this.spikePt);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("left");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("right");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("spikePt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Spiker.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.left = var14;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var23: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var25: Int = input3.get(inPos3);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.right = var25;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var34: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var36: Int = input4.get(inPos4);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var36;
        this.spikePt = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
    }
}
