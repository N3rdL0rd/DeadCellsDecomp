// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class Comb extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var22: tool.Team = owner2._team;
            e = var22.opponentsIterator.reset(var22);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit && super.get_cycle() == 0) {
            this.owner._level.viewport.bumpAng(0.5 * Math.PI, 1.0);
            this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var25: Bool;
        if (e._level != null) {
            var var9: LevelMap;
            if (e._level == null) {
                var9 = null;
            } else {
                var9 = e._level.map;
            }
            if (var9 != null) {
                var var80: LevelMap;
                if (e._level == null) {
                    var80 = null;
                } else {
                    var80 = e._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var var82: Int;
                var82 = e.cy + 1;
                var var104: LevelMap;
                var var106: Int;
                var var107: Int;
                if (eCx < 0 || eCx >= var80.wid || var82 < 0 || var82 >= var80.hei || var80.collisions[eCx + var82 * var80.wid] & 1 != 0) {
                    var eYr: Float;
                    eYr = e.yr;
                    var var15: LevelMap;
                    if (e._level == null) {
                        var15 = null;
                    } else {
                        var15 = e._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var15.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                    if (eYr >= groundYr && e.dy == 0.0) {
                        var25 = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var104 = null;
                            } else {
                                var104 = e._level.map;
                            }
                            var106 = e.cx;
                            var107 = e.cy;
                            var25 = var106 >= 0 && var106 < var104.wid && var107 >= 0 && var107 < var104.hei && var104.collisions[var106 + var107 * var104.wid] & 512 != 0;
                        } else {
                            var25 = false;
                        }
                    }
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        if (e._level == null) {
                            var104 = null;
                        } else {
                            var104 = e._level.map;
                        }
                        var106 = e.cx;
                        var107 = e.cy;
                        var25 = var106 >= 0 && var106 < var104.wid && var107 >= 0 && var107 < var104.hei && var104.collisions[var106 + var107 * var104.wid] & 512 != 0;
                    } else {
                        var25 = false;
                    }
                }
            } else {
                var25 = false;
            }
        } else {
            var25 = false;
        }
        atk.setTag(2, !var25);
        atk.setTag(15, true);
        e.setAffectS(63, 3.0);
        var var31: Bool;
        if (e._level != null) {
            var var131: LevelMap;
            if (e._level == null) {
                var131 = null;
            } else {
                var131 = e._level.map;
            }
            if (var131 != null) {
                var var134: LevelMap;
                if (e._level == null) {
                    var134 = null;
                } else {
                    var134 = e._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var var139: Int;
                var139 = e.cy + 1;
                var var170: LevelMap;
                var var172: Int;
                var var173: Int;
                if (eCx2 < 0 || eCx2 >= var134.wid || var139 < 0 || var139 >= var134.hei || var134.collisions[eCx2 + var139 * var134.wid] & 1 != 0) {
                    var eYr2: Float;
                    eYr2 = e.yr;
                    var var159: LevelMap;
                    if (e._level == null) {
                        var159 = null;
                    } else {
                        var159 = e._level.map;
                    }
                    var groundYr2: Float;
                    groundYr2 = var159.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                    if (eYr2 >= groundYr2 && e.dy == 0.0) {
                        var31 = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var170 = null;
                            } else {
                                var170 = e._level.map;
                            }
                            var172 = e.cx;
                            var173 = e.cy;
                            var31 = var172 >= 0 && var172 < var170.wid && var173 >= 0 && var173 < var170.hei && var170.collisions[var172 + var173 * var170.wid] & 512 != 0;
                        } else {
                            var31 = false;
                        }
                    }
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        if (e._level == null) {
                            var170 = null;
                        } else {
                            var170 = e._level.map;
                        }
                        var172 = e.cx;
                        var173 = e.cy;
                        var31 = var172 >= 0 && var172 < var170.wid && var173 >= 0 && var173 < var170.hei && var170.collisions[var172 + var173 * var170.wid] & 512 != 0;
                    } else {
                        var31 = false;
                    }
                }
            } else {
                var31 = false;
            }
        } else {
            var31 = false;
        }
        atk.setTag(2, !var31);
        var var63: Float;
        var var65: Float;
        if (this.item.hasAffix("DevilMayComb")) {
            var owner2: en.Hero = this.owner;
            var var38: Bool;
            if (owner2._level != null) {
                var var195: LevelMap;
                if (owner2._level == null) {
                    var195 = null;
                } else {
                    var195 = owner2._level.map;
                }
                if (var195 != null) {
                    var var198: LevelMap;
                    if (owner2._level == null) {
                        var198 = null;
                    } else {
                        var198 = owner2._level.map;
                    }
                    var cx2: Int;
                    cx2 = owner2.cx;
                    var var203: Int;
                    var203 = owner2.cy + 1;
                    var var234: LevelMap;
                    var var236: Int;
                    var var237: Int;
                    if (cx2 < 0 || cx2 >= var198.wid || var203 < 0 || var203 >= var198.hei || var198.collisions[cx2 + var203 * var198.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var223: LevelMap;
                        if (owner2._level == null) {
                            var223 = null;
                        } else {
                            var223 = owner2._level.map;
                        }
                        var groundYr3: Float;
                        groundYr3 = var223.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                        if (yr2 >= groundYr3 && owner2.dy == 0.0) {
                            var38 = true;
                        } else {
                            if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var234 = null;
                                } else {
                                    var234 = owner2._level.map;
                                }
                                var236 = owner2.cx;
                                var237 = owner2.cy;
                                var38 = var236 >= 0 && var236 < var234.wid && var237 >= 0 && var237 < var234.hei && var234.collisions[var236 + var237 * var234.wid] & 512 != 0;
                            } else {
                                var38 = false;
                            }
                        }
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            if (owner2._level == null) {
                                var234 = null;
                            } else {
                                var234 = owner2._level.map;
                            }
                            var236 = owner2.cx;
                            var237 = owner2.cy;
                            var38 = var236 >= 0 && var236 < var234.wid && var237 >= 0 && var237 < var234.hei && var234.collisions[var236 + var237 * var234.wid] & 512 != 0;
                        } else {
                            var38 = false;
                        }
                    }
                } else {
                    var38 = false;
                }
            } else {
                var38 = false;
            }
            var var315: Bool;
            if (!var38) {
                var var41: Bool;
                if (e._level != null) {
                    var var256: LevelMap;
                    if (e._level == null) {
                        var256 = null;
                    } else {
                        var256 = e._level.map;
                    }
                    if (var256 != null) {
                        var var259: LevelMap;
                        if (e._level == null) {
                            var259 = null;
                        } else {
                            var259 = e._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var var264: Int;
                        var264 = e.cy + 1;
                        var var295: LevelMap;
                        var var297: Int;
                        var var298: Int;
                        if (eCx3 < 0 || eCx3 >= var259.wid || var264 < 0 || var264 >= var259.hei || var259.collisions[eCx3 + var264 * var259.wid] & 1 != 0) {
                            var eYr3: Float;
                            eYr3 = e.yr;
                            var var284: LevelMap;
                            if (e._level == null) {
                                var284 = null;
                            } else {
                                var284 = e._level.map;
                            }
                            var groundYr4: Float;
                            groundYr4 = var284.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                            if (eYr3 >= groundYr4 && e.dy == 0.0) {
                                var41 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var295 = null;
                                    } else {
                                        var295 = e._level.map;
                                    }
                                    var297 = e.cx;
                                    var298 = e.cy;
                                    var41 = var297 >= 0 && var297 < var295.wid && var298 >= 0 && var298 < var295.hei && var295.collisions[var297 + var298 * var295.wid] & 512 != 0;
                                } else {
                                    var41 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var295 = null;
                                } else {
                                    var295 = e._level.map;
                                }
                                var297 = e.cx;
                                var298 = e.cy;
                                var41 = var297 >= 0 && var297 < var295.wid && var298 >= 0 && var298 < var295.hei && var295.collisions[var297 + var298 * var295.wid] & 512 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = false;
                }
                var315 = !var41;
            } else {
                var315 = false;
            }
            var var40: Float;
            var var61: Float;
            if (var315) {
                var atkDmgMultiplier: Float;
                atkDmgMultiplier = atk.dmgMultiplier;
                var propsPrct2: Null<Float>;
                propsPrct2 = (cast Data.affix.byId.get("DevilMayComb") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct2;
                if (propsPrct2 == null) {
                    var40 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPrct2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var40 = cast(propsPrct2, Float);
                        case TBool:
                            var40 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var56):
                            if (var56 != hl.types.ArrayBase) {
                                if (var56 != String) {
                                    var40 = 0.0;
                                } else {
                                    var var68: String;
                                    if (propsPrct2 == null) {
                                        var68 = null;
                                    } else {
                                        var68 = Std.string(propsPrct2);
                                    }
                                    var40 = cast(Std.parseInt("0x" + var68.substr(1, 999)), Int);
                                }
                            } else {
                                var var59: Array<Float>;
                                var59 = cast cast propsPrct2;
                                if (var59.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var337: Float;
                                        var337 = var59[0];
                                        if (null == null) {
                                            var61 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var344: Float;
                                            var344 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var344;
                                            var61 = 0.9 + ((Std.int(var344) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var353: Float;
                                        var353 = var337 * var61;
                                        var63 = var59[0];
                                        var typeof3: Type.ValueType;
                                        typeof3 = Type.typeof(var63);
                                        if (typeof3 == Type.ValueType.TInt) {
                                            var63 = Std.int((var353 > 0.0 ? var353 + 0.5 : (var353 < 0.0 ? var353 - 0.5 : 0.0)));
                                        } else {
                                            var63 = var353;
                                        }
                                        var40 = var63;
                                    } else {
                                        var40 = var59[0];
                                    }
                                } else {
                                    if (false) {
                                        var40 = (var59[0] + var59[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var379: Float;
                                            var379 = var59[0];
                                            var40 = var379 + Math.random() * (var59[1] - var379);
                                        } else {
                                            var var392: Float;
                                            var392 = var59[0];
                                            var61 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var61;
                                            var40 = var392 + ((Std.int(var61) & 1073741823) : Int) % 10007 / 10007.0 * (var59[1] - var392);
                                        }
                                    }
                                }
                            }
                        default:
                            var40 = 0.0;
                    }
                }
                atk.dmgMultiplier = atkDmgMultiplier + var40;
            } else {
                var owner3: en.Hero;
                owner3 = this.owner;
                var var483: Bool;
                if (owner3._level != null) {
                    var var423: LevelMap;
                    if (owner3._level == null) {
                        var423 = null;
                    } else {
                        var423 = owner3._level.map;
                    }
                    if (var423 != null) {
                        var var426: LevelMap;
                        if (owner3._level == null) {
                            var426 = null;
                        } else {
                            var426 = owner3._level.map;
                        }
                        var cx3: Int;
                        cx3 = owner3.cx;
                        var var431: Int;
                        var431 = owner3.cy + 1;
                        var var463: LevelMap;
                        var var465: Int;
                        var var466: Int;
                        if (cx3 < 0 || cx3 >= var426.wid || var431 < 0 || var431 >= var426.hei || var426.collisions[cx3 + var431 * var426.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = owner3.yr;
                            var var451: LevelMap;
                            if (owner3._level == null) {
                                var451 = null;
                            } else {
                                var451 = owner3._level.map;
                            }
                            var40 = var451.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                            if (yr3 >= var40 && owner3.dy == 0.0) {
                                var483 = true;
                            } else {
                                if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                    if (owner3._level == null) {
                                        var463 = null;
                                    } else {
                                        var463 = owner3._level.map;
                                    }
                                    var465 = owner3.cx;
                                    var466 = owner3.cy;
                                    var483 = var465 >= 0 && var465 < var463.wid && var466 >= 0 && var466 < var463.hei && var463.collisions[var465 + var466 * var463.wid] & 512 != 0;
                                } else {
                                    var483 = false;
                                }
                            }
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var463 = null;
                                } else {
                                    var463 = owner3._level.map;
                                }
                                var465 = owner3.cx;
                                var466 = owner3.cy;
                                var483 = var465 >= 0 && var465 < var463.wid && var466 >= 0 && var466 < var463.hei && var463.collisions[var465 + var466 * var463.wid] & 512 != 0;
                            } else {
                                var483 = false;
                            }
                        }
                    } else {
                        var483 = false;
                    }
                } else {
                    var483 = false;
                }
                if (!var483) {
                    var var546: Bool;
                    if (e._level != null) {
                        var var486: LevelMap;
                        if (e._level == null) {
                            var486 = null;
                        } else {
                            var486 = e._level.map;
                        }
                        if (var486 != null) {
                            var var489: LevelMap;
                            if (e._level == null) {
                                var489 = null;
                            } else {
                                var489 = e._level.map;
                            }
                            var eCx4: Int;
                            eCx4 = e.cx;
                            var var494: Int;
                            var494 = e.cy + 1;
                            var var526: LevelMap;
                            var var528: Int;
                            var var529: Int;
                            if (eCx4 < 0 || eCx4 >= var489.wid || var494 < 0 || var494 >= var489.hei || var489.collisions[eCx4 + var494 * var489.wid] & 1 != 0) {
                                var eYr4: Float;
                                eYr4 = e.yr;
                                var var514: LevelMap;
                                if (e._level == null) {
                                    var514 = null;
                                } else {
                                    var514 = e._level.map;
                                }
                                var61 = var514.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                                if (eYr4 >= var61 && e.dy == 0.0) {
                                    var546 = true;
                                } else {
                                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                        if (e._level == null) {
                                            var526 = null;
                                        } else {
                                            var526 = e._level.map;
                                        }
                                        var528 = e.cx;
                                        var529 = e.cy;
                                        var546 = var528 >= 0 && var528 < var526.wid && var529 >= 0 && var529 < var526.hei && var526.collisions[var528 + var529 * var526.wid] & 512 != 0;
                                    } else {
                                        var546 = false;
                                    }
                                }
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var526 = null;
                                    } else {
                                        var526 = e._level.map;
                                    }
                                    var528 = e.cx;
                                    var529 = e.cy;
                                    var546 = var528 >= 0 && var528 < var526.wid && var529 >= 0 && var529 < var526.hei && var526.collisions[var528 + var529 * var526.wid] & 512 != 0;
                                } else {
                                    var546 = false;
                                }
                            }
                        } else {
                            var546 = false;
                        }
                    } else {
                        var546 = false;
                    }
                    if (var546) {
                        atk.setTag(2, true);
                        atk.critMul = 1.0;
                    }
                    var atkDmgMultiplier2: Float;
                    atkDmgMultiplier2 = atk.dmgMultiplier;
                    var propsPrct: Null<Float>;
                    propsPrct = (cast Data.affix.byId.get("DevilMayComb") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
                    if (propsPrct == null) {
                        var63 = 0.0;
                    } else {
                        var typeof4: Type.ValueType;
                        typeof4 = Type.typeof(propsPrct);
                        switch (typeof4) {
                            case TInt, TFloat:
                                var63 = cast(propsPrct, Float);
                            case TBool:
                                var63 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                            case TClass(var567):
                                if (var567 != hl.types.ArrayBase) {
                                    if (var567 != String) {
                                        var63 = 0.0;
                                    } else {
                                        var var677: String;
                                        if (propsPrct == null) {
                                            var677 = null;
                                        } else {
                                            var677 = Std.string(propsPrct);
                                        }
                                        var63 = cast(Std.parseInt("0x" + var677.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var571: Array<Float>;
                                    var571 = cast cast propsPrct;
                                    if (var571.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var584: Float;
                                            var584 = var571[0];
                                            if (null == null) {
                                                var65 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var594: Float;
                                                var594 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var594;
                                                var65 = 0.9 + ((Std.int(var594) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var606: Float;
                                            var606 = var584 * var65;
                                            var var622: Float;
                                            if (Type.typeof(var571[0]) == Type.ValueType.TInt) {
                                                var622 = Std.int((var606 > 0.0 ? var606 + 0.5 : (var606 < 0.0 ? var606 - 0.5 : 0.0)));
                                            } else {
                                                var622 = var606;
                                            }
                                            var63 = var622;
                                        } else {
                                            var63 = var571[0];
                                        }
                                    } else {
                                        if (false) {
                                            var65 = var571[1];
                                            var63 = (var571[0] + var65) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var638: Float;
                                                var638 = var571[0];
                                                var65 = var571[1];
                                                var63 = var638 + Math.random() * (var65 - var638);
                                            } else {
                                                var var653: Float;
                                                var653 = var571[0];
                                                var65 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var65;
                                                var63 = var653 + ((Std.int(var65) & 1073741823) : Int) % 10007 / 10007.0 * (var571[1] - var653);
                                            }
                                        }
                                    }
                                }
                            default:
                                var63 = 0.0;
                        }
                    }
                    atk.dmgMultiplier = atkDmgMultiplier2 + var63;
                }
            }
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 0) {
                var var752: Bool;
                if (e._level != null) {
                    var var692: LevelMap;
                    if (e._level == null) {
                        var692 = null;
                    } else {
                        var692 = e._level.map;
                    }
                    if (var692 != null) {
                        var var695: LevelMap;
                        if (e._level == null) {
                            var695 = null;
                        } else {
                            var695 = e._level.map;
                        }
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var var700: Int;
                        var700 = e.cy + 1;
                        var var732: LevelMap;
                        var var734: Int;
                        var var735: Int;
                        if (eCx5 < 0 || eCx5 >= var695.wid || var700 < 0 || var700 >= var695.hei || var695.collisions[eCx5 + var700 * var695.wid] & 1 != 0) {
                            var eYr5: Float;
                            eYr5 = e.yr;
                            var var720: LevelMap;
                            if (e._level == null) {
                                var720 = null;
                            } else {
                                var720 = e._level.map;
                            }
                            var63 = var720.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                            if (eYr5 >= var63 && e.dy == 0.0) {
                                var752 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var732 = null;
                                    } else {
                                        var732 = e._level.map;
                                    }
                                    var734 = e.cx;
                                    var735 = e.cy;
                                    var752 = var734 >= 0 && var734 < var732.wid && var735 >= 0 && var735 < var732.hei && var732.collisions[var734 + var735 * var732.wid] & 512 != 0;
                                } else {
                                    var752 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var732 = null;
                                } else {
                                    var732 = e._level.map;
                                }
                                var734 = e.cx;
                                var735 = e.cy;
                                var752 = var734 >= 0 && var734 < var732.wid && var735 >= 0 && var735 < var732.hei && var732.collisions[var734 + var735 * var732.wid] & 512 != 0;
                            } else {
                                var752 = false;
                            }
                        }
                    } else {
                        var752 = false;
                    }
                } else {
                    var752 = false;
                }
                if (var752) {
                    var65 = cast(super.get_curSkillInf().props.bump, Float);
                } else {
                    var65 = cast(super.get_curSkillInf().props.bump2, Float);
                }
                e.bump(0.0, var65, null);
            } else {
                var var824: Bool;
                if (e._level != null) {
                    var var762: LevelMap;
                    if (e._level == null) {
                        var762 = null;
                    } else {
                        var762 = e._level.map;
                    }
                    if (var762 != null) {
                        var var765: LevelMap;
                        if (e._level == null) {
                            var765 = null;
                        } else {
                            var765 = e._level.map;
                        }
                        var eCx6: Int;
                        eCx6 = e.cx;
                        var var770: Int;
                        var770 = e.cy + 1;
                        var var804: LevelMap;
                        var var806: Int;
                        var var807: Int;
                        if (eCx6 < 0 || eCx6 >= var765.wid || var770 < 0 || var770 >= var765.hei || var765.collisions[eCx6 + var770 * var765.wid] & 1 != 0) {
                            var eYr6: Float;
                            eYr6 = e.yr;
                            var var790: LevelMap;
                            if (e._level == null) {
                                var790 = null;
                            } else {
                                var790 = e._level.map;
                            }
                            var65 = var790.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                            if (eYr6 >= var65 && e.dy == 0.0) {
                                var824 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var804 = null;
                                    } else {
                                        var804 = e._level.map;
                                    }
                                    var806 = e.cx;
                                    var807 = e.cy;
                                    var824 = var806 >= 0 && var806 < var804.wid && var807 >= 0 && var807 < var804.hei && var804.collisions[var806 + var807 * var804.wid] & 512 != 0;
                                } else {
                                    var824 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var804 = null;
                                } else {
                                    var804 = e._level.map;
                                }
                                var806 = e.cx;
                                var807 = e.cy;
                                var824 = var806 >= 0 && var806 < var804.wid && var807 >= 0 && var807 < var804.hei && var804.collisions[var806 + var807 * var804.wid] & 512 != 0;
                            } else {
                                var824 = false;
                            }
                        }
                    } else {
                        var824 = false;
                    }
                } else {
                    var824 = false;
                }
                if (!var824) {
                    var propsBump2: Null<Float>;
                    propsBump2 = super.get_curSkillInf().props.bump2;
                    var owner4: en.Hero;
                    owner4 = this.owner;
                    var var829: Float;
                    var829 = cast(propsBump2, Float);
                    var var830: Int;
                    if (e == null) {
                        var830 = owner4.dir;
                    } else {
                        var830 = ((e.cx + e.xr) * 24.0 < (owner4.cx + owner4.xr) * 24.0 ? -1 : 1);
                    }
                    var var844: Float;
                    var844 = var829 * var830;
                    var propsBump: Float;
                    propsBump = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(var844, propsBump, null);
                }
            }
            this.owner.disableRepellingForS(0.5, null);
        }
    }
}
