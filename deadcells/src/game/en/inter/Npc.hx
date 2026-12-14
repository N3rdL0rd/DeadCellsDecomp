// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
class Npc extends en.Interactive {
    public static var __eclids: Array<Int> = [151, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Npc);

    public var h: en.Hero;
    public var progress: Int;
    public var npcId: NpcId;
    public var greetDistance: Int;
    public var requireNoMobAround: Bool;

    public function new(lvl: pr.Level, id: NpcId) {
        var var11: User;
        super(lvl, 0, 0);
        this.requireNoMobAround = true;
        this.npcId = id;
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.game.user;
        }
        this.progress = cast(var11.story.getNpcProgress(this.npcId), Int);
        this.radius = 26.400000000000002;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        this.greetDistance = 7;
        super.disableAllPhysics();
        super.setAffectS(31, 99999.0, 0.0, null);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineNPCsColor;
        if (Main.ME.options.outlineNPCs) {
            super.enableOutline();
        }
    }

    public override function toString(): String {
        return '${Std.string(this.npcId)}(${this.progress})';
    }

    public function autoPlace(r: Room, npcMarkerId: String, dir: Null<Int>): Void {
        var var72: Int;
        var var74: Int;
        var pfLeft: Int;
        var rX: Int;
        var var27: Int;
        var var93: Int;
        var var95: Int;
        var var96: Int;
        var var32: Int;
        var var101: Int;
        var var102: Int;
        if (dir != null) {
            var var38: Int = (cast(dir, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var38) {
                this.onDirChange(var38);
            }
            this.dir = var38;
        }
        var rawMarkers: Array<Marker> = r.getMarkersOfType("Npc");
        var all: Array<Marker> = ([] : Array<Marker>);
        for (var16 in rawMarkers) {
            if (npcMarkerId == null && var16.customId == null || npcMarkerId == var16.customId) {
                all.push(var16);
            }
        }
        var m: Marker = all[Std.random(all.length)];
        if (m == null && rawMarkers.length > 0) {
            m = rawMarkers[Std.random(rawMarkers.length)];
        }
        if (m != null) {
            super.setPosCase(r.x + m.cx, r.y + m.cy, null, null);
            if (m.dir != 0) {
                if (r.flags.value & 4 != 0) {
                    var72 = -m.dir;
                } else {
                    var72 = m.dir;
                }
                var74 = (var72 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var74) {
                    this.onDirChange(var74);
                }
                this.dir = var74;
            }
        } else {
            var pfs: Array<Platform> = r.map.getRoomPlatforms(r.id, false);
            var spots: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            for (pf in pfs) {
                if (pf.wid <= 3) {
                    continue;
                }
                pfLeft = pf.left;
                rX = r.x;
                if (rX < pfLeft) {
                    var27 = pfLeft;
                } else {
                    var27 = rX;
                }
                var93 = pf.left + pf.wid - 1;
                var95 = r.x + r.wid;
                if (var93 < var95) {
                    var96 = var93;
                } else {
                    var96 = var95;
                }
                for (cx in var27...var96) {
                    var32 = cx - pf.left;
                    var101 = pf.left + pf.wid - 1 - cx;
                    if (var32 < var101) {
                        var102 = var32;
                    } else {
                        var102 = var101;
                    }
                    if (var102 == 0 || pf.occupations != null && pf.occupations.exists(cx - pf.left)) {
                        continue;
                    }
                    spots.push(new tool.CPoint(cx, pf.walkY));
                }
            }
            if (spots.length == 0) {
                throw 'No spot for NPC ${Std.string(this)} in ${Std.string(r)}, markerId=$npcMarkerId';
            }
            var pt: tool.CPoint = spots[Std.random(spots.length)];
            super.setPosCase(pt.cx, pt.cy, null, null);
        }
    }

    public function stopTalking(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(228589568);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public function talkFor(s: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(s * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(228589568);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(228589568, var18);
                    cd2.fastCheck.set(228589568, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.talkFor(str.length * 0.02);
    }

    public override function dispose(): Void {
        super.dispose();
        this.h = null;
    }

    public function closeAllSays(): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            e.closeSay();
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        if (this.requireNoMobAround && by.inDanger()) {
            by.popError(GetText.inlineL113(Lang.t, "Eliminez d'abord les ennemis proches !", null), null);
            return;
        }
        this.h = by;
        super.onActivate(by, lp);
    }

    public function checkCanGreet(): Void {
        var var7: Float;
        var var73: Float;
        var var79: Float;
        var var92: Float;
        var var16: Bool;
        var var23: Bool;
        var var21: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var130: Bool;
        var var139: Int;
        var var152: Int;
        var var161: Int;
        var var174: Int;
        var var175: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var177: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var263: LevelMap;
        var var265: Int;
        var var268: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var273: Int;
        var var279: LevelMap;
        var var39: LevelMap;
        var var48: Bool;
        var var370: LevelMap;
        var var372: Int;
        var var375: Int;
        var var49: Bool;
        var var380: SpotFlags;
        var var384: Int;
        var var389: Bool;
        var var392: Int;
        var var393: Int;
        var var395: Int;
        var var397: Int;
        var var398: Bool;
        var var399: Int;
        var var400: Int;
        var var401: Int;
        var var402: Int;
        var var404: Int;
        var var408: Int;
        var var53: Int;
        var var54: Int;
        var var409: Bool;
        var var56: Int;
        var var412: LevelMap;
        var wid2: Int;
        var var431: Bool;
        var wid3: Int;
        var var445: LevelMap;
        var var62: Bool;
        var var499: LevelMap;
        var var501: Int;
        var wid4: Int;
        var var504: Int;
        var var64: Bool;
        var var509: SpotFlags;
        var var513: Int;
        var var519: Int;
        var var525: Int;
        var var528: LevelMap;
        var wid5: Int;
        var var550: Bool;
        var wid6: Int;
        var var564: LevelMap;
        var var619: Bool;
        var var621: LevelMap;
        var var623: Int;
        var wid7: Int;
        var var626: Int;
        var var629: Bool;
        var var632: SpotFlags;
        var var636: Int;
        var var642: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var649: Int;
        var var65: ((Int, Int) -> Bool);
        var var653: Int;
        var var654: Int;
        var var656: Int;
        var var658: Int;
        var var659: Bool;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var667: Int;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var674: Bool;
        var var677: Int;
        var var681: Int;
        var var687: Int;
        var var691: Int;
        var var705: Bool;
        var var710: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var729: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var7 = 99999.0;
            } else {
                if (gameHero == null) {
                    var73 = 99999.0;
                } else {
                    var79 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var92 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var73 = var79 * var79 + var92 * var92;
                }
                var7 = Math.sqrt(var73);
            }
            var16 = var7 <= this.greetDistance;
        } else {
            var16 = false;
        }
        if (var16) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                cx2 = gameHero2.cx;
                cy2 = gameHero2.cy;
                var23 = cx2 < 0 || cx2 >= var21.wid || cy2 < 0 || cy2 >= var21.hei || var21.collisions[cx2 + cy2 * var21.wid] & 1 != 0;
            }
            if (var23) {
                var130 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var139 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var152 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var161 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var174 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var175 = var139;
                    var33 = var152;
                    var34 = var161;
                    var35 = var174;
                    if (this._level == null) {
                        var177 = null;
                    } else {
                        var177 = this._level.map;
                    }
                    if (var139 >= 0 && var139 < var177.wid && var152 >= 0 && var152 < var177.hei) {
                        if (var139 < 0 || var139 >= var177.wid || var152 < 0 || var152 >= var177.hei || var177.collisions[var139 + var152 * var177.wid] & 1 != 0 && var177.collisions[var139 + var152 * var177.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = this._level.map;
                                }
                                if (var139 >= 0 && var139 < var26.wid && var152 >= 0 && var152 < var26.hei) {
                                    if (var26.collisions[var139 + var152 * var26.wid] & 8 != 0) {
                                        if (var139 < 0 || var139 >= var26.wid || var152 + 1 < 0 || var152 + 1 >= var26.hei || var26.collisions[var139 + (var152 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var139 >= 0 && var139 < var26.wid && var152 - 1 >= 0 && var152 - 1 < var26.hei && var26.collisions[var139 + (var152 - 1) * var26.wid] & 512 != 0;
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
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var139 >= 0 && var139 < var26.wid && var152 >= 0 && var152 < var26.hei) {
                                if (var26.collisions[var139 + var152 * var26.wid] & 8 != 0) {
                                    if (var139 < 0 || var139 >= var26.wid || var152 + 1 < 0 || var152 + 1 >= var26.hei || var26.collisions[var139 + (var152 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var139 >= 0 && var139 < var26.wid && var152 - 1 >= 0 && var152 - 1 < var26.hei && var26.collisions[var139 + (var152 - 1) * var26.wid] & 512 != 0;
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
                        if (this._level == null) {
                            var263 = null;
                        } else {
                            var263 = this._level.map;
                        }
                        var265 = cast(null, Int);
                        var268 = var139 + var152 * var263.wid;
                        if (var268 >= var263.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var263.fastSpots[var268];
                            if (var45 != null) {
                                if (var265 > 31) {
                                    var273 = var45.high;
                                } else {
                                    var273 = var45.low;
                                }
                                var44 = var273 & 1 << var265 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (this._level == null) {
                            var279 = null;
                        } else {
                            var279 = this._level.map;
                        }
                        if (var161 >= 0 && var161 < var279.wid && var174 >= 0 && var174 < var279.hei) {
                            if (var161 < 0 || var161 >= var279.wid || var174 < 0 || var174 >= var279.hei || var279.collisions[var161 + var174 * var279.wid] & 1 != 0 && var279.collisions[var161 + var174 * var279.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var161 >= 0 && var161 < var39.wid && var174 >= 0 && var174 < var39.hei) {
                                        if (var39.collisions[var161 + var174 * var39.wid] & 8 != 0) {
                                            if (var161 < 0 || var161 >= var39.wid || var174 + 1 < 0 || var174 + 1 >= var39.hei || var39.collisions[var161 + (var174 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var161 >= 0 && var161 < var39.wid && var174 - 1 >= 0 && var174 - 1 < var39.hei && var39.collisions[var161 + (var174 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var161 >= 0 && var161 < var39.wid && var174 >= 0 && var174 < var39.hei) {
                                    if (var39.collisions[var161 + var174 * var39.wid] & 8 != 0) {
                                        if (var161 < 0 || var161 >= var39.wid || var174 + 1 < 0 || var174 + 1 >= var39.hei || var39.collisions[var161 + (var174 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var161 >= 0 && var161 < var39.wid && var174 - 1 >= 0 && var174 - 1 < var39.hei && var39.collisions[var161 + (var174 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (this._level == null) {
                                var370 = null;
                            } else {
                                var370 = this._level.map;
                            }
                            var372 = cast(null, Int);
                            var375 = var161 + var174 * var370.wid;
                            if (var375 >= var370.fastSpots.length) {
                                var49 = false;
                            } else {
                                var380 = var370.fastSpots[var375];
                                if (var380 != null) {
                                    if (var372 > 31) {
                                        var384 = var380.high;
                                    } else {
                                        var384 = var380.low;
                                    }
                                    var49 = var384 & 1 << var372 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var389 = !var49;
                    } else {
                        var389 = true;
                    }
                    if (var389) {
                        var130 = false;
                    } else {
                        var392 = var174 - var152;
                        var393 = var161 - var139;
                        var395 = (var392 < 0 ? -var392 : var392);
                        var397 = (var393 < 0 ? -var393 : var393);
                        var398 = var395 > var397;
                        if (var395 > var397) {
                            var175 = var152;
                            var33 = var139;
                            var34 = var174;
                            var35 = var161;
                        }
                        if (var34 < var175) {
                            var399 = var175;
                            var175 = var34;
                            var34 = var399;
                            var400 = var33;
                            var33 = var35;
                            var35 = var400;
                        }
                        var401 = var34 - var175;
                        var402 = var35 - var33;
                        var404 = Math.floor((var35 - var33 < 0 ? -var402 : var402));
                        var408 = Math.floor(var401 / 2.0);
                        var53 = var33;
                        var54 = (var33 < var35 ? 1 : -1);
                        var409 = true;
                        if (var398) {
                            var56 = var34 + 1;
                            for (var410 in var175...var56) {
                                if (this._level == null) {
                                    var412 = null;
                                } else {
                                    var412 = this._level.map;
                                }
                                if (var53 >= 0 && var53 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                    if (var53 >= 0 && var53 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                        wid2 = var412.wid;
                                        var431 = var412.collisions[var53 + var410 * var412.wid] & 1 != 0;
                                    } else {
                                        var431 = true;
                                    }
                                    if (var431) {
                                        wid3 = var412.wid;
                                        if (var412.collisions[var53 + var410 * var412.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var445 = null;
                                                } else {
                                                    var445 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                                    if (var445.collisions[var53 + var410 * var445.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var53 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var53 + (var410 - 1) * var445.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var445 = null;
                                        } else {
                                            var445 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                            if (var445.collisions[var53 + var410 * var445.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var53 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var53 + (var410 - 1) * var445.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (this._level == null) {
                                        var499 = null;
                                    } else {
                                        var499 = this._level.map;
                                    }
                                    var501 = cast(null, Int);
                                    wid4 = var499.wid;
                                    var504 = var53 + var410 * var499.wid;
                                    if (var504 >= var499.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var509 = var499.fastSpots[var504];
                                        if (var509 != null) {
                                            if (var501 > 31) {
                                                var513 = var509.high;
                                            } else {
                                                var513 = var509.low;
                                            }
                                            var64 = var513 & 1 << var501 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var409 = false;
                                    break;
                                }
                                var519 = var408 - var404;
                                var408 = var519;
                                if (var519 < 0) {
                                    var53 += var54;
                                    var408 += var401;
                                }
                            }
                        } else {
                            var525 = var34 + 1;
                            for (var526 in var175...var525) {
                                if (this._level == null) {
                                    var528 = null;
                                } else {
                                    var528 = this._level.map;
                                }
                                if (var526 >= 0 && var526 < var528.wid && var53 >= 0 && var53 < var528.hei) {
                                    if (var526 >= 0 && var526 < var528.wid && var53 >= 0 && var53 < var528.hei) {
                                        wid5 = var528.wid;
                                        var550 = var528.collisions[var526 + var53 * var528.wid] & 1 != 0;
                                    } else {
                                        var550 = true;
                                    }
                                    if (var550) {
                                        wid6 = var528.wid;
                                        if (var528.collisions[var526 + var53 * var528.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var564 = null;
                                                } else {
                                                    var564 = this._level.map;
                                                }
                                                if (var526 >= 0 && var526 < var564.wid && var53 >= 0 && var53 < var564.hei) {
                                                    if (var564.collisions[var526 + var53 * var564.wid] & 8 != 0) {
                                                        if (var526 < 0 || var526 >= var564.wid || var53 + 1 < 0 || var53 + 1 >= var564.hei || var564.collisions[var526 + (var53 + 1) * var564.wid] & 1 != 0) {
                                                            var619 = var526 >= 0 && var526 < var564.wid && var53 - 1 >= 0 && var53 - 1 < var564.hei && var564.collisions[var526 + (var53 - 1) * var564.wid] & 512 != 0;
                                                        } else {
                                                            var619 = true;
                                                        }
                                                    } else {
                                                        var619 = false;
                                                    }
                                                } else {
                                                    var619 = false;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = true;
                                        }
                                    } else {
                                        var619 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var564 = null;
                                        } else {
                                            var564 = this._level.map;
                                        }
                                        if (var526 >= 0 && var526 < var564.wid && var53 >= 0 && var53 < var564.hei) {
                                            if (var564.collisions[var526 + var53 * var564.wid] & 8 != 0) {
                                                if (var526 < 0 || var526 >= var564.wid || var53 + 1 < 0 || var53 + 1 >= var564.hei || var564.collisions[var526 + (var53 + 1) * var564.wid] & 1 != 0) {
                                                    var619 = var526 >= 0 && var526 < var564.wid && var53 - 1 >= 0 && var53 - 1 < var564.hei && var564.collisions[var526 + (var53 - 1) * var564.wid] & 512 != 0;
                                                } else {
                                                    var619 = true;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = false;
                                        }
                                    } else {
                                        var619 = false;
                                    }
                                }
                                if (!var619) {
                                    if (this._level == null) {
                                        var621 = null;
                                    } else {
                                        var621 = this._level.map;
                                    }
                                    var623 = cast(null, Int);
                                    wid7 = var621.wid;
                                    var626 = var526 + var53 * var621.wid;
                                    if (var626 >= var621.fastSpots.length) {
                                        var629 = false;
                                    } else {
                                        var632 = var621.fastSpots[var626];
                                        if (var632 != null) {
                                            if (var623 > 31) {
                                                var636 = var632.high;
                                            } else {
                                                var636 = var632.low;
                                            }
                                            var629 = var636 & 1 << var623 != 0;
                                        } else {
                                            var629 = false;
                                        }
                                    }
                                } else {
                                    var629 = true;
                                }
                                if (!var629) {
                                    var409 = false;
                                    break;
                                }
                                var642 = var408 - var404;
                                var408 = var642;
                                if (var642 < 0) {
                                    var53 += var54;
                                    var408 += var401;
                                }
                            }
                        }
                        var130 = var409;
                    }
                } else {
                    var646 = var139;
                    var647 = var152;
                    var648 = var161;
                    var649 = var174;
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var139, var152) && var65(var161, var174)) {
                        var653 = var174 - var152;
                        var654 = var161 - var139;
                        var656 = (var653 < 0 ? -var653 : var653);
                        var658 = (var654 < 0 ? -var654 : var654);
                        var659 = var656 > var658;
                        if (var656 > var658) {
                            var646 = var152;
                            var647 = var139;
                            var648 = var174;
                            var649 = var161;
                        }
                        if (var648 < var646) {
                            var660 = var646;
                            var646 = var648;
                            var648 = var660;
                            var661 = var647;
                            var647 = var649;
                            var649 = var661;
                        }
                        var662 = var648 - var646;
                        var663 = var649 - var647;
                        var667 = Math.floor((var649 - var647 < 0 ? -var663 : var663));
                        var671 = Math.floor(var662 / 2.0);
                        var672 = var647;
                        var673 = (var647 < var649 ? 1 : -1);
                        var674 = true;
                        if (var659) {
                            var677 = var648 + 1;
                            for (var678 in var646...var677) {
                                if (!var65(var672, var678)) {
                                    var674 = false;
                                    break;
                                }
                                var681 = var671 - var667;
                                var671 = var681;
                                if (var681 < 0) {
                                    var672 += var673;
                                    var671 += var662;
                                }
                            }
                        } else {
                            var687 = var648 + 1;
                            for (var688 in var646...var687) {
                                if (!var65(var688, var672)) {
                                    var674 = false;
                                    break;
                                }
                                var691 = var671 - var667;
                                var671 = var691;
                                if (var691 < 0) {
                                    var672 += var673;
                                    var671 += var662;
                                }
                            }
                        }
                        var130 = var674;
                    } else {
                        var130 = false;
                    }
                }
            }
        } else {
            var130 = false;
        }
        if (var130 && this.canGreet(this._level.game.hero)) {
            var cd2: tool.Cooldown = this.cd;
            var var702: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(520093696)) {
                var705 = true;
            } else {
                var710 = Math.ffloor(var702 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(520093696);
                if (get2 == null || var710 >= get2.frames || !false) {
                    if (var710 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var710;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(520093696, var710);
                            cd2.fastCheck.set(520093696, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var705 = false;
            }
            var729 = !var705;
        } else {
            var729 = false;
        }
        if (var729) {
            this.onGreet(this._level.game.hero);
        }
    }

    public function onGreet(h: en.Hero): Void {
        this.h = h;
    }

    public function canGreet(h: en.Hero): Bool {
        return true;
    }

    public override function fixedUpdate(): Void {
        var var7: Float;
        var var73: Float;
        var var79: Float;
        var var92: Float;
        var var16: Bool;
        var var23: Bool;
        var var21: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var130: Bool;
        var var139: Int;
        var var152: Int;
        var var161: Int;
        var var174: Int;
        var var175: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var177: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var263: LevelMap;
        var var265: Int;
        var var268: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var273: Int;
        var var279: LevelMap;
        var var39: LevelMap;
        var var48: Bool;
        var var370: LevelMap;
        var var372: Int;
        var var375: Int;
        var var49: Bool;
        var var380: SpotFlags;
        var var384: Int;
        var var389: Bool;
        var var392: Int;
        var var393: Int;
        var var395: Int;
        var var397: Int;
        var var398: Bool;
        var var399: Int;
        var var400: Int;
        var var401: Int;
        var var402: Int;
        var var404: Int;
        var var408: Int;
        var var53: Int;
        var var54: Int;
        var var409: Bool;
        var var56: Int;
        var var412: LevelMap;
        var wid2: Int;
        var var431: Bool;
        var wid3: Int;
        var var445: LevelMap;
        var var62: Bool;
        var var499: LevelMap;
        var var501: Int;
        var wid4: Int;
        var var504: Int;
        var var64: Bool;
        var var509: SpotFlags;
        var var513: Int;
        var var519: Int;
        var var525: Int;
        var var528: LevelMap;
        var wid5: Int;
        var var550: Bool;
        var wid6: Int;
        var var564: LevelMap;
        var var619: Bool;
        var var621: LevelMap;
        var var623: Int;
        var wid7: Int;
        var var626: Int;
        var var629: Bool;
        var var632: SpotFlags;
        var var636: Int;
        var var642: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var649: Int;
        var var65: ((Int, Int) -> Bool);
        var var653: Int;
        var var654: Int;
        var var656: Int;
        var var658: Int;
        var var659: Bool;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var667: Int;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var674: Bool;
        var var677: Int;
        var var681: Int;
        var var687: Int;
        var var691: Int;
        var var705: Bool;
        var var710: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var729: Bool;
        super.fixedUpdate();
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var7 = 99999.0;
            } else {
                if (gameHero == null) {
                    var73 = 99999.0;
                } else {
                    var79 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var92 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var73 = var79 * var79 + var92 * var92;
                }
                var7 = Math.sqrt(var73);
            }
            var16 = var7 <= this.greetDistance;
        } else {
            var16 = false;
        }
        if (var16) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                cx2 = gameHero2.cx;
                cy2 = gameHero2.cy;
                var23 = cx2 < 0 || cx2 >= var21.wid || cy2 < 0 || cy2 >= var21.hei || var21.collisions[cx2 + cy2 * var21.wid] & 1 != 0;
            }
            if (var23) {
                var130 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var139 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var152 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var161 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var174 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var175 = var139;
                    var33 = var152;
                    var34 = var161;
                    var35 = var174;
                    if (this._level == null) {
                        var177 = null;
                    } else {
                        var177 = this._level.map;
                    }
                    if (var139 >= 0 && var139 < var177.wid && var152 >= 0 && var152 < var177.hei) {
                        if (var139 < 0 || var139 >= var177.wid || var152 < 0 || var152 >= var177.hei || var177.collisions[var139 + var152 * var177.wid] & 1 != 0 && var177.collisions[var139 + var152 * var177.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = this._level.map;
                                }
                                if (var139 >= 0 && var139 < var26.wid && var152 >= 0 && var152 < var26.hei) {
                                    if (var26.collisions[var139 + var152 * var26.wid] & 8 != 0) {
                                        if (var139 < 0 || var139 >= var26.wid || var152 + 1 < 0 || var152 + 1 >= var26.hei || var26.collisions[var139 + (var152 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var139 >= 0 && var139 < var26.wid && var152 - 1 >= 0 && var152 - 1 < var26.hei && var26.collisions[var139 + (var152 - 1) * var26.wid] & 512 != 0;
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
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var139 >= 0 && var139 < var26.wid && var152 >= 0 && var152 < var26.hei) {
                                if (var26.collisions[var139 + var152 * var26.wid] & 8 != 0) {
                                    if (var139 < 0 || var139 >= var26.wid || var152 + 1 < 0 || var152 + 1 >= var26.hei || var26.collisions[var139 + (var152 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var139 >= 0 && var139 < var26.wid && var152 - 1 >= 0 && var152 - 1 < var26.hei && var26.collisions[var139 + (var152 - 1) * var26.wid] & 512 != 0;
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
                        if (this._level == null) {
                            var263 = null;
                        } else {
                            var263 = this._level.map;
                        }
                        var265 = cast(null, Int);
                        var268 = var139 + var152 * var263.wid;
                        if (var268 >= var263.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var263.fastSpots[var268];
                            if (var45 != null) {
                                if (var265 > 31) {
                                    var273 = var45.high;
                                } else {
                                    var273 = var45.low;
                                }
                                var44 = var273 & 1 << var265 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (this._level == null) {
                            var279 = null;
                        } else {
                            var279 = this._level.map;
                        }
                        if (var161 >= 0 && var161 < var279.wid && var174 >= 0 && var174 < var279.hei) {
                            if (var161 < 0 || var161 >= var279.wid || var174 < 0 || var174 >= var279.hei || var279.collisions[var161 + var174 * var279.wid] & 1 != 0 && var279.collisions[var161 + var174 * var279.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var161 >= 0 && var161 < var39.wid && var174 >= 0 && var174 < var39.hei) {
                                        if (var39.collisions[var161 + var174 * var39.wid] & 8 != 0) {
                                            if (var161 < 0 || var161 >= var39.wid || var174 + 1 < 0 || var174 + 1 >= var39.hei || var39.collisions[var161 + (var174 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var161 >= 0 && var161 < var39.wid && var174 - 1 >= 0 && var174 - 1 < var39.hei && var39.collisions[var161 + (var174 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var161 >= 0 && var161 < var39.wid && var174 >= 0 && var174 < var39.hei) {
                                    if (var39.collisions[var161 + var174 * var39.wid] & 8 != 0) {
                                        if (var161 < 0 || var161 >= var39.wid || var174 + 1 < 0 || var174 + 1 >= var39.hei || var39.collisions[var161 + (var174 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var161 >= 0 && var161 < var39.wid && var174 - 1 >= 0 && var174 - 1 < var39.hei && var39.collisions[var161 + (var174 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (this._level == null) {
                                var370 = null;
                            } else {
                                var370 = this._level.map;
                            }
                            var372 = cast(null, Int);
                            var375 = var161 + var174 * var370.wid;
                            if (var375 >= var370.fastSpots.length) {
                                var49 = false;
                            } else {
                                var380 = var370.fastSpots[var375];
                                if (var380 != null) {
                                    if (var372 > 31) {
                                        var384 = var380.high;
                                    } else {
                                        var384 = var380.low;
                                    }
                                    var49 = var384 & 1 << var372 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var389 = !var49;
                    } else {
                        var389 = true;
                    }
                    if (var389) {
                        var130 = false;
                    } else {
                        var392 = var174 - var152;
                        var393 = var161 - var139;
                        var395 = (var392 < 0 ? -var392 : var392);
                        var397 = (var393 < 0 ? -var393 : var393);
                        var398 = var395 > var397;
                        if (var395 > var397) {
                            var175 = var152;
                            var33 = var139;
                            var34 = var174;
                            var35 = var161;
                        }
                        if (var34 < var175) {
                            var399 = var175;
                            var175 = var34;
                            var34 = var399;
                            var400 = var33;
                            var33 = var35;
                            var35 = var400;
                        }
                        var401 = var34 - var175;
                        var402 = var35 - var33;
                        var404 = Math.floor((var35 - var33 < 0 ? -var402 : var402));
                        var408 = Math.floor(var401 / 2.0);
                        var53 = var33;
                        var54 = (var33 < var35 ? 1 : -1);
                        var409 = true;
                        if (var398) {
                            var56 = var34 + 1;
                            for (var410 in var175...var56) {
                                if (this._level == null) {
                                    var412 = null;
                                } else {
                                    var412 = this._level.map;
                                }
                                if (var53 >= 0 && var53 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                    if (var53 >= 0 && var53 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                        wid2 = var412.wid;
                                        var431 = var412.collisions[var53 + var410 * var412.wid] & 1 != 0;
                                    } else {
                                        var431 = true;
                                    }
                                    if (var431) {
                                        wid3 = var412.wid;
                                        if (var412.collisions[var53 + var410 * var412.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var445 = null;
                                                } else {
                                                    var445 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                                    if (var445.collisions[var53 + var410 * var445.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var53 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var53 + (var410 - 1) * var445.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var445 = null;
                                        } else {
                                            var445 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                            if (var445.collisions[var53 + var410 * var445.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var53 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var53 + (var410 - 1) * var445.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (this._level == null) {
                                        var499 = null;
                                    } else {
                                        var499 = this._level.map;
                                    }
                                    var501 = cast(null, Int);
                                    wid4 = var499.wid;
                                    var504 = var53 + var410 * var499.wid;
                                    if (var504 >= var499.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var509 = var499.fastSpots[var504];
                                        if (var509 != null) {
                                            if (var501 > 31) {
                                                var513 = var509.high;
                                            } else {
                                                var513 = var509.low;
                                            }
                                            var64 = var513 & 1 << var501 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var409 = false;
                                    break;
                                }
                                var519 = var408 - var404;
                                var408 = var519;
                                if (var519 < 0) {
                                    var53 += var54;
                                    var408 += var401;
                                }
                            }
                        } else {
                            var525 = var34 + 1;
                            for (var526 in var175...var525) {
                                if (this._level == null) {
                                    var528 = null;
                                } else {
                                    var528 = this._level.map;
                                }
                                if (var526 >= 0 && var526 < var528.wid && var53 >= 0 && var53 < var528.hei) {
                                    if (var526 >= 0 && var526 < var528.wid && var53 >= 0 && var53 < var528.hei) {
                                        wid5 = var528.wid;
                                        var550 = var528.collisions[var526 + var53 * var528.wid] & 1 != 0;
                                    } else {
                                        var550 = true;
                                    }
                                    if (var550) {
                                        wid6 = var528.wid;
                                        if (var528.collisions[var526 + var53 * var528.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var564 = null;
                                                } else {
                                                    var564 = this._level.map;
                                                }
                                                if (var526 >= 0 && var526 < var564.wid && var53 >= 0 && var53 < var564.hei) {
                                                    if (var564.collisions[var526 + var53 * var564.wid] & 8 != 0) {
                                                        if (var526 < 0 || var526 >= var564.wid || var53 + 1 < 0 || var53 + 1 >= var564.hei || var564.collisions[var526 + (var53 + 1) * var564.wid] & 1 != 0) {
                                                            var619 = var526 >= 0 && var526 < var564.wid && var53 - 1 >= 0 && var53 - 1 < var564.hei && var564.collisions[var526 + (var53 - 1) * var564.wid] & 512 != 0;
                                                        } else {
                                                            var619 = true;
                                                        }
                                                    } else {
                                                        var619 = false;
                                                    }
                                                } else {
                                                    var619 = false;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = true;
                                        }
                                    } else {
                                        var619 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var564 = null;
                                        } else {
                                            var564 = this._level.map;
                                        }
                                        if (var526 >= 0 && var526 < var564.wid && var53 >= 0 && var53 < var564.hei) {
                                            if (var564.collisions[var526 + var53 * var564.wid] & 8 != 0) {
                                                if (var526 < 0 || var526 >= var564.wid || var53 + 1 < 0 || var53 + 1 >= var564.hei || var564.collisions[var526 + (var53 + 1) * var564.wid] & 1 != 0) {
                                                    var619 = var526 >= 0 && var526 < var564.wid && var53 - 1 >= 0 && var53 - 1 < var564.hei && var564.collisions[var526 + (var53 - 1) * var564.wid] & 512 != 0;
                                                } else {
                                                    var619 = true;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = false;
                                        }
                                    } else {
                                        var619 = false;
                                    }
                                }
                                if (!var619) {
                                    if (this._level == null) {
                                        var621 = null;
                                    } else {
                                        var621 = this._level.map;
                                    }
                                    var623 = cast(null, Int);
                                    wid7 = var621.wid;
                                    var626 = var526 + var53 * var621.wid;
                                    if (var626 >= var621.fastSpots.length) {
                                        var629 = false;
                                    } else {
                                        var632 = var621.fastSpots[var626];
                                        if (var632 != null) {
                                            if (var623 > 31) {
                                                var636 = var632.high;
                                            } else {
                                                var636 = var632.low;
                                            }
                                            var629 = var636 & 1 << var623 != 0;
                                        } else {
                                            var629 = false;
                                        }
                                    }
                                } else {
                                    var629 = true;
                                }
                                if (!var629) {
                                    var409 = false;
                                    break;
                                }
                                var642 = var408 - var404;
                                var408 = var642;
                                if (var642 < 0) {
                                    var53 += var54;
                                    var408 += var401;
                                }
                            }
                        }
                        var130 = var409;
                    }
                } else {
                    var646 = var139;
                    var647 = var152;
                    var648 = var161;
                    var649 = var174;
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var139, var152) && var65(var161, var174)) {
                        var653 = var174 - var152;
                        var654 = var161 - var139;
                        var656 = (var653 < 0 ? -var653 : var653);
                        var658 = (var654 < 0 ? -var654 : var654);
                        var659 = var656 > var658;
                        if (var656 > var658) {
                            var646 = var152;
                            var647 = var139;
                            var648 = var174;
                            var649 = var161;
                        }
                        if (var648 < var646) {
                            var660 = var646;
                            var646 = var648;
                            var648 = var660;
                            var661 = var647;
                            var647 = var649;
                            var649 = var661;
                        }
                        var662 = var648 - var646;
                        var663 = var649 - var647;
                        var667 = Math.floor((var649 - var647 < 0 ? -var663 : var663));
                        var671 = Math.floor(var662 / 2.0);
                        var672 = var647;
                        var673 = (var647 < var649 ? 1 : -1);
                        var674 = true;
                        if (var659) {
                            var677 = var648 + 1;
                            for (var678 in var646...var677) {
                                if (!var65(var672, var678)) {
                                    var674 = false;
                                    break;
                                }
                                var681 = var671 - var667;
                                var671 = var681;
                                if (var681 < 0) {
                                    var672 += var673;
                                    var671 += var662;
                                }
                            }
                        } else {
                            var687 = var648 + 1;
                            for (var688 in var646...var687) {
                                if (!var65(var688, var672)) {
                                    var674 = false;
                                    break;
                                }
                                var691 = var671 - var667;
                                var671 = var691;
                                if (var691 < 0) {
                                    var672 += var673;
                                    var671 += var662;
                                }
                            }
                        }
                        var130 = var674;
                    } else {
                        var130 = false;
                    }
                }
            }
        } else {
            var130 = false;
        }
        if (var130 && this.canGreet(this._level.game.hero)) {
            var cd2: tool.Cooldown = this.cd;
            var var702: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(520093696)) {
                var705 = true;
            } else {
                var710 = Math.ffloor(var702 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(520093696);
                if (get2 == null || var710 >= get2.frames || !false) {
                    if (var710 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var710;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(520093696, var710);
                            cd2.fastCheck.set(520093696, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var705 = false;
            }
            var729 = !var705;
        } else {
            var729 = false;
        }
        if (var729) {
            this.onGreet(this._level.game.hero);
        }
        this.checkCanGreet();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Npc.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Npc.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var progress2: Int = this.progress;
        if (progress2 >= 0 && progress2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = progress2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), progress2);
            @:privateAccess out4.pos += 4;
        }
        hxbit.enumSer.Macros.NpcId.doSerialize(__ctx, this.npcId);
        var greetDistance2: Int = this.greetDistance;
        if (greetDistance2 >= 0 && greetDistance2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = greetDistance2;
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
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), greetDistance2);
            @:privateAccess out7.pos += 4;
        }
        var var67: Int = (this.requireNoMobAround ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var67;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("progress");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("npcId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("NpcId"));
        schema.fieldsNames.push("greetDistance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("requireNoMobAround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Npc.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.progress = var11;
        var __e: NpcId = hxbit.enumSer.Macros.NpcId.doUnserialize(__ctx);
        this.npcId = __e;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var20: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var22: Int = input3.get(inPos3);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.greetDistance = var22;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.requireNoMobAround = input4.get(inPos4) != 0;
    }
}
