// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.MLib;
import libs.Rand;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_13044 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Fugitive);
}

class Fugitive extends en.Mob {
    public static var __eclids: Array<Int> = [57687, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Fugitive);

    public var charged: Bool;
    public var destX: Int;
    public var friend: en.mob.Fugitive;
    public var sprYOffset: Float;
    public var chargeHit: tool.Area;
    public var chargeInfo: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var chargeFx: HSprite;
    public var lastHiddenSprY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.lastHiddenSprY = 0.0;
        super(lvl, x, y, "Fugitive", dmgTier, lifeTier);
        this.hei = 21.6;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Fugitive {
        var e: en.mob.Fugitive = new en.mob.Fugitive(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        var cx2: Int;
        var var14: LevelMap;
        var cx3: Int;
        var groundY: Int;
        var friend2: en.mob.Fugitive;
        var friendCx: Int;
        var var16: LevelMap;
        var friendCx2: Int;
        var groundY2: Int;
        super.init();
        if (this.friend != null) {
            return;
        }
        for (other in (cast pr.Level.inlineL41(this._level.entitiesByClass, 57687) : Array<en.mob.Fugitive>)) {
            if (other != this && other.cx == this.cx && other.cy == this.cy) {
                this.friend = other;
                other.friend = this;
                if (!this.setAmbush()) {
                    cx2 = this.cx;
                    if (this._level == null) {
                        var14 = null;
                    } else {
                        var14 = this._level.map;
                    }
                    cx3 = this.cx;
                    groundY = var14.getGroundY(cx3, this.cy);
                    super.setPosCase(cx2, var14.platformGrid[cx3 + groundY * var14.wid].walkY, null, null);
                    friend2 = this.friend;
                    friendCx = this.friend.cx;
                    if (this._level == null) {
                        var16 = null;
                    } else {
                        var16 = this._level.map;
                    }
                    friendCx2 = this.friend.cx;
                    groundY2 = var16.getGroundY(friendCx2, this.friend.cy);
                    friend2.setPosCase(friendCx, var16.platformGrid[friendCx2 + groundY2 * var16.wid].walkY, null, null);
                }
                break;
            }
        }
    }

    public function setAmbush(): Bool {
        var var3: LevelMap;
        var var20: { var cx: Int; var cy: Int; var walkY: Int; };
        var var7: LevelMap;
        var item2: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
        var var33: Bool;
        var item3: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
        var var145: LevelMap;
        var aCx: Int;
        var var151: Int;
        var var203: Bool;
        var var37: LevelMap;
        var bCx: Int;
        var var211: Int;
        var var267: Bool;
        var item4: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
        var var300: Int;
        var var306: Bool;
        var item5: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
        var var330: LevelMap;
        var var335: Int;
        var var339: Int;
        var var414: Bool;
        var var416: Bool;
        var var420: LevelMap;
        var var425: Int;
        var var429: Int;
        var var504: Bool;
        var var505: Bool;
        var var509: Bool;
        var var512: LevelMap;
        var var517: Int;
        var var521: Int;
        var var596: Bool;
        var var597: Bool;
        var var601: Bool;
        var var604: LevelMap;
        var var609: Int;
        var var613: Int;
        var var688: Bool;
        var var689: Bool;
        var var693: Bool;
        var item6: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
        var var722: Int;
        var var725: tool.DecisionHelper.DecisionElement;
        var item7: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
        var var753: Int;
        var var756: tool.DecisionHelper.DecisionElement;
        var var781: Int;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var cx2: Int = this.cx;
        var groundY: Int = var3.getGroundY(cx2, this.cy);
        var pf: Platform = var3.platformGrid[cx2 + groundY * var3.wid];
        var left: Int = pf.left;
        var right: Int = pf.left + pf.wid - 1;
        var var71: Array<{ var cx: Int; var cy: Int; var walkY: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var walkY: Int; }>);
        for (i in left...right) {
            var20 = cast {};
            var20.cx = i;
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            var20.cy = var7.getCeilY(i, pf.walkY, null, null);
            var20.walkY = pf.walkY;
            var71.push(var20);
        }
        var points: Array<{ var cx: Int; var cy: Int; var walkY: Int; }> = var71;
        var pairs: Array<{ var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; }> = ([] : Array<{ var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; }>);
        for (pt1 in points) {
            for (pt2 in points) {
                if (pt1.cx != pt2.cx) {
                    pairs.push({ a: pt1, b: pt2 });
                }
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pairs : Array<Dynamic>));
        var rseed: Rand = new Rand(this.cx + this.cy * 1000);
        var dhElementsCount: Int = dh.elementsCount;
        for (var99 in 0...dhElementsCount) {
            if (!dh.all[var99].out) {
                item2 = dh.all[var99].item;
                var33 = item2.a.walkY - item2.a.cy <= 3 || item2.b.walkY - item2.b.cy <= 3;
            } else {
                var33 = false;
            }
            if (var33) {
                dh.all[var99].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var130 in 0...dhElementsCount2) {
            if (!dh.all[var130].out) {
                item3 = dh.all[var130].item;
                if (this._level == null) {
                    var145 = null;
                } else {
                    var145 = this._level.map;
                }
                aCx = item3.a.cx;
                var151 = item3.a.cy - 1;
                if (aCx >= 0 && aCx < var145.wid && var151 >= 0 && var151 < var145.hei) {
                    if (aCx >= 0 && aCx < var145.wid && var151 >= 0 && var151 < var145.hei) {
                        if (var145.collisions[aCx + var151 * var145.wid] & 8 != 0) {
                            if (aCx < 0 || aCx >= var145.wid || var151 + 1 < 0 || var151 + 1 >= var145.hei || var145.collisions[aCx + (var151 + 1) * var145.wid] & 1 != 0) {
                                var203 = aCx >= 0 && aCx < var145.wid && var151 - 1 >= 0 && var151 - 1 < var145.hei && var145.collisions[aCx + (var151 - 1) * var145.wid] & 512 != 0;
                            } else {
                                var203 = true;
                            }
                        } else {
                            var203 = false;
                        }
                    } else {
                        var203 = false;
                    }
                } else {
                    var203 = false;
                }
                if (!var203) {
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    bCx = item3.b.cx;
                    var211 = item3.b.cy - 1;
                    if (bCx >= 0 && bCx < var37.wid && var211 >= 0 && var211 < var37.hei) {
                        if (bCx >= 0 && bCx < var37.wid && var211 >= 0 && var211 < var37.hei) {
                            if (var37.collisions[bCx + var211 * var37.wid] & 8 != 0) {
                                if (bCx < 0 || bCx >= var37.wid || var211 + 1 < 0 || var211 + 1 >= var37.hei || var37.collisions[bCx + (var211 + 1) * var37.wid] & 1 != 0) {
                                    var267 = bCx >= 0 && bCx < var37.wid && var211 - 1 >= 0 && var211 - 1 < var37.hei && var37.collisions[bCx + (var211 - 1) * var37.wid] & 512 != 0;
                                } else {
                                    var267 = true;
                                }
                            } else {
                                var267 = false;
                            }
                        } else {
                            var267 = false;
                        }
                    } else {
                        var267 = false;
                    }
                } else {
                    var267 = true;
                }
            } else {
                var267 = false;
            }
            if (var267) {
                dh.all[var130].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var282 in 0...dhElementsCount3) {
            if (!dh.all[var282].out) {
                item4 = dh.all[var282].item;
                var300 = item4.a.cx - item4.b.cx;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var306 = (var300 < 0 ? -var300 : var300) > cast(this._infos.props.range, Float);
            } else {
                var306 = false;
            }
            if (var306) {
                dh.all[var282].out = true;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var315 in 0...dhElementsCount4) {
            if (!dh.all[var315].out) {
                item5 = dh.all[var315].item;
                if (this._level == null) {
                    var330 = null;
                } else {
                    var330 = this._level.map;
                }
                var335 = item5.a.cx - 1;
                var339 = item5.a.cy - 1;
                if (var335 >= 0 && var335 < var330.wid && var339 >= 0 && var339 < var330.hei) {
                    if (var335 < 0 || var335 >= var330.wid || var339 < 0 || var339 >= var330.hei || var330.collisions[var335 + var339 * var330.wid] & 225 == 1) {
                        if (var335 >= 0 && var335 < var330.wid && var339 >= 0 && var339 < var330.hei) {
                            if (var330.collisions[var335 + var339 * var330.wid] & 8 != 0) {
                                if (var335 < 0 || var335 >= var330.wid || var339 + 1 < 0 || var339 + 1 >= var330.hei || var330.collisions[var335 + (var339 + 1) * var330.wid] & 1 != 0) {
                                    var414 = var335 >= 0 && var335 < var330.wid && var339 - 1 >= 0 && var339 - 1 < var330.hei && var330.collisions[var335 + (var339 - 1) * var330.wid] & 512 != 0;
                                } else {
                                    var414 = true;
                                }
                            } else {
                                var414 = false;
                            }
                        } else {
                            var414 = false;
                        }
                        var416 = !var414;
                    } else {
                        var416 = false;
                    }
                } else {
                    var416 = false;
                }
                if (var416) {
                    if (this._level == null) {
                        var420 = null;
                    } else {
                        var420 = this._level.map;
                    }
                    var425 = item5.a.cx + 1;
                    var429 = item5.a.cy - 1;
                    if (var425 >= 0 && var425 < var420.wid && var429 >= 0 && var429 < var420.hei) {
                        if (var425 < 0 || var425 >= var420.wid || var429 < 0 || var429 >= var420.hei || var420.collisions[var425 + var429 * var420.wid] & 225 == 1) {
                            if (var425 >= 0 && var425 < var420.wid && var429 >= 0 && var429 < var420.hei) {
                                if (var420.collisions[var425 + var429 * var420.wid] & 8 != 0) {
                                    if (var425 < 0 || var425 >= var420.wid || var429 + 1 < 0 || var429 + 1 >= var420.hei || var420.collisions[var425 + (var429 + 1) * var420.wid] & 1 != 0) {
                                        var504 = var425 >= 0 && var425 < var420.wid && var429 - 1 >= 0 && var429 - 1 < var420.hei && var420.collisions[var425 + (var429 - 1) * var420.wid] & 512 != 0;
                                    } else {
                                        var504 = true;
                                    }
                                } else {
                                    var504 = false;
                                }
                            } else {
                                var504 = false;
                            }
                            var505 = !var504;
                        } else {
                            var505 = false;
                        }
                    } else {
                        var505 = false;
                    }
                    var509 = !var505;
                } else {
                    var509 = true;
                }
                if (!var509) {
                    if (this._level == null) {
                        var512 = null;
                    } else {
                        var512 = this._level.map;
                    }
                    var517 = item5.b.cx - 1;
                    var521 = item5.b.cy - 1;
                    if (var517 >= 0 && var517 < var512.wid && var521 >= 0 && var521 < var512.hei) {
                        if (var517 < 0 || var517 >= var512.wid || var521 < 0 || var521 >= var512.hei || var512.collisions[var517 + var521 * var512.wid] & 225 == 1) {
                            if (var517 >= 0 && var517 < var512.wid && var521 >= 0 && var521 < var512.hei) {
                                if (var512.collisions[var517 + var521 * var512.wid] & 8 != 0) {
                                    if (var517 < 0 || var517 >= var512.wid || var521 + 1 < 0 || var521 + 1 >= var512.hei || var512.collisions[var517 + (var521 + 1) * var512.wid] & 1 != 0) {
                                        var596 = var517 >= 0 && var517 < var512.wid && var521 - 1 >= 0 && var521 - 1 < var512.hei && var512.collisions[var517 + (var521 - 1) * var512.wid] & 512 != 0;
                                    } else {
                                        var596 = true;
                                    }
                                } else {
                                    var596 = false;
                                }
                            } else {
                                var596 = false;
                            }
                            var597 = !var596;
                        } else {
                            var597 = false;
                        }
                    } else {
                        var597 = false;
                    }
                    var601 = !var597;
                } else {
                    var601 = true;
                }
                if (!var601) {
                    if (this._level == null) {
                        var604 = null;
                    } else {
                        var604 = this._level.map;
                    }
                    var609 = item5.b.cx + 1;
                    var613 = item5.b.cy - 1;
                    if (var609 >= 0 && var609 < var604.wid && var613 >= 0 && var613 < var604.hei) {
                        if (var609 < 0 || var609 >= var604.wid || var613 < 0 || var613 >= var604.hei || var604.collisions[var609 + var613 * var604.wid] & 225 == 1) {
                            if (var609 >= 0 && var609 < var604.wid && var613 >= 0 && var613 < var604.hei) {
                                if (var604.collisions[var609 + var613 * var604.wid] & 8 != 0) {
                                    if (var609 < 0 || var609 >= var604.wid || var613 + 1 < 0 || var613 + 1 >= var604.hei || var604.collisions[var609 + (var613 + 1) * var604.wid] & 1 != 0) {
                                        var688 = var609 >= 0 && var609 < var604.wid && var613 - 1 >= 0 && var613 - 1 < var604.hei && var604.collisions[var609 + (var613 - 1) * var604.wid] & 512 != 0;
                                    } else {
                                        var688 = true;
                                    }
                                } else {
                                    var688 = false;
                                }
                            } else {
                                var688 = false;
                            }
                            var689 = !var688;
                        } else {
                            var689 = false;
                        }
                    } else {
                        var689 = false;
                    }
                    var693 = !var689;
                } else {
                    var693 = true;
                }
            } else {
                var693 = false;
            }
            if (var693) {
                dh.all[var315].out = true;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var704 in 0...dhElementsCount5) {
            if (!dh.all[var704].out) {
                item6 = dh.all[var704].item;
                var722 = item6.a.cx - item6.b.cx;
                var725 = dh.all[var704];
                var725.score += (var722 < 0 ? -var722 : var722);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var735 in 0...dhElementsCount6) {
            if (!dh.all[var735].out) {
                item7 = dh.all[var735].item;
                var753 = item7.a.cy - item7.b.cy;
                var756 = dh.all[var735];
                var756.score += -(var753 < 0 ? -var753 : var753);
            }
        }
        var positions: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; } = dh.getBest();
        if (positions != null && positions.a.cx != positions.b.cx) {
            super.setPosCase(positions.a.cx, positions.a.cy, null, null);
            var var780: Float = positions.b.cx - positions.a.cx;
            var781 = (var780 > 0.0 ? 1 : (var780 < 0.0 ? -1 : 0));
        } else {
            return false;
        }
        var var784: Int = (var781 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var784) {
            this.onDirChange(var784);
        }
        this.dir = var784;
        this.hasGravity = false;
        this.sprYOffset = 60.0;
        super.setAffectS(63, 99999.0, 0.0, null);
        this.friend.setPosCase(positions.b.cx, positions.b.cy, null, null);
        var friend2: en.mob.Fugitive = this.friend;
        var var802: Int = (-this.dir >= 0 ? 1 : -1);
        if (friend2.onDirChange != null && friend2.dir != var802) {
            friend2.onDirChange(var802);
        }
        friend2.dir = var802;
        var friend3: en.mob.Fugitive = this.friend;
        friend3.hasGravity = false;
        friend3.sprYOffset = 60.0;
        friend3.setAffectS(63, 99999.0, 0.0, null);
        return true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Fugitive.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Fugitive0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("hide", 15, null, () -> !this.hasGravity, true, null);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("chargeLoad", "charge", "chargeLoadCharge", 1.5, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("hide", "fall", "hideFall", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk", "idleLoadAtk", null, null, null);
        var var120: Float = Math.random() * 0.10000000000000009;
        this.sprScaleX = this.sprScaleY = 1.0 + var120;
        var var122: Null<Int> = 0;
        var var124: Null<Float> = 0.5;
        var var126: Null<Float> = 0.5;
        if (var126 == null) {
            var126 = 0.0;
        }
        if (var124 == null) {
            var124 = 0.0;
        }
        if (var122 == null) {
            var122 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxFugitiveCharge", var122, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var124, Float);
        pivot2.centerFactorY = cast(var126, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.chargeFx = hSprite;
        this.chargeFx.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.chargeFx, Const.DP_ROOM_MAIN_FX);
        this.chargeFx.set_visible(false);
        var chargeFx2: HSprite = this.chargeFx;
        var var148: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        chargeFx2.posChanged = true;
        chargeFx2.scaleX = var148;
        chargeFx2.posChanged = true;
        chargeFx2.scaleY = var148;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var var26: Int = (cast(inf.props.range, Int) : Int) * 24;
        var var28: Float = cast(inf.props.height, Float) * 24.0;
        this.chargeHit = new tool.Area(var26, var28);
        this.chargeHit.setRelativePos(this, cast(inf.props.range, Int) * 0.5 * 24.0, 0.0);
        this.charged = false;
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.canUse = () -> !this.charged;
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        this.charged = true;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = (__anon_27954).bind(__ClosureCtx_13044.Ctx(inf, atk, this));
        atk.dynOnInterrupt = (_arg) -> this.onChargeEnd();
        this.chargeInfo = inf;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("thrust");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 1.0, null, null, null);
        atk1.canUse = () -> !this.cd.fastCheck.exists(134217728);
        atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        this._level.fx.playEnmAnim("fxFugitiveAtk/fxFugitiveAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
    }

    public function onChargeEnd(): Void {
        this.spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.delayer.cancelEverything();
        if (this.chargeFx != null) {
            var chargeFx2: HSprite = this.chargeFx;
            if (chargeFx2 != null && chargeFx2.parent != null) {
                chargeFx2.parent.removeChild(chargeFx2);
            }
            this.chargeFx = null;
        }
    }

    public override function behaviourAi(): Void {
        if (!this.cd.fastCheck.exists(134217728)) {
            super.behaviourAi();
        }
    }

    public override function fixedUpdate(): Void {
        var var50: Bool;
        var e: tool.Team.TeamIterator;
        var var55: tool.Team;
        var e1: Entity;
        var chargeHit2: tool.Area;
        var var70: Float;
        var relativeTo2: Entity;
        var var98: Float;
        var relativeTo3: Entity;
        var var27: Bool;
        var var129: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var31: Bool;
        var var186: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var67: Bool;
        var var248: Float;
        var relativeTo8: Entity;
        var var274: Float;
        var relativeTo9: Entity;
        var var299: Bool;
        var var301: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var354: Bool;
        var var356: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var414: Float;
        var relativeTo14: Entity;
        var var430: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var472: Float;
        var var482: Float;
        var var510: Float;
        var relativeTo17: Entity;
        var var540: Float;
        var relativeTo18: Entity;
        var var568: Bool;
        var var571: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var626: Bool;
        var var629: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var cd2: tool.Cooldown;
        var var691: Int;
        var cdBaseFps: Float;
        var var695: Bool;
        var var700: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var716: Bool;
        var a: tool.atk.AttackData;
        super.fixedUpdate();
        if (this.hasGravity) {
            this.hei = 48.0;
        }
        if (this.cd.fastCheck.exists(134217728)) {
            if (!super.isUnconscious() && !super.moveBlocked() && this.dir <= 0) {
                var50 = this.cx <= this.destX;
            } else {
                var50 = this.cx >= this.destX;
            }
            if (var50) {
                this.onChargeEnd();
                return;
            }
            this._level.fx.tailLine(this, 15902208, 0.7, 3.0, null);
            if (this._team == null) {
                e = null;
            } else {
                var55 = this._team;
                e = var55.opponentsIterator.reset(var55);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed && this.chargeFx != null && this.chargeFx.visible) {
                    chargeHit2 = this.chargeHit;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (chargeHit2.isCircle) {
                                if (chargeHit2.relativeTo == null) {
                                    var70 = chargeHit2.x;
                                } else {
                                    relativeTo2 = chargeHit2.relativeTo;
                                    var70 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                if (var70 >= (e1.cx + e1.xr) * 24.0 - e1.radius - chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (chargeHit2.relativeTo == null) {
                                        var98 = chargeHit2.x;
                                    } else {
                                        relativeTo3 = chargeHit2.relativeTo;
                                        var98 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                    }
                                    var27 = var98 < (e1.cx + e1.xr) * 24.0 + e1.radius + chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var27 = false;
                                }
                                if (var27) {
                                    if (chargeHit2.relativeTo == null) {
                                        var129 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo4 = chargeHit2.relativeTo;
                                            var129 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            relativeTo5 = chargeHit2.relativeTo;
                                            var129 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var31 = var129 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var31 = false;
                                }
                                if (var31) {
                                    if (chargeHit2.relativeTo == null) {
                                        var186 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo6 = chargeHit2.relativeTo;
                                            var186 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            relativeTo7 = chargeHit2.relativeTo;
                                            var186 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var67 = var186 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + chargeHit2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var67 = false;
                                }
                            } else {
                                if (chargeHit2.relativeTo == null) {
                                    var248 = chargeHit2.x;
                                } else {
                                    relativeTo8 = chargeHit2.relativeTo;
                                    var248 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                if (var248 >= (e1.cx + e1.xr) * 24.0 - e1.radius - chargeHit2.widPx * 0.5) {
                                    if (chargeHit2.relativeTo == null) {
                                        var274 = chargeHit2.x;
                                    } else {
                                        relativeTo9 = chargeHit2.relativeTo;
                                        var274 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                    }
                                    var299 = var274 < (e1.cx + e1.xr) * 24.0 + e1.radius + chargeHit2.widPx * 0.5;
                                } else {
                                    var299 = false;
                                }
                                if (var299) {
                                    if (chargeHit2.relativeTo == null) {
                                        var301 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo10 = chargeHit2.relativeTo;
                                            var301 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            relativeTo11 = chargeHit2.relativeTo;
                                            var301 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var354 = var301 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - chargeHit2.heiPx * 0.5;
                                } else {
                                    var354 = false;
                                }
                                if (var354) {
                                    if (chargeHit2.relativeTo == null) {
                                        var356 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = chargeHit2.relativeTo;
                                            var356 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            relativeTo13 = chargeHit2.relativeTo;
                                            var356 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var67 = var356 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + chargeHit2.heiPx * 0.5;
                                } else {
                                    var67 = false;
                                }
                            }
                        } else {
                            if (chargeHit2.isCircle) {
                                if (chargeHit2.relativeTo == null) {
                                    var414 = chargeHit2.x;
                                } else {
                                    relativeTo14 = chargeHit2.relativeTo;
                                    var414 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                if (chargeHit2.relativeTo == null) {
                                    var430 = chargeHit2.y;
                                } else {
                                    if (chargeHit2.relativeTo.affects[0].length > 0) {
                                        relativeTo15 = chargeHit2.relativeTo;
                                        var430 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                    } else {
                                        relativeTo16 = chargeHit2.relativeTo;
                                        var430 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + chargeHit2.y;
                                    }
                                }
                                var472 = (e1.cx + e1.xr) * 24.0;
                                var482 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var67 = (var414 - var472) * (var414 - var472) + (var430 - var482) * (var430 - var482) <= (chargeHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (chargeHit2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (chargeHit2.relativeTo == null) {
                                    var510 = chargeHit2.x;
                                } else {
                                    relativeTo17 = chargeHit2.relativeTo;
                                    var510 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                }
                                if ((e1.cx + e1.xr) * 24.0 >= var510 - chargeHit2.widPx * 0.5 - e1.radius * 0.75) {
                                    if (chargeHit2.relativeTo == null) {
                                        var540 = chargeHit2.x;
                                    } else {
                                        relativeTo18 = chargeHit2.relativeTo;
                                        var540 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + chargeHit2.x * chargeHit2.relativeTo.dir;
                                    }
                                    var568 = (e1.cx + e1.xr) * 24.0 < var540 + chargeHit2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var568 = false;
                                }
                                if (var568) {
                                    if (chargeHit2.relativeTo == null) {
                                        var571 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = chargeHit2.relativeTo;
                                            var571 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            relativeTo20 = chargeHit2.relativeTo;
                                            var571 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var626 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var571 - chargeHit2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var626 = false;
                                }
                                if (var626) {
                                    if (chargeHit2.relativeTo == null) {
                                        var629 = chargeHit2.y;
                                    } else {
                                        if (chargeHit2.relativeTo.affects[0].length > 0) {
                                            relativeTo21 = chargeHit2.relativeTo;
                                            var629 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - chargeHit2.relativeTo.hei * 0.5 + chargeHit2.y;
                                        } else {
                                            relativeTo22 = chargeHit2.relativeTo;
                                            var629 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + chargeHit2.y;
                                        }
                                    }
                                    var67 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var629 + chargeHit2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var67 = false;
                                }
                            }
                        }
                    } else {
                        var67 = false;
                    }
                } else {
                    var67 = false;
                }
                if (var67) {
                    cd2 = this.cd;
                    var691 = 1958739968 | (e1.__uid & 2097151);
                    cdBaseFps = this.cd.baseFps;
                    if (cd2.fastCheck.exists(var691)) {
                        var695 = true;
                    } else {
                        var700 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(var691);
                        if (get2 == null || var700 >= get2.frames || !false) {
                            if (var700 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var700;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(var691, var700);
                                    cd2.fastCheck.set(var691, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var695 = false;
                    }
                    var716 = !var695;
                } else {
                    var716 = false;
                }
                if (var716 && !super.moveBlocked()) {
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, this.chargeInfo.power, null, e1);
                    if (a.isSuccess()) {
                        this.onChargeEnd();
                        e1.bump(this.dir * 0.6, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            this.onChargeEnd();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var6: Float;
        var chargeFx2: HSprite;
        var var68: Int;
        var var17: Bool;
        var var90: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (!this.cd.fastCheck.exists(134217728)) {
            var6 = (this.aTarget != null ? 1.8 : 1.0);
            this.spr.get_anim().setStateAnimSpeed("walk", var6);
            if (this.chargeFx != null && this.chargeFx.visible) {
                chargeFx2 = this.chargeFx;
                if (chargeFx2 != null && chargeFx2.parent != null) {
                    chargeFx2.parent.removeChild(chargeFx2);
                }
                this.chargeFx = null;
            }
        }
        if (this.chargeFx != null && this.chargeFx.visible) {
            var chargeFx3: HSprite = this.chargeFx;
            chargeFx3.posChanged = true;
            var6 = this.sprScaleX * this.dir;
            chargeFx3.scaleX = var6;
            var chargeFx4: HSprite = this.chargeFx;
            chargeFx4.posChanged = true;
            if (this.spr != null) {
                var6 = this.spr.x;
            } else {
                var6 = (this.cx + this.xr) * 24.0;
            }
            chargeFx4.x = var6;
            var chargeFx5: HSprite = this.chargeFx;
            chargeFx5.posChanged = true;
            if (this.spr != null) {
                var6 = this.spr.y;
            } else {
                var6 = (this.cy + this.yr) * 24.0;
            }
            chargeFx5.y = var6;
        }
        var6 = this.sprYOffset;
        if (var6 > 0.0) {
            if (this.spr != null) {
                var6 = this.spr.y;
            } else {
                var6 = (this.cy + this.yr) * 24.0;
            }
            var delta: Float = var6 - (this.lastHiddenSprY - this.sprYOffset);
            if (this.hasGravity) {
                var68 = Math.round(Math.max(0.0, this.sprYOffset - delta));
                this.sprYOffset = var68;
            }
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.y = this.spr.y + this.sprYOffset;
            this.lastHiddenSprY = this.spr.y;
        }
        if (this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var6 = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1688207360)) {
                var17 = true;
            } else {
                var90 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1688207360);
                if (get2 == null || var90 >= get2.frames || !false) {
                    if (var90 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var90;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1688207360, var90);
                            cd2.fastCheck.set(1688207360, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
        } else {
            var17 = false;
        }
        if (var17) {
            tool.OnionSkin.fromEntity(this, null, 15902208, 0.1);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.chargeFx != null) {
            var chargeFx2: HSprite = this.chargeFx;
            if (chargeFx2 != null && chargeFx2.parent != null) {
                chargeFx2.parent.removeChild(chargeFx2);
            }
            this.chargeFx = null;
        }
    }

    public override function canUseAggressiveTeleport(): Bool {
        if (!this.cd.fastCheck.exists(134217728) && this.hasGravity) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function getMoveSpeedMul(): Float {
        var var2: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.cd != null && this.cd.fastCheck.exists(134217728)) {
            if (this.chargeInfo != null) {
                var2 = this.chargeInfo.props.speed;
            } else {
                var2 = cast 1;
            }
        } else {
            var2 = (this.aTarget != null ? 1.8 : 1.0);
        }
        return moveSpeedMul * cast(var2, Float);
    }

    public override function inDetectArea(e: Entity): Bool {
        var x: Int;
        var var13: LevelMap;
        var var12: Bool;
        if (this.friend != null) {
            x = Std.int(this.cx + (this.friend.cx - this.cx) / 2.0);
        } else {
            x = this.cx;
        }
        if (!this.hasGravity && e.cx >= x - 2 && x + 2 >= e.cx && this.cy < e.cy) {
            var cy2: Int = this.cy;
            var var31: Int = e.cy - this.cy;
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            var12 = var31 <= var13.getGroundY(this.cx, cy2) - cy2;
        } else {
            var12 = false;
        }
        if (var12 && e.canBeDetected()) {
            this.dropDown();
            return true;
        }
        return super.inDetectArea(e);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (!this.charged && this.aTarget != null) {
            super.lookAt(this.aTarget);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.dropDown();
    }

    public function dropDown(): Void {
        var var9: Bool;
        this.hasGravity = true;
        this.hei = 48.0;
        if (this.friend != null) {
            var friend2: en.mob.Fugitive = this.friend;
            var9 = friend2.life > 0 && !friend2.destroyed;
        } else {
            var9 = false;
        }
        if (var9 && !this.friend.hasGravity) {
            this.friend.hasGravity = true;
            this.friend.hei = 48.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Fugitive.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Fugitive.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.charged ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var destX2: Int = this.destX;
        if (destX2 >= 0 && destX2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = destX2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), destX2);
            @:privateAccess out5.pos += 4;
        }
        __ctx.addKnownRef(this.friend);
        var sprYOffset2: Float = this.sprYOffset;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), sprYOffset2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, sprYOffset2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("charged");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("destX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("friend");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.Fugitive"));
        schema.fieldsNames.push("sprYOffset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Fugitive.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastHiddenSprY = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.charged = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.destX = var20;
        this.friend = (cast __ctx.getRef(en.mob.Fugitive, en.mob.Fugitive.__clid) : en.mob.Fugitive);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.sprYOffset = float;
    }

    public static function __anon_27954(inf: __ClosureCtx_13044): Void {
        var var51: Int;
        var cdInst: tool.Cooldown.CdInst;
        if ((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).get_pf() == null) {
            return;
        }
        var var5: ((Int, Int) -> Int) = ((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).dir > 0 ? MLib.min : MLib.max);
        var var47: Int = Std.int((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cx + cast((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).props.distance, Float) * (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).dir);
        var pf: Platform = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).get_pf();
        var var50: en.mob.Fugitive = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; });
        var dir2: Int = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).dir;
        if (dir2 == -1) {
            var51 = pf.left;
        } else {
            var51 = pf.left + pf.wid - 1;
        }
        var50.destX = var5(var47, var51);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cd;
        var var65: Float = Math.ffloor(99999.0 * (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
        if (get2 == null || var65 >= get2.frames || !false) {
            if (var65 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var65;
                } else {
                    cdInst = new tool.Cooldown.CdInst(134217728, var65);
                    cd2.fastCheck.set(134217728, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var loop2: AnimManager = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).execAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, __param, _): __param; }).playReleaseSfx(null, () -> (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(134217728), false, 0.0, null);
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).move.goto((switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).destX, (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).cy);
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).chargeFx.set_visible(true);
        (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).chargeFx.get_anim().play("fxFugitiveCharge", null, null).loop(null);
        var anim: AnimManager = (switch (inf) { case __ClosureCtx_13044.Ctx(_, _, __param): __param; }).chargeFx.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.5;
        }
    }, cast((switch (inf) { case __ClosureCtx_13044.Ctx(__param, _, _): __param; }).props.delay, Float));
    }
}
