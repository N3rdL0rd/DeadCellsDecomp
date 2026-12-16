// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.hud.HeartCounter;

class Heart extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, big: Bool = false): en.loot.Heart {
        var e: en.loot.Heart = new en.loot.Heart(lvl, x, y, big);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [35536, 35645, 38538];

    public var big: Bool;
    public var forbiddenFx: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, big: Bool = false) {
        var cdInst: tool.Cooldown.CdInst;
        this.big = false;
        super(lvl, x, y);
        this.big = big;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(371195904);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var var33: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(371195904);
        if (get3 == null || !(var33 < get3.frames) || !false) {
            if (var33 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(371195904, var33);
                    cd3.fastCheck.set(371195904, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        this.pickDist = 1.3;
        this.tailColor = 16749082;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        this.radius = 6.0;
        this.hei = 6.0;
        this.dy = -0.1;
        this.gravity = 0.02;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.Heart);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "RichterHeart", null, null, null, null, null, null);
        var var11: Float = (this.big ? 1.25 : 0.75);
        this.sprScaleY = var11;
        this.sprScaleX = var11;
        super.setDepth(Const.DP_FOREGROUND);
        var spr2: h2d.Object<Dynamic> = this.spr;
        var hSprite: HSprite = new HSprite(Assets.fx, "forbidden", 0, null);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.forbiddenFx = hSprite;
        var forbiddenFxPivot: SpritePivot = this.forbiddenFx.pivot;
        forbiddenFxPivot.centerFactorX = 0.5;
        forbiddenFxPivot.centerFactorY = 0.5;
        forbiddenFxPivot.usingFactor = true;
        forbiddenFxPivot.isUndefined = false;
        var forbiddenFx2: HSprite = this.forbiddenFx;
        forbiddenFx2.posChanged = true;
        forbiddenFx2.scaleX = 0.8;
        forbiddenFx2.posChanged = true;
        forbiddenFx2.scaleY = 0.8;
        this.forbiddenFx.alpha = 0.8;
        this.forbiddenFx.set_visible(false);
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        this.pickUpFeedBack();
        h.onPickupLoot(this);
    }

    public override function pickUpFeedBack(isHero: Bool = true): Void {
        if (this.big) {
            var audioRecv1 = this._level.lAudio;
            var loader1: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv1.playEvent((cast loader1.loadCache("sfx/inter/purpleDLC_RichterMode_Heart_Big01.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        } else {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/purpleDLC_RichterMode_Heart.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function pickUpdate(): Void {
        var spr2: HSprite;
        var sprX: Float;
        var radius2: Float;
        var var85: Float;
        var var86: Float;
        var hXr: Float;
        var var87: Float;
        var hRadius: Float;
        var collideWithHero: Bool;
        var hActiveSkillsManager: tool.hero.HeroActiveSkillsManager;
        var rSkillManager: tool.hero.activeSkills.RichterActiveSkillsManager;
        var var27: Bool;
        var var26: LevelMap;
        var hCy: Int;
        var collisions2: Array<Int>;
        var wid2: Int;
        var var28: Int;
        var hCy2: Int;
        var sightCheckCase2: Bool;
        var var159: Bool;
        var var160: Float;
        var xr2: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var172: Float;
        var hei2: Float;
        var var179: Int;
        var hCx: Int;
        var hCx2: Float;
        var hXr2: Float;
        var var188: Int;
        var hCy3: Int;
        var hCy4: Float;
        var hYr: Float;
        var var193: Float;
        var hHei: Float;
        var var199: Int;
        var var200: Int;
        var var39: Int;
        var var40: Int;
        var var41: Int;
        var var202: LevelMap;
        var collisions3: Array<Int>;
        var wid3: Int;
        var var42: Int;
        var var221: Bool;
        var collisions4: Array<Int>;
        var wid5: Int;
        var var225: Int;
        var var30: LevelMap;
        var var240: Array<Int>;
        var var243: Int;
        var var245: Int;
        var var258: Array<Int>;
        var var260: Int;
        var var269: Bool;
        var var276: Array<Int>;
        var var278: Int;
        var var47: Bool;
        var var288: LevelMap;
        var var290: Int;
        var wid6: Int;
        var var293: Int;
        var var49: Bool;
        var var50: SpotFlags;
        var var300: Int;
        var var306: LevelMap;
        var wid7: Int;
        var var328: Bool;
        var wid8: Int;
        var var45: LevelMap;
        var var51: Bool;
        var var397: LevelMap;
        var var399: Int;
        var wid9: Int;
        var var402: Int;
        var var52: Bool;
        var var407: SpotFlags;
        var var411: Int;
        var var416: Bool;
        var var419: Int;
        var var420: Int;
        var var422: Int;
        var var424: Int;
        var var425: Bool;
        var var426: Int;
        var var427: Int;
        var var428: Int;
        var var429: Int;
        var var431: Int;
        var var435: Int;
        var var56: Int;
        var var57: Int;
        var var436: Bool;
        var var59: Int;
        var var439: LevelMap;
        var wid4: Int;
        var var458: Bool;
        var wid10: Int;
        var var472: LevelMap;
        var var65: Bool;
        var var526: LevelMap;
        var var528: Int;
        var wid11: Int;
        var var531: Int;
        var var67: Bool;
        var var536: SpotFlags;
        var var540: Int;
        var var546: Int;
        var var552: Int;
        var var555: LevelMap;
        var wid12: Int;
        var var577: Bool;
        var wid13: Int;
        var var591: LevelMap;
        var var646: Bool;
        var var648: LevelMap;
        var var650: Int;
        var wid14: Int;
        var var653: Int;
        var var656: Bool;
        var var659: SpotFlags;
        var var663: Int;
        var var669: Int;
        var var673: Int;
        var var674: Int;
        var var675: Int;
        var var676: Int;
        var var68: ((Int, Int) -> Bool);
        var var677: Bool;
        var var680: Int;
        var var681: Int;
        var var683: Int;
        var var685: Int;
        var var686: Bool;
        var var687: Int;
        var var688: Int;
        var var689: Int;
        var var690: Int;
        var var694: Int;
        var var698: Int;
        var var699: Int;
        var var700: Int;
        var var701: Bool;
        var var704: Int;
        var var708: Int;
        var var714: Int;
        var var718: Int;
        var forbiddenFx2: HSprite;
        var cd2: Cooldown;
        var var732: HUD;
        var cd3: Cooldown;
        var var734: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var exists2: Bool;
        var var737: Bool;
        var var742: Float;
        var var76: CdInst;
        var cdList2: Array<CdInst>;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var fastCheck4: haxe.ds.IntMap<Dynamic>;
        var cdList3: Array<CdInst>;
        var cdInst: CdInst;
        var var757: CdInst;
        var var80: hl.Ref<Int>;
        var var758: hl.Bytes;
        var var759: String;
        var var761: String;
        var var762: hl.Ref<Int>;
        var var763: hl.Bytes;
        var var769: Bool;
        var heartCounter2: HeartCounter;
        var entitiesByClass2: haxe.ds.IntMap<Dynamic> = this._level.entitiesByClass;
        var var6: Int = 60929;
        var var3: Dynamic = pr.Level.inlineL41(entitiesByClass2, var6);
        for (h in (cast var3 : Array<en.Hero>)) {
            spr2 = this.spr;
            sprX = this.spr.x;
            radius2 = this.radius;
            var85 = sprX + this.radius;
            var6 = h.cx;
            var86 = var6;
            hXr = h.xr;
            var87 = var86 + h.xr;
            hRadius = h.radius;
            collideWithHero = var85 >= var87 * 24.0 - h.radius && (h.cx + h.xr) * 24.0 + h.radius >= this.spr.x - this.radius && this.spr.y + this.radius >= (h.cy + h.yr) * 24.0 - h.hei * 0.5 - h.hei * 0.5 && this.spr.y - this.radius < (h.cy + h.yr) * 24.0 - h.hei * 0.5 + h.hei * 0.5;
            hActiveSkillsManager = h.activeSkillsManager;
            rSkillManager = (cast h.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
            if (collideWithHero) {
                if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                    var27 = false;
                } else {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    var6 = h.cx;
                    hCy = h.cy;
                    if (var6 >= 0 && var6 < var26.wid && hCy >= 0 && hCy < var26.hei) {
                        collisions2 = var26.collisions;
                        wid2 = var26.wid;
                        var28 = var6 + hCy * var26.wid;
                        var27 = collisions2[var28] & 1 != 0;
                    } else {
                        var27 = true;
                    }
                }
                if (var27) {
                    var6 = h.cx;
                    var6 -= 1;
                    hCy2 = h.cy;
                    sightCheckCase2 = super.sightCheckCase(var6, h.cy, false, null);
                    var159 = sightCheckCase2 || super.sightCheckCase(h.cx + 1, h.cy, false, null);
                } else {
                    var6 = this.cx;
                    var160 = var6;
                    xr2 = this.xr;
                    var6 = Std.int((var160 + this.xr) * 24.0 / 24.0);
                    cy2 = this.cy;
                    cy3 = this.cy;
                    yr2 = this.yr;
                    var172 = (cy3 + this.yr) * 24.0;
                    hei2 = this.hei;
                    var179 = Std.int((var172 - this.hei * 0.5) / 24.0);
                    hCx = h.cx;
                    hCx2 = h.cx;
                    hXr2 = h.xr;
                    var188 = Std.int((hCx2 + h.xr) * 24.0 / 24.0);
                    hCy3 = h.cy;
                    hCy4 = h.cy;
                    hYr = h.yr;
                    var193 = (hCy4 + h.yr) * 24.0;
                    hHei = h.hei;
                    var199 = Std.int((var193 - h.hei * 0.5) / 24.0);
                    if (null != null) {
                        var200 = var6;
                        var39 = var179;
                        var40 = var188;
                        var41 = var199;
                        if (this._level == null) {
                            var202 = null;
                        } else {
                            var202 = this._level.map;
                        }
                        if (var6 >= 0 && var6 < var202.wid && var179 >= 0 && var179 < var202.hei) {
                            if (var6 >= 0 && var6 < var202.wid && var179 >= 0 && var179 < var202.hei) {
                                collisions3 = var202.collisions;
                                wid3 = var202.wid;
                                var42 = var6 + var179 * var202.wid;
                                var221 = collisions3[var42] & 1 != 0;
                            } else {
                                var221 = true;
                            }
                            if (var221) {
                                collisions4 = var202.collisions;
                                wid5 = var202.wid;
                                var225 = var6 + var179 * var202.wid;
                                if (collisions4[var225] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = this._level.map;
                                        }
                                        if (var6 >= 0 && var6 < var30.wid && var179 >= 0 && var179 < var30.hei) {
                                            var240 = var30.collisions;
                                            var243 = var6 + var179 * var30.wid;
                                            var245 = var240[var243];
                                            if (var245 & 8 != 0) {
                                                if (var6 >= 0 && var6 < var30.wid && var179 + 1 >= 0 && var179 + 1 < var30.hei) {
                                                    var258 = var30.collisions;
                                                    var260 = var6 + (var179 + 1) * var30.wid;
                                                    var269 = var258[var260] & 1 != 0;
                                                } else {
                                                    var269 = true;
                                                }
                                                if (var269) {
                                                    if (var6 >= 0 && var6 < var30.wid && var179 - 1 >= 0 && var179 - 1 < var30.hei) {
                                                        var276 = var30.collisions;
                                                        var278 = var6 + (var179 - 1) * var30.wid;
                                                        var47 = var276[var278] & 512 != 0;
                                                    } else {
                                                        var47 = false;
                                                    }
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
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = this._level.map;
                                }
                                if (var6 >= 0 && var6 < var30.wid && var179 >= 0 && var179 < var30.hei) {
                                    var240 = var30.collisions;
                                    var243 = var6 + var179 * var30.wid;
                                    var245 = var240[var243];
                                    if (var245 & 8 != 0) {
                                        if (var6 >= 0 && var6 < var30.wid && var179 + 1 >= 0 && var179 + 1 < var30.hei) {
                                            var258 = var30.collisions;
                                            var260 = var6 + (var179 + 1) * var30.wid;
                                            var269 = var258[var260] & 1 != 0;
                                        } else {
                                            var269 = true;
                                        }
                                        if (var269) {
                                            if (var6 >= 0 && var6 < var30.wid && var179 - 1 >= 0 && var179 - 1 < var30.hei) {
                                                var276 = var30.collisions;
                                                var278 = var6 + (var179 - 1) * var30.wid;
                                                var47 = var276[var278] & 512 != 0;
                                            } else {
                                                var47 = false;
                                            }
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
                            if (this._level == null) {
                                var288 = null;
                            } else {
                                var288 = this._level.map;
                            }
                            var290 = cast(null, Int);
                            wid6 = var288.wid;
                            var293 = var6 + var179 * var288.wid;
                            if (var293 >= var288.fastSpots.length) {
                                var49 = false;
                            } else {
                                var50 = var288.fastSpots[var293];
                                if (var50 != null) {
                                    if (var290 > 31) {
                                        var300 = var50.high;
                                    } else {
                                        var300 = var50.low;
                                    }
                                    var49 = var300 & 1 << var290 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        if (var49) {
                            if (this._level == null) {
                                var306 = null;
                            } else {
                                var306 = this._level.map;
                            }
                            if (var188 >= 0 && var188 < var306.wid && var199 >= 0 && var199 < var306.hei) {
                                if (var188 >= 0 && var188 < var306.wid && var199 >= 0 && var199 < var306.hei) {
                                    wid7 = var306.wid;
                                    var328 = var306.collisions[var188 + var199 * var306.wid] & 1 != 0;
                                } else {
                                    var328 = true;
                                }
                                if (var328) {
                                    wid8 = var306.wid;
                                    if (var306.collisions[var188 + var199 * var306.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var45 = null;
                                            } else {
                                                var45 = this._level.map;
                                            }
                                            if (var188 >= 0 && var188 < var45.wid && var199 >= 0 && var199 < var45.hei) {
                                                if (var45.collisions[var188 + var199 * var45.wid] & 8 != 0) {
                                                    if (var188 < 0 || var188 >= var45.wid || var199 + 1 < 0 || var199 + 1 >= var45.hei || var45.collisions[var188 + (var199 + 1) * var45.wid] & 1 != 0) {
                                                        var51 = var188 >= 0 && var188 < var45.wid && var199 - 1 >= 0 && var199 - 1 < var45.hei && var45.collisions[var188 + (var199 - 1) * var45.wid] & 512 != 0;
                                                    } else {
                                                        var51 = true;
                                                    }
                                                } else {
                                                    var51 = false;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    var51 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var45 = null;
                                    } else {
                                        var45 = this._level.map;
                                    }
                                    if (var188 >= 0 && var188 < var45.wid && var199 >= 0 && var199 < var45.hei) {
                                        if (var45.collisions[var188 + var199 * var45.wid] & 8 != 0) {
                                            if (var188 < 0 || var188 >= var45.wid || var199 + 1 < 0 || var199 + 1 >= var45.hei || var45.collisions[var188 + (var199 + 1) * var45.wid] & 1 != 0) {
                                                var51 = var188 >= 0 && var188 < var45.wid && var199 - 1 >= 0 && var199 - 1 < var45.hei && var45.collisions[var188 + (var199 - 1) * var45.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            }
                            if (!var51) {
                                if (this._level == null) {
                                    var397 = null;
                                } else {
                                    var397 = this._level.map;
                                }
                                var399 = cast(null, Int);
                                wid9 = var397.wid;
                                var402 = var188 + var199 * var397.wid;
                                if (var402 >= var397.fastSpots.length) {
                                    var52 = false;
                                } else {
                                    var407 = var397.fastSpots[var402];
                                    if (var407 != null) {
                                        if (var399 > 31) {
                                            var411 = var407.high;
                                        } else {
                                            var411 = var407.low;
                                        }
                                        var52 = var411 & 1 << var399 != 0;
                                    } else {
                                        var52 = false;
                                    }
                                }
                            } else {
                                var52 = true;
                            }
                            var416 = !var52;
                        } else {
                            var416 = true;
                        }
                        if (var416) {
                            var159 = false;
                        } else {
                            var419 = var199 - var179;
                            var420 = var188 - var6;
                            var422 = (var419 < 0 ? -var419 : var419);
                            var424 = (var420 < 0 ? -var420 : var420);
                            var425 = var422 > var424;
                            if (var422 > var424) {
                                var200 = var179;
                                var39 = var6;
                                var40 = var199;
                                var41 = var188;
                            }
                            if (var40 < var200) {
                                var426 = var200;
                                var200 = var40;
                                var40 = var426;
                                var427 = var39;
                                var39 = var41;
                                var41 = var427;
                            }
                            var428 = var40 - var200;
                            var429 = var41 - var39;
                            var431 = Math.floor((var41 - var39 < 0 ? -var429 : var429));
                            var435 = Math.floor(var428 / 2.0);
                            var56 = var39;
                            var57 = (var39 < var41 ? 1 : -1);
                            var436 = true;
                            if (var425) {
                                var59 = var40 + 1;
                                for (var437 in var200...var59) {
                                    if (this._level == null) {
                                        var439 = null;
                                    } else {
                                        var439 = this._level.map;
                                    }
                                    if (var56 >= 0 && var56 < var439.wid && var437 >= 0 && var437 < var439.hei) {
                                        if (var56 >= 0 && var56 < var439.wid && var437 >= 0 && var437 < var439.hei) {
                                            wid4 = var439.wid;
                                            var458 = var439.collisions[var56 + var437 * var439.wid] & 1 != 0;
                                        } else {
                                            var458 = true;
                                        }
                                        if (var458) {
                                            wid10 = var439.wid;
                                            if (var439.collisions[var56 + var437 * var439.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var472 = null;
                                                    } else {
                                                        var472 = this._level.map;
                                                    }
                                                    if (var56 >= 0 && var56 < var472.wid && var437 >= 0 && var437 < var472.hei) {
                                                        if (var472.collisions[var56 + var437 * var472.wid] & 8 != 0) {
                                                            if (var56 < 0 || var56 >= var472.wid || var437 + 1 < 0 || var437 + 1 >= var472.hei || var472.collisions[var56 + (var437 + 1) * var472.wid] & 1 != 0) {
                                                                var65 = var56 >= 0 && var56 < var472.wid && var437 - 1 >= 0 && var437 - 1 < var472.hei && var472.collisions[var56 + (var437 - 1) * var472.wid] & 512 != 0;
                                                            } else {
                                                                var65 = true;
                                                            }
                                                        } else {
                                                            var65 = false;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var472 = null;
                                            } else {
                                                var472 = this._level.map;
                                            }
                                            if (var56 >= 0 && var56 < var472.wid && var437 >= 0 && var437 < var472.hei) {
                                                if (var472.collisions[var56 + var437 * var472.wid] & 8 != 0) {
                                                    if (var56 < 0 || var56 >= var472.wid || var437 + 1 < 0 || var437 + 1 >= var472.hei || var472.collisions[var56 + (var437 + 1) * var472.wid] & 1 != 0) {
                                                        var65 = var56 >= 0 && var56 < var472.wid && var437 - 1 >= 0 && var437 - 1 < var472.hei && var472.collisions[var56 + (var437 - 1) * var472.wid] & 512 != 0;
                                                    } else {
                                                        var65 = true;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    }
                                    if (!var65) {
                                        if (this._level == null) {
                                            var526 = null;
                                        } else {
                                            var526 = this._level.map;
                                        }
                                        var528 = cast(null, Int);
                                        wid11 = var526.wid;
                                        var531 = var56 + var437 * var526.wid;
                                        if (var531 >= var526.fastSpots.length) {
                                            var67 = false;
                                        } else {
                                            var536 = var526.fastSpots[var531];
                                            if (var536 != null) {
                                                if (var528 > 31) {
                                                    var540 = var536.high;
                                                } else {
                                                    var540 = var536.low;
                                                }
                                                var67 = var540 & 1 << var528 != 0;
                                            } else {
                                                var67 = false;
                                            }
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                    if (!var67) {
                                        var436 = false;
                                        break;
                                    }
                                    var546 = var435 - var431;
                                    var435 = var546;
                                    if (var546 < 0) {
                                        var56 += var57;
                                        var435 += var428;
                                    }
                                }
                            } else {
                                var552 = var40 + 1;
                                for (var553 in var200...var552) {
                                    if (this._level == null) {
                                        var555 = null;
                                    } else {
                                        var555 = this._level.map;
                                    }
                                    if (var553 >= 0 && var553 < var555.wid && var56 >= 0 && var56 < var555.hei) {
                                        if (var553 >= 0 && var553 < var555.wid && var56 >= 0 && var56 < var555.hei) {
                                            wid12 = var555.wid;
                                            var577 = var555.collisions[var553 + var56 * var555.wid] & 1 != 0;
                                        } else {
                                            var577 = true;
                                        }
                                        if (var577) {
                                            wid13 = var555.wid;
                                            if (var555.collisions[var553 + var56 * var555.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var591 = null;
                                                    } else {
                                                        var591 = this._level.map;
                                                    }
                                                    if (var553 >= 0 && var553 < var591.wid && var56 >= 0 && var56 < var591.hei) {
                                                        if (var591.collisions[var553 + var56 * var591.wid] & 8 != 0) {
                                                            if (var553 < 0 || var553 >= var591.wid || var56 + 1 < 0 || var56 + 1 >= var591.hei || var591.collisions[var553 + (var56 + 1) * var591.wid] & 1 != 0) {
                                                                var646 = var553 >= 0 && var553 < var591.wid && var56 - 1 >= 0 && var56 - 1 < var591.hei && var591.collisions[var553 + (var56 - 1) * var591.wid] & 512 != 0;
                                                            } else {
                                                                var646 = true;
                                                            }
                                                        } else {
                                                            var646 = false;
                                                        }
                                                    } else {
                                                        var646 = false;
                                                    }
                                                } else {
                                                    var646 = false;
                                                }
                                            } else {
                                                var646 = true;
                                            }
                                        } else {
                                            var646 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var591 = null;
                                            } else {
                                                var591 = this._level.map;
                                            }
                                            if (var553 >= 0 && var553 < var591.wid && var56 >= 0 && var56 < var591.hei) {
                                                if (var591.collisions[var553 + var56 * var591.wid] & 8 != 0) {
                                                    if (var553 < 0 || var553 >= var591.wid || var56 + 1 < 0 || var56 + 1 >= var591.hei || var591.collisions[var553 + (var56 + 1) * var591.wid] & 1 != 0) {
                                                        var646 = var553 >= 0 && var553 < var591.wid && var56 - 1 >= 0 && var56 - 1 < var591.hei && var591.collisions[var553 + (var56 - 1) * var591.wid] & 512 != 0;
                                                    } else {
                                                        var646 = true;
                                                    }
                                                } else {
                                                    var646 = false;
                                                }
                                            } else {
                                                var646 = false;
                                            }
                                        } else {
                                            var646 = false;
                                        }
                                    }
                                    if (!var646) {
                                        if (this._level == null) {
                                            var648 = null;
                                        } else {
                                            var648 = this._level.map;
                                        }
                                        var650 = cast(null, Int);
                                        wid14 = var648.wid;
                                        var653 = var553 + var56 * var648.wid;
                                        if (var653 >= var648.fastSpots.length) {
                                            var656 = false;
                                        } else {
                                            var659 = var648.fastSpots[var653];
                                            if (var659 != null) {
                                                if (var650 > 31) {
                                                    var663 = var659.high;
                                                } else {
                                                    var663 = var659.low;
                                                }
                                                var656 = var663 & 1 << var650 != 0;
                                            } else {
                                                var656 = false;
                                            }
                                        }
                                    } else {
                                        var656 = true;
                                    }
                                    if (!var656) {
                                        var436 = false;
                                        break;
                                    }
                                    var669 = var435 - var431;
                                    var435 = var669;
                                    if (var669 < 0) {
                                        var56 += var57;
                                        var435 += var428;
                                    }
                                }
                            }
                            var159 = var436;
                        }
                    } else {
                        var673 = var6;
                        var674 = var179;
                        var675 = var188;
                        var676 = var199;
                        if (false) {
                            var68 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var68 = this.isPositionEmpty;
                        }
                        var677 = var68(var6, var179);
                        if (var677 && var68(var188, var199)) {
                            var680 = var199 - var179;
                            var681 = var188 - var6;
                            var683 = (var680 < 0 ? -var680 : var680);
                            var685 = (var681 < 0 ? -var681 : var681);
                            var686 = var683 > var685;
                            if (var683 > var685) {
                                var673 = var179;
                                var674 = var6;
                                var675 = var199;
                                var676 = var188;
                            }
                            if (var675 < var673) {
                                var687 = var673;
                                var673 = var675;
                                var675 = var687;
                                var688 = var674;
                                var674 = var676;
                                var676 = var688;
                            }
                            var689 = var675 - var673;
                            var690 = var676 - var674;
                            var694 = Math.floor((var676 - var674 < 0 ? -var690 : var690));
                            var698 = Math.floor(var689 / 2.0);
                            var699 = var674;
                            var700 = (var674 < var676 ? 1 : -1);
                            var701 = true;
                            if (var686) {
                                var704 = var675 + 1;
                                for (var705 in var673...var704) {
                                    if (!var68(var699, var705)) {
                                        var701 = false;
                                        break;
                                    }
                                    var708 = var698 - var694;
                                    var698 = var708;
                                    if (var708 < 0) {
                                        var699 += var700;
                                        var698 += var689;
                                    }
                                }
                            } else {
                                var714 = var675 + 1;
                                for (var715 in var673...var714) {
                                    if (!var68(var715, var699)) {
                                        var701 = false;
                                        break;
                                    }
                                    var718 = var698 - var694;
                                    var698 = var718;
                                    if (var718 < 0) {
                                        var699 += var700;
                                        var698 += var689;
                                    }
                                }
                            }
                            var159 = var701;
                        } else {
                            var159 = false;
                        }
                    }
                }
            } else {
                var159 = false;
            }
            if (var159 && super.canBePickedUpBy(h)) {
                if (rSkillManager != null && rSkillManager.hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS) {
                    this.pickUp(h);
                    super.destroy();
                } else {
                    forbiddenFx2 = this.forbiddenFx;
                    this.forbiddenFx.set_visible(true);
                    if (HUD.ME.heartCounter != null) {
                        cd2 = HUD.ME.cd;
                        var732 = HUD.ME;
                        cd3 = var732.cd;
                        var734 = 2.0 * var732.cd.baseFps;
                        fastCheck2 = cd2.fastCheck;
                        var6 = 121634816;
                        exists2 = fastCheck2.exists(var6);
                        if (exists2) {
                            var737 = true;
                        } else {
                            var742 = Math.ffloor(var734 * 1000.0) / 1000.0;
                            var6 = 121634816;
                            var76 = cd2._getCdObject(var6);
                            if (var76 == null || !(var742 < var76.frames) || !false) {
                                if (var742 <= 0.0) {
                                    if (var76 != null) {
                                        cdList2 = cast cd2.cdList;
                                        cd2.cdList.remove(var76);
                                        var76.frames = 0.0;
                                        var76.cb = null;
                                        fastCheck3 = cd2.fastCheck;
                                        var6 = var76.k;
                                        fastCheck3.remove(var6);
                                    }
                                } else {
                                    fastCheck4 = cd2.fastCheck;
                                    var6 = 121634816;
                                    fastCheck4.set(var6, true);
                                    if (var76 != null) {
                                        var76.frames = var742;
                                    } else {
                                        cdList3 = cast cd2.cdList;
                                        var6 = 121634816;
                                        cdInst = new CdInst(var6, var742);
                                        var6 = cdList3.push(cdInst);
                                    }
                                }
                                if (null != null) {
                                    if (var742 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var6 = 121634816;
                                        var757 = cd2._getCdObject(var6);
                                        if (var757 == null) {
                                            var6 = 121634816;
                                            var80 = new hl.Ref(var6);
                                            var758 = Native.n6267_itos(var6, var80);
                                            var759 = "cannot bind onComplete(" + (@:privateAccess String.__alloc__(var758, var6));
                                            var761 = var759 + "): cooldown ";
                                            var6 = 121634816;
                                            var762 = new hl.Ref(var6);
                                            var763 = Native.n6267_itos(var6, var762);
                                            throw var761 + (@:privateAccess String.__alloc__(var763, var6)) + " isn't running";
                                        }
                                        var757.cb = null;
                                    }
                                }
                            }
                            var737 = false;
                        }
                        var769 = !var737;
                    } else {
                        var769 = false;
                    }
                    if (var769) {
                        heartCounter2 = HUD.ME.heartCounter;
                        var6 = 16711680;
                        heartCounter2.highlight(var6, 0.5);
                    }
                }
                break;
            }
            this.forbiddenFx.set_visible(false);
        }
    }

    public override function startMagnet(e: Entity): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Heart.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.Heart.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.big = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
