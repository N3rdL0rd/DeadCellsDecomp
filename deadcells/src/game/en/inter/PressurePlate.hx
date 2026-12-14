// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class PressurePlate extends en.Interactive {
    public static var __eclids: Array<Int> = [35861, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.PressurePlate);

    public var active: Bool;
    public var multiUse: Bool;
    public var lastTriggerer: Entity;
    public var cogs: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.multiUse = false;
        this.active = true;
        super.setAffectS(31, 99999.0, 0.0, null);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = cast 0;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "pressurePlateBottom", var3, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.cogs = hSprite;
        this._level.scroller.addChildAt(this.cogs, Const.DP_FOREGROUND);
        this.cogs.alpha = 0.7;
        super.initSprite(Assets.gameElements, "pressurePlateTop", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        if (this.active) {
            super.createConfLight("TouchPlate");
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.cogs != null) {
            this.cogs.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var cogs2: HSprite = this.cogs;
        if (cogs2 != null && cogs2.parent != null) {
            cogs2.parent.removeChild(cogs2);
        }
        this.lastTriggerer = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        var var22: Bool;
        var var152: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var168: Bool;
        super.postUpdate();
        var cogs2: HSprite = this.cogs;
        cogs2.posChanged = true;
        cogs2.x = (this.cx + this.xr) * 24.0;
        cogs2.posChanged = true;
        cogs2.y = (this.cy + this.yr) * 24.0 - 1.0;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += (this.active ? -1 : 4);
        if (this.active && this.spr.get_colorMatrix() != null) {
            this.spr.set_colorMatrix(null);
        }
        if (!this.active && this.spr.get_colorMatrix() == null) {
            var var8: Null<Float> = 0.6;
            var var9: Null<Float> = null;
            if (var8 == null) {
                var8 = 1.0;
            }
            if (null == null) {
                var9 = 1.0 - cast(var8, Float);
            }
            var var68: Float = cast(var8, Float) * (cast 0) / 255.0;
            var var72: Float = cast(var8, Float) * (cast 0) / 255.0;
            var var76: Float = cast(var8, Float) * (cast 0) / 255.0;
            var var16: Array<Float> = [cast(var9, Float) + var68, var72, var76, 0.0, var68, cast(var9, Float) + var72, var76, 0.0, var68, var72, cast(var9, Float) + var76, 0.0, 0.0, 0.0, 0.0, 1.0];
            this.spr.set_colorMatrix(h3d.Matrix.L(var16));
        }
        if (this.active) {
            var cd2: tool.Cooldown = this.cd;
            var var145: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(423624704)) {
                var22 = true;
            } else {
                var152 = Math.ffloor(var145 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 == null || var152 >= get2.frames || !false) {
                    if (var152 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var152;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(423624704, var152);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var22 = false;
            }
            var168 = !var22;
        } else {
            var168 = false;
        }
        if (var168 && !this.multiUse) {
            this._level.fx.pressurePlate((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 16762368);
        }
    }

    public function trigger(by: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        this.active = false;
        this.lastTriggerer = by;
        if (!this.multiUse) {
            super.removeAllLights(false);
        }
        if (this.multiUse) {
            this._level.fx.pressurePlateTriggered(this);
            this.execute(by);
            var cd2: tool.Cooldown = this.cd;
            var var34: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1069547520);
            if (get2 == null || var34 >= get2.frames || !false) {
                if (var34 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var34;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1069547520, var34);
                        cd2.fastCheck.set(1069547520, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var var57: Float = Math.ffloor(0.17 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1071644672);
            if (get3 == null || var57 >= get3.frames || !false) {
                if (var57 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var57;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1071644672, var57);
                        cd3.fastCheck.set(1071644672, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var cd4: tool.Cooldown = this.cd;
            var var86: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1073741824);
            if (get4 == null || var86 >= get4.frames || !false) {
                if (var86 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var86;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1073741824, var86);
                        cd4.fastCheck.set(1073741824, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            var cd5: tool.Cooldown = this.cd;
            var var115: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(1069547520);
            if (get5 == null || var115 >= get5.frames || !false) {
                if (var115 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd5.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd5.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var115;
                    } else {
                        cdInst4 = new tool.Cooldown.CdInst(1069547520, var115);
                        cd5.fastCheck.set(1069547520, cdInst4);
                        cd5.cdList.push(cdInst4);
                    }
                }
            }
        }
        super.colorBlink(16777215, cast 1, 0.3);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/mechanism1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "fxTrigger") {
            this._level.fx.pressurePlateTriggered(this);
        }
        if (k == "delayedTrigger" && this.lastTriggerer != null) {
            this.execute(this.lastTriggerer);
        }
    }

    public function execute(by: Entity): Void {
        var var52: Int;
        var var16: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var61: Int;
        var var66: Int;
        var var68: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var80: Int;
        var var36: Float;
        var var105: tool.DecisionHelper.DecisionElement;
        var var128: Float;
        var var131: tool.DecisionHelper.DecisionElement;
        var var34: Bool;
        var e: Entity;
        var var42: Bool;
        var var44: Bool;
        var var4: Array<Entity> = ([] : Array<Entity>);
        for (var15 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            if (var15._level == null) {
                var52 = -1;
            } else {
                if (var15._level == null) {
                    var16 = null;
                } else {
                    var16 = var15._level.map;
                }
                cx2 = var15.cx;
                cy2 = var15.cy;
                if (cx2 >= 0 && cx2 < var16.wid && cy2 >= 0 && cy2 < var16.hei) {
                    var61 = var16.cellToRoom[cx2 + cy2 * var16.wid];
                } else {
                    var61 = -1;
                }
                var52 = var61;
            }
            if (this._level == null) {
                var66 = -1;
            } else {
                if (this._level == null) {
                    var68 = null;
                } else {
                    var68 = this._level.map;
                }
                cx3 = this.cx;
                cy3 = this.cy;
                if (cx3 >= 0 && cx3 < var68.wid && cy3 >= 0 && cy3 < var68.hei) {
                    var80 = var68.cellToRoom[cx3 + cy3 * var68.wid];
                } else {
                    var80 = -1;
                }
                var66 = var80;
            }
            if (var52 == var66 && (Std.is(var15, en.Interactive) && (cast var15 : en.Interactive).triggerability != Triggerability.Never || Std.is(var15, en.ltrap.TriggeredPF) || Std.is(var15, en.ltrap.TriggeredSpikes))) {
                var4.push(var15);
            }
        }
        var targets: Array<Entity> = var4;
        var triggeredSomething: Bool = false;
        if (this.triggerId == null) {
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var4 : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var89 in 0...dhElementsCount) {
                if (!dh.all[var89].out) {
                    var36 = this.cx - (dh.all[var89].item : Entity).cx;
                    var105 = dh.all[var89];
                    var105.score += -(var36 < 0.0 ? -var36 : var36);
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var112 in 0...dhElementsCount2) {
                if (!dh.all[var112].out) {
                    var128 = this.cy - (dh.all[var112].item : Entity).cy;
                    var131 = dh.all[var112];
                    var131.score += -(var128 < 0.0 ? -var128 : var128) * 0.05;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var143 in 0...dhElementsCount3) {
                var34 = dh.all[var143].out;
                if (!var34) {
                    if (Std.is(dh.all[var143].item, en.ltrap.TriggeredSpikes)) {
                        dh.all[var143].out = true;
                    }
                }
            }
            e = dh.getBest();
            var triggeredSomething1: Bool = this.executeOn(e, by) || triggeredSomething;
        } else {
            for (e in targets) {
                var34 = Std.is(e, en.Interactive);
                if (var34 && (cast e : en.Interactive).triggerId == this.triggerId) {
                    var34 = this.executeOn(e, by, true);
                    var34 = var34 || triggeredSomething;
                    triggeredSomething = var34;
                } else {
                    var42 = Std.is(e, en.ltrap.TriggeredPF);
                    if (var42 && (cast e : en.ltrap.TriggeredPF).triggerId == this.triggerId) {
                        var42 = this.executeOn(e, by, true);
                        var42 = var42 || triggeredSomething;
                        triggeredSomething = var42;
                    } else {
                        var44 = Std.is(e, en.ltrap.TriggeredSpikes);
                        if (var44 && (cast e : en.ltrap.TriggeredSpikes).triggerId == this.triggerId) {
                            var44 = this.executeOn(e, by, true);
                            var44 = var44 || triggeredSomething;
                            triggeredSomething = var44;
                        }
                    }
                }
            }
        }
    }

    public function executeOn(e: Entity, by: Entity, noLoop: Bool = false): Bool {
        var var48: Int;
        var var23: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var57: Int;
        var var62: Int;
        var var64: LevelMap;
        var peCx: Int;
        var peCy: Int;
        var var76: Int;
        var toggleAt: ((Int) -> Bool);
        var x: Int;
        var x1: Int;
        var var109: Int;
        var var111: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var124: Int;
        var var130: Int;
        var var132: LevelMap;
        var pe1Cx: Int;
        var pe1Cy: Int;
        var var145: Int;
        if (e == null) {
            return false;
        }
        if (Std.is(e, en.Interactive)) {
            var var9: en.Interactive = (cast e : en.Interactive);
            var var10: Int = Type.enumIndex(var9.triggerability);
            switch (var10) {
                case 0:
                case 1:
                    var9.triggerability = Triggerability.Never;
                    var9.onDistantTrigger(this, by);
                case 2:
                    var9.onDistantTrigger(this, by);
            }
            return true;
        }
        if (Std.is(e, en.ltrap.TriggeredPF)) {
            var pe: en.ltrap.TriggeredPF = (cast e : en.ltrap.TriggeredPF);
            pe.toggle();
            if (noLoop) {
                return true;
            }
            var all: Array<en.ltrap.TriggeredPF> = ([] : Array<en.ltrap.TriggeredPF>);
            for (var14 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
                if (var14._level == null) {
                    var48 = -1;
                } else {
                    if (var14._level == null) {
                        var23 = null;
                    } else {
                        var23 = var14._level.map;
                    }
                    cx2 = var14.cx;
                    cy2 = var14.cy;
                    if (cx2 >= 0 && cx2 < var23.wid && cy2 >= 0 && cy2 < var23.hei) {
                        var57 = var23.cellToRoom[cx2 + cy2 * var23.wid];
                    } else {
                        var57 = -1;
                    }
                    var48 = var57;
                }
                if (pe._level == null) {
                    var62 = -1;
                } else {
                    if (pe._level == null) {
                        var64 = null;
                    } else {
                        var64 = pe._level.map;
                    }
                    peCx = pe.cx;
                    peCy = pe.cy;
                    if (peCx >= 0 && peCx < var64.wid && peCy >= 0 && peCy < var64.hei) {
                        var76 = var64.cellToRoom[peCx + peCy * var64.wid];
                    } else {
                        var76 = -1;
                    }
                    var62 = var76;
                }
                if (var48 == var62 && var14.cy == pe.cy) {
                    all.push(var14);
                }
            }
            toggleAt = function(x: Int): Bool {
        for (e in (cast all : Array<en.ltrap.TriggeredPF>)) {
            if (e.cx == x) {
                e.toggle();
                return true;
            }
        }
        return false;
    };
            x = pe.cx + 1;
            while (toggleAt(x)) {
                x++;
            }
            x1 = pe.cx - 1;
            while (toggleAt(x1)) {
                x1--;
            }
            return true;
        }
        if (Std.is(e, en.ltrap.TriggeredSpikes)) {
            var pe1: en.ltrap.TriggeredSpikes = (cast e : en.ltrap.TriggeredSpikes);
            pe1.toggle(false);
            if (noLoop) {
                return true;
            }
            var all1: Array<en.ltrap.TriggeredSpikes> = ([] : Array<en.ltrap.TriggeredSpikes>);
            for (var34 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38199) : Array<en.ltrap.TriggeredSpikes>)) {
                if (var34._level == null) {
                    var109 = -1;
                } else {
                    if (var34._level == null) {
                        var111 = null;
                    } else {
                        var111 = var34._level.map;
                    }
                    cx3 = var34.cx;
                    cy3 = var34.cy;
                    if (cx3 >= 0 && cx3 < var111.wid && cy3 >= 0 && cy3 < var111.hei) {
                        var124 = var111.cellToRoom[cx3 + cy3 * var111.wid];
                    } else {
                        var124 = -1;
                    }
                    var109 = var124;
                }
                if (pe1._level == null) {
                    var130 = -1;
                } else {
                    if (pe1._level == null) {
                        var132 = null;
                    } else {
                        var132 = pe1._level.map;
                    }
                    pe1Cx = pe1.cx;
                    pe1Cy = pe1.cy;
                    if (pe1Cx >= 0 && pe1Cx < var132.wid && pe1Cy >= 0 && pe1Cy < var132.hei) {
                        var145 = var132.cellToRoom[pe1Cx + pe1Cy * var132.wid];
                    } else {
                        var145 = -1;
                    }
                    var130 = var145;
                }
                if (var109 == var130 && var34.cy == pe1.cy) {
                    all1.push(var34);
                }
            }
            toggleAt = (__anon_24341).bind(all1, _);
            x = pe1.cx + 1;
            while (toggleAt(x)) {
                x++;
            }
            x1 = pe1.cx - 1;
            while (toggleAt(x1)) {
                x1--;
            }
            return true;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        var var15: LevelMap;
        var var87: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var91: Int;
        var wid2: Int;
        var var104: Bool;
        var eYr: Float;
        var var18: LevelMap;
        var var23: Float;
        var eYr2: Float;
        var var28: Bool;
        var var114: LevelMap;
        var var116: Int;
        var var117: Int;
        var eCx2: Int;
        var eCx3: Float;
        var var27: Float;
        var var135: Float;
        var cx2: Int;
        var xr2: Float;
        var var138: Float;
        var var33: Bool;
        var is2: Bool;
        var var39: Bool;
        var var146: LevelMap;
        var eCx4: Int;
        var eCy2: Int;
        var wid5: Int;
        var eCx5: Int;
        var var168: Int;
        var eCy3: Int;
        var var178: Bool;
        var cx3: Int;
        var cx4: Float;
        var var184: Int;
        var cy2: Int;
        var yr2: Float;
        var var191: Int;
        var eCx6: Int;
        var eCx7: Float;
        var var43: Float;
        var var197: Int;
        var eCy4: Int;
        var eYr3: Float;
        var eHei: Float;
        var var203: Int;
        var var204: Int;
        var var205: Int;
        var var206: Int;
        var var46: Int;
        var var208: LevelMap;
        var wid3: Int;
        var var227: Bool;
        var wid6: Int;
        var var241: LevelMap;
        var var247: Array<Int>;
        var var248: Int;
        var var250: Int;
        var var252: Int;
        var var51: Bool;
        var var295: LevelMap;
        var var297: Int;
        var wid7: Int;
        var var300: Int;
        var var53: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var54: SpotFlags;
        var var307: Int;
        var var313: LevelMap;
        var wid8: Int;
        var var335: Bool;
        var wid9: Int;
        var var30: LevelMap;
        var var354: Array<Int>;
        var var355: Int;
        var var357: Int;
        var var359: Int;
        var var55: Bool;
        var var404: LevelMap;
        var var406: Int;
        var wid10: Int;
        var var409: Int;
        var var56: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var414: SpotFlags;
        var var418: Int;
        var var423: Bool;
        var var426: Int;
        var var427: Int;
        var var429: Int;
        var var431: Int;
        var var432: Bool;
        var var433: Int;
        var var434: Int;
        var var435: Int;
        var var436: Int;
        var var438: Int;
        var var442: Int;
        var var60: Int;
        var var61: Int;
        var var443: Bool;
        var var63: Int;
        var var446: LevelMap;
        var wid4: Int;
        var var465: Bool;
        var wid11: Int;
        var var479: LevelMap;
        var var485: Array<Int>;
        var var486: Int;
        var var488: Int;
        var var490: Int;
        var var69: Bool;
        var var533: LevelMap;
        var var535: Int;
        var wid12: Int;
        var var538: Int;
        var var71: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var543: SpotFlags;
        var var547: Int;
        var var553: Int;
        var var559: Int;
        var var562: LevelMap;
        var wid13: Int;
        var var584: Bool;
        var wid14: Int;
        var var598: LevelMap;
        var var604: Array<Int>;
        var var605: Int;
        var var607: Int;
        var var609: Int;
        var var653: Bool;
        var var655: LevelMap;
        var var657: Int;
        var wid15: Int;
        var var660: Int;
        var var663: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var666: SpotFlags;
        var var670: Int;
        var var676: Int;
        var var680: Int;
        var var681: Int;
        var var682: Int;
        var var683: Int;
        var var72: ((Int, Int) -> Bool);
        var var687: Int;
        var var688: Int;
        var var690: Int;
        var var692: Int;
        var var693: Bool;
        var var694: Int;
        var var695: Int;
        var var696: Int;
        var var697: Int;
        var var701: Int;
        var var705: Int;
        var var706: Int;
        var var707: Int;
        var var708: Bool;
        var var711: Int;
        var var713: Bool;
        var var715: Int;
        var var721: Int;
        var var723: Bool;
        var var725: Int;
        var var742: LevelMap;
        var var745: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var var750: Int;
        var wid16: Int;
        var var767: Bool;
        var e1Yr2: Float;
        var var770: LevelMap;
        var e1Yr3: Float;
        var var802: Bool;
        var var782: LevelMap;
        var var784: Int;
        var var785: Int;
        var e1Cx2: Int;
        var e1Cx3: Float;
        var var806: Float;
        var cx5: Int;
        var xr3: Float;
        var var810: Float;
        var var813: Bool;
        var is3: Bool;
        var var844: Bool;
        var var824: LevelMap;
        var e1Cx4: Int;
        var e1Cy2: Int;
        var wid17: Int;
        var e1Cx5: Int;
        var var847: Int;
        var e1Cy3: Int;
        var var860: Bool;
        var cx6: Int;
        var cx7: Float;
        var var866: Int;
        var cy3: Int;
        var yr3: Float;
        var hei2: Float;
        var var874: Int;
        var e1Cx6: Int;
        var e1Cx7: Float;
        var e1Xr: Float;
        var var883: Int;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr: Float;
        var var888: Float;
        var e1Hei: Float;
        var var894: Int;
        var var895: Int;
        var var896: Int;
        var var897: Int;
        var var898: Int;
        var var900: LevelMap;
        var wid18: Int;
        var var922: Bool;
        var wid19: Int;
        var var936: LevelMap;
        var var942: Array<Int>;
        var var943: Int;
        var var945: Int;
        var var947: Int;
        var var991: Bool;
        var var993: LevelMap;
        var var995: Int;
        var wid20: Int;
        var var998: Int;
        var var1001: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1004: SpotFlags;
        var var1008: Int;
        var var1014: LevelMap;
        var wid21: Int;
        var var1036: Bool;
        var wid22: Int;
        var var1050: LevelMap;
        var var1056: Array<Int>;
        var var1057: Int;
        var var1059: Int;
        var var1061: Int;
        var var1105: Bool;
        var var1107: LevelMap;
        var var1109: Int;
        var wid23: Int;
        var var1112: Int;
        var var1115: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var1118: SpotFlags;
        var var1122: Int;
        var var1128: Bool;
        var var1131: Int;
        var var1132: Int;
        var var1134: Int;
        var var1136: Int;
        var var1137: Bool;
        var var1138: Int;
        var var1139: Int;
        var var1140: Int;
        var var1141: Int;
        var var1145: Int;
        var var1149: Int;
        var var1150: Int;
        var var1151: Int;
        var var1152: Bool;
        var var1155: Int;
        var var1158: LevelMap;
        var wid24: Int;
        var var1180: Bool;
        var wid25: Int;
        var var1194: LevelMap;
        var var1200: Array<Int>;
        var var1201: Int;
        var var1203: Int;
        var var1205: Int;
        var var1249: Bool;
        var var1251: LevelMap;
        var var1253: Int;
        var wid26: Int;
        var var1256: Int;
        var var1259: Bool;
        var fastSpots8: Array<SpotFlags>;
        var var1262: SpotFlags;
        var var1266: Int;
        var var1272: Int;
        var var1278: Int;
        var var1281: LevelMap;
        var wid27: Int;
        var var1303: Bool;
        var wid28: Int;
        var var1317: LevelMap;
        var var1323: Array<Int>;
        var var1324: Int;
        var var1326: Int;
        var var1328: Int;
        var var1372: Bool;
        var var1374: LevelMap;
        var var1376: Int;
        var wid29: Int;
        var var1379: Int;
        var var1382: Bool;
        var fastSpots9: Array<SpotFlags>;
        var var1385: SpotFlags;
        var var1389: Int;
        var var1395: Int;
        var var1399: Int;
        var var1400: Int;
        var var1401: Int;
        var var1402: Int;
        var var1403: ((Int, Int) -> Bool);
        var var1407: Int;
        var var1408: Int;
        var var1410: Int;
        var var1412: Int;
        var var1413: Bool;
        var var1414: Int;
        var var1415: Int;
        var var1416: Int;
        var var1417: Int;
        var var1421: Int;
        var var1425: Int;
        var var1426: Int;
        var var1427: Int;
        var var1428: Bool;
        var var1431: Int;
        var var1433: Bool;
        var var1435: Int;
        var var1441: Int;
        var var1443: Bool;
        var var1445: Int;
        var var1462: LevelMap;
        var var1465: LevelMap;
        var e2Cx: Int;
        var e2Cy: Int;
        var var1470: Int;
        var wid30: Int;
        var var1487: Bool;
        var e2Yr2: Float;
        var var1490: LevelMap;
        var e2Yr3: Float;
        var var1524: Bool;
        var var1504: LevelMap;
        var var1506: Int;
        var var1507: Int;
        var e2Cx2: Int;
        var e2Cx3: Float;
        var e2Xr: Float;
        var var1530: Float;
        var cx8: Int;
        var cx9: Float;
        var xr4: Float;
        var var1537: Float;
        var var1541: Bool;
        var is4: Bool;
        var var1572: Bool;
        var var1552: LevelMap;
        var e2Cx4: Int;
        var e2Cy2: Int;
        var wid31: Int;
        var e2Cx5: Int;
        var var1575: Int;
        var e2Cy3: Int;
        var var1588: Bool;
        var cx10: Int;
        var cx11: Float;
        var xr5: Float;
        var var1597: Int;
        var cy4: Int;
        var cy5: Float;
        var yr4: Float;
        var var1603: Float;
        var hei3: Float;
        var var1610: Int;
        var e2Cx6: Int;
        var e2Cx7: Float;
        var e2Xr2: Float;
        var var1619: Int;
        var e2Cy4: Int;
        var e2Cy5: Float;
        var e2Yr: Float;
        var var1624: Float;
        var e2Hei: Float;
        var var1630: Int;
        var var1631: Int;
        var var1632: Int;
        var var1633: Int;
        var var1634: Int;
        var var1636: LevelMap;
        var wid32: Int;
        var var1658: Bool;
        var wid33: Int;
        var var1672: LevelMap;
        var var1678: Array<Int>;
        var var1679: Int;
        var var1681: Int;
        var var1683: Int;
        var var1727: Bool;
        var var1729: LevelMap;
        var var1731: Int;
        var wid34: Int;
        var var1734: Int;
        var var1737: Bool;
        var fastSpots10: Array<SpotFlags>;
        var var1740: SpotFlags;
        var var1744: Int;
        var var1750: LevelMap;
        var wid35: Int;
        var var1772: Bool;
        var wid36: Int;
        var var1786: LevelMap;
        var var1792: Array<Int>;
        var var1793: Int;
        var var1795: Int;
        var var1797: Int;
        var var1841: Bool;
        var var1843: LevelMap;
        var var1845: Int;
        var wid37: Int;
        var var1848: Int;
        var var1851: Bool;
        var fastSpots11: Array<SpotFlags>;
        var var1854: SpotFlags;
        var var1858: Int;
        var var1864: Bool;
        var var1867: Int;
        var var1868: Int;
        var var1870: Int;
        var var1872: Int;
        var var1873: Bool;
        var var1874: Int;
        var var1875: Int;
        var var1876: Int;
        var var1877: Int;
        var var1881: Int;
        var var1885: Int;
        var var1886: Int;
        var var1887: Int;
        var var1888: Bool;
        var var1891: Int;
        var var1894: LevelMap;
        var wid38: Int;
        var var1916: Bool;
        var wid39: Int;
        var var1930: LevelMap;
        var var1936: Array<Int>;
        var var1937: Int;
        var var1939: Int;
        var var1941: Int;
        var var1985: Bool;
        var var1987: LevelMap;
        var var1989: Int;
        var wid40: Int;
        var var1992: Int;
        var var1995: Bool;
        var fastSpots12: Array<SpotFlags>;
        var var1998: SpotFlags;
        var var2002: Int;
        var var2008: Int;
        var var2014: Int;
        var var2017: LevelMap;
        var wid41: Int;
        var var2039: Bool;
        var wid42: Int;
        var var2053: LevelMap;
        var var2059: Array<Int>;
        var var2060: Int;
        var var2062: Int;
        var var2064: Int;
        var var2108: Bool;
        var var2110: LevelMap;
        var var2112: Int;
        var wid43: Int;
        var var2115: Int;
        var var2118: Bool;
        var fastSpots13: Array<SpotFlags>;
        var var2121: SpotFlags;
        var var2125: Int;
        var var2131: Int;
        var var2135: Int;
        var var2136: Int;
        var var2137: Int;
        var var2138: Int;
        var var2139: ((Int, Int) -> Bool);
        var var2143: Int;
        var var2144: Int;
        var var2146: Int;
        var var2148: Int;
        var var2149: Bool;
        var var2150: Int;
        var var2151: Int;
        var var2152: Int;
        var var2153: Int;
        var var2157: Int;
        var var2161: Int;
        var var2162: Int;
        var var2163: Int;
        var var2164: Bool;
        var var2167: Int;
        var var2169: Bool;
        var var2171: Int;
        var var2177: Int;
        var var2179: Bool;
        var var2181: Int;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1069547520)) {
            var onIt: Entity = null;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e._level != null) {
                    if (e._level == null) {
                        var15 = null;
                    } else {
                        var15 = e._level.map;
                    }
                    if (var15 != null) {
                        if (e._level == null) {
                            var87 = null;
                        } else {
                            var87 = e._level.map;
                        }
                        eCx = e.cx;
                        eCy = e.cy;
                        var91 = e.cy + 1;
                        if (eCx >= 0 && eCx < var87.wid && var91 >= 0 && var91 < var87.hei) {
                            wid2 = var87.wid;
                            var104 = var87.collisions[eCx + var91 * var87.wid] & 1 != 0;
                        } else {
                            var104 = true;
                        }
                        if (var104) {
                            eYr = e.yr;
                            if (e._level == null) {
                                var18 = null;
                            } else {
                                var18 = e._level.map;
                            }
                            var23 = e.xr;
                            eYr2 = e.yr;
                            var23 = var18.getGroundYr(e.cx, e.cy, var23, e.yr);
                            if (eYr >= var23 && e.dy == 0.0) {
                                var28 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var114 = null;
                                    } else {
                                        var114 = e._level.map;
                                    }
                                    var116 = e.cx;
                                    var117 = e.cy;
                                    var28 = var116 >= 0 && var116 < var114.wid && var117 >= 0 && var117 < var114.hei && var114.collisions[var116 + var117 * var114.wid] & 512 != 0;
                                } else {
                                    var28 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var114 = null;
                                } else {
                                    var114 = e._level.map;
                                }
                                var116 = e.cx;
                                var117 = e.cy;
                                var28 = var116 >= 0 && var116 < var114.wid && var117 >= 0 && var117 < var114.hei && var114.collisions[var116 + var117 * var114.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = false;
                }
                if (var28) {
                    eCx2 = e.cx;
                    eCx3 = e.cx;
                    var27 = e.xr;
                    var135 = (eCx3 + var27) * 24.0;
                    cx2 = this.cx;
                    var27 = this.cx;
                    xr2 = this.xr;
                    var27 += this.xr;
                    var27 *= 24.0;
                    var138 = var135 - var27;
                    var27 = (var138 < 0.0 ? -var138 : var138);
                    var33 = var27 <= 18.0;
                } else {
                    var33 = false;
                }
                if (var33 && e.cy == this.cy) {
                    is2 = Std.is(e, en.inter.Door);
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var39 = false;
                    } else {
                        if (this._level == null) {
                            var146 = null;
                        } else {
                            var146 = this._level.map;
                        }
                        eCx4 = e.cx;
                        eCy2 = e.cy;
                        if (eCx4 >= 0 && eCx4 < var146.wid && eCy2 >= 0 && eCy2 < var146.hei) {
                            wid5 = var146.wid;
                            var39 = var146.collisions[eCx4 + eCy2 * var146.wid] & 1 != 0;
                        } else {
                            var39 = true;
                        }
                    }
                    if (var39) {
                        eCx5 = e.cx;
                        var168 = e.cx - 1;
                        eCy3 = e.cy;
                        var178 = super.sightCheckCase(var168, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx3 = this.cx;
                        cx4 = this.cx;
                        var27 = this.xr;
                        var184 = Std.int((cx4 + var27) * 24.0 / 24.0);
                        cy2 = this.cy;
                        var27 = this.cy;
                        yr2 = this.yr;
                        var27 += this.yr;
                        var27 *= 24.0;
                        var27 -= this.hei * 0.5;
                        var27 /= 24.0;
                        var191 = Std.int(var27);
                        eCx6 = e.cx;
                        eCx7 = e.cx;
                        var43 = e.xr;
                        var197 = Std.int((eCx7 + var43) * 24.0 / 24.0);
                        eCy4 = e.cy;
                        var43 = e.cy;
                        eYr3 = e.yr;
                        var43 += e.yr;
                        var43 *= 24.0;
                        eHei = e.hei;
                        var43 -= e.hei * 0.5;
                        var43 /= 24.0;
                        var203 = Std.int(var43);
                        if (null != null) {
                            var204 = var184;
                            var205 = var191;
                            var206 = var197;
                            var46 = var203;
                            if (this._level == null) {
                                var208 = null;
                            } else {
                                var208 = this._level.map;
                            }
                            if (var184 >= 0 && var184 < var208.wid && var191 >= 0 && var191 < var208.hei) {
                                if (var184 >= 0 && var184 < var208.wid && var191 >= 0 && var191 < var208.hei) {
                                    wid3 = var208.wid;
                                    var227 = var208.collisions[var184 + var191 * var208.wid] & 1 != 0;
                                } else {
                                    var227 = true;
                                }
                                if (var227) {
                                    wid6 = var208.wid;
                                    if (var208.collisions[var184 + var191 * var208.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var241 = null;
                                            } else {
                                                var241 = this._level.map;
                                            }
                                            if (var184 >= 0 && var184 < var241.wid && var191 >= 0 && var191 < var241.hei) {
                                                var247 = var241.collisions;
                                                var248 = var241.wid;
                                                var250 = var184 + var191 * var248;
                                                var252 = var247[var250];
                                                if (var252 & 8 != 0) {
                                                    if (var184 < 0 || var184 >= var241.wid || var191 + 1 < 0 || var191 + 1 >= var241.hei || var241.collisions[var184 + (var191 + 1) * var241.wid] & 1 != 0) {
                                                        var51 = var184 >= 0 && var184 < var241.wid && var191 - 1 >= 0 && var191 - 1 < var241.hei && var241.collisions[var184 + (var191 - 1) * var241.wid] & 512 != 0;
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
                                        var241 = null;
                                    } else {
                                        var241 = this._level.map;
                                    }
                                    if (var184 >= 0 && var184 < var241.wid && var191 >= 0 && var191 < var241.hei) {
                                        var247 = var241.collisions;
                                        var248 = var241.wid;
                                        var250 = var184 + var191 * var248;
                                        var252 = var247[var250];
                                        if (var252 & 8 != 0) {
                                            if (var184 < 0 || var184 >= var241.wid || var191 + 1 < 0 || var191 + 1 >= var241.hei || var241.collisions[var184 + (var191 + 1) * var241.wid] & 1 != 0) {
                                                var51 = var184 >= 0 && var184 < var241.wid && var191 - 1 >= 0 && var191 - 1 < var241.hei && var241.collisions[var184 + (var191 - 1) * var241.wid] & 512 != 0;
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
                                    var295 = null;
                                } else {
                                    var295 = this._level.map;
                                }
                                var297 = cast(null, Int);
                                wid7 = var295.wid;
                                var300 = var184 + var191 * var295.wid;
                                if (var300 >= var295.fastSpots.length) {
                                    var53 = false;
                                } else {
                                    fastSpots2 = cast var295.fastSpots;
                                    var54 = var295.fastSpots[var300];
                                    if (var54 != null) {
                                        if (var297 > 31) {
                                            var307 = var54.high;
                                        } else {
                                            var307 = var54.low;
                                        }
                                        var53 = var307 & 1 << var297 != 0;
                                    } else {
                                        var53 = false;
                                    }
                                }
                            } else {
                                var53 = true;
                            }
                            if (var53) {
                                if (this._level == null) {
                                    var313 = null;
                                } else {
                                    var313 = this._level.map;
                                }
                                if (var197 >= 0 && var197 < var313.wid && var203 >= 0 && var203 < var313.hei) {
                                    if (var197 >= 0 && var197 < var313.wid && var203 >= 0 && var203 < var313.hei) {
                                        wid8 = var313.wid;
                                        var335 = var313.collisions[var197 + var203 * var313.wid] & 1 != 0;
                                    } else {
                                        var335 = true;
                                    }
                                    if (var335) {
                                        wid9 = var313.wid;
                                        if (var313.collisions[var197 + var203 * var313.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var30 = null;
                                                } else {
                                                    var30 = this._level.map;
                                                }
                                                if (var197 >= 0 && var197 < var30.wid && var203 >= 0 && var203 < var30.hei) {
                                                    var354 = var30.collisions;
                                                    var355 = var30.wid;
                                                    var357 = var197 + var203 * var355;
                                                    var359 = var354[var357];
                                                    if (var359 & 8 != 0) {
                                                        if (var197 < 0 || var197 >= var30.wid || var203 + 1 < 0 || var203 + 1 >= var30.hei || var30.collisions[var197 + (var203 + 1) * var30.wid] & 1 != 0) {
                                                            var55 = var197 >= 0 && var197 < var30.wid && var203 - 1 >= 0 && var203 - 1 < var30.hei && var30.collisions[var197 + (var203 - 1) * var30.wid] & 512 != 0;
                                                        } else {
                                                            var55 = true;
                                                        }
                                                    } else {
                                                        var55 = false;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = true;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = this._level.map;
                                        }
                                        if (var197 >= 0 && var197 < var30.wid && var203 >= 0 && var203 < var30.hei) {
                                            var354 = var30.collisions;
                                            var355 = var30.wid;
                                            var357 = var197 + var203 * var355;
                                            var359 = var354[var357];
                                            if (var359 & 8 != 0) {
                                                if (var197 < 0 || var197 >= var30.wid || var203 + 1 < 0 || var203 + 1 >= var30.hei || var30.collisions[var197 + (var203 + 1) * var30.wid] & 1 != 0) {
                                                    var55 = var197 >= 0 && var197 < var30.wid && var203 - 1 >= 0 && var203 - 1 < var30.hei && var30.collisions[var197 + (var203 - 1) * var30.wid] & 512 != 0;
                                                } else {
                                                    var55 = true;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                }
                                if (!var55) {
                                    if (this._level == null) {
                                        var404 = null;
                                    } else {
                                        var404 = this._level.map;
                                    }
                                    var406 = cast(null, Int);
                                    wid10 = var404.wid;
                                    var409 = var197 + var203 * var404.wid;
                                    if (var409 >= var404.fastSpots.length) {
                                        var56 = false;
                                    } else {
                                        fastSpots3 = cast var404.fastSpots;
                                        var414 = var404.fastSpots[var409];
                                        if (var414 != null) {
                                            if (var406 > 31) {
                                                var418 = var414.high;
                                            } else {
                                                var418 = var414.low;
                                            }
                                            var56 = var418 & 1 << var406 != 0;
                                        } else {
                                            var56 = false;
                                        }
                                    }
                                } else {
                                    var56 = true;
                                }
                                var423 = !var56;
                            } else {
                                var423 = true;
                            }
                            if (var423) {
                                var178 = false;
                            } else {
                                var426 = var203 - var191;
                                var427 = var197 - var184;
                                var429 = (var426 < 0 ? -var426 : var426);
                                var431 = (var427 < 0 ? -var427 : var427);
                                var432 = var429 > var431;
                                if (var429 > var431) {
                                    var204 = var191;
                                    var205 = var184;
                                    var206 = var203;
                                    var46 = var197;
                                }
                                if (var206 < var204) {
                                    var433 = var204;
                                    var204 = var206;
                                    var206 = var433;
                                    var434 = var205;
                                    var205 = var46;
                                    var46 = var434;
                                }
                                var435 = var206 - var204;
                                var436 = var46 - var205;
                                var438 = Math.floor((var46 - var205 < 0 ? -var436 : var436));
                                var442 = Math.floor(var435 / 2.0);
                                var60 = var205;
                                var61 = (var205 < var46 ? 1 : -1);
                                var443 = true;
                                if (var432) {
                                    var63 = var206 + 1;
                                    for (var444 in var204...var63) {
                                        if (this._level == null) {
                                            var446 = null;
                                        } else {
                                            var446 = this._level.map;
                                        }
                                        if (var60 >= 0 && var60 < var446.wid && var444 >= 0 && var444 < var446.hei) {
                                            if (var60 >= 0 && var60 < var446.wid && var444 >= 0 && var444 < var446.hei) {
                                                wid4 = var446.wid;
                                                var465 = var446.collisions[var60 + var444 * var446.wid] & 1 != 0;
                                            } else {
                                                var465 = true;
                                            }
                                            if (var465) {
                                                wid11 = var446.wid;
                                                if (var446.collisions[var60 + var444 * var446.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var479 = null;
                                                        } else {
                                                            var479 = this._level.map;
                                                        }
                                                        if (var60 >= 0 && var60 < var479.wid && var444 >= 0 && var444 < var479.hei) {
                                                            var485 = var479.collisions;
                                                            var486 = var479.wid;
                                                            var488 = var60 + var444 * var486;
                                                            var490 = var485[var488];
                                                            if (var490 & 8 != 0) {
                                                                if (var60 < 0 || var60 >= var479.wid || var444 + 1 < 0 || var444 + 1 >= var479.hei || var479.collisions[var60 + (var444 + 1) * var479.wid] & 1 != 0) {
                                                                    var69 = var60 >= 0 && var60 < var479.wid && var444 - 1 >= 0 && var444 - 1 < var479.hei && var479.collisions[var60 + (var444 - 1) * var479.wid] & 512 != 0;
                                                                } else {
                                                                    var69 = true;
                                                                }
                                                            } else {
                                                                var69 = false;
                                                            }
                                                        } else {
                                                            var69 = false;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = true;
                                                }
                                            } else {
                                                var69 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var479 = null;
                                                } else {
                                                    var479 = this._level.map;
                                                }
                                                if (var60 >= 0 && var60 < var479.wid && var444 >= 0 && var444 < var479.hei) {
                                                    var485 = var479.collisions;
                                                    var486 = var479.wid;
                                                    var488 = var60 + var444 * var486;
                                                    var490 = var485[var488];
                                                    if (var490 & 8 != 0) {
                                                        if (var60 < 0 || var60 >= var479.wid || var444 + 1 < 0 || var444 + 1 >= var479.hei || var479.collisions[var60 + (var444 + 1) * var479.wid] & 1 != 0) {
                                                            var69 = var60 >= 0 && var60 < var479.wid && var444 - 1 >= 0 && var444 - 1 < var479.hei && var479.collisions[var60 + (var444 - 1) * var479.wid] & 512 != 0;
                                                        } else {
                                                            var69 = true;
                                                        }
                                                    } else {
                                                        var69 = false;
                                                    }
                                                } else {
                                                    var69 = false;
                                                }
                                            } else {
                                                var69 = false;
                                            }
                                        }
                                        if (!var69) {
                                            if (this._level == null) {
                                                var533 = null;
                                            } else {
                                                var533 = this._level.map;
                                            }
                                            var535 = cast(null, Int);
                                            wid12 = var533.wid;
                                            var538 = var60 + var444 * var533.wid;
                                            if (var538 >= var533.fastSpots.length) {
                                                var71 = false;
                                            } else {
                                                fastSpots4 = cast var533.fastSpots;
                                                var543 = var533.fastSpots[var538];
                                                if (var543 != null) {
                                                    if (var535 > 31) {
                                                        var547 = var543.high;
                                                    } else {
                                                        var547 = var543.low;
                                                    }
                                                    var71 = var547 & 1 << var535 != 0;
                                                } else {
                                                    var71 = false;
                                                }
                                            }
                                        } else {
                                            var71 = true;
                                        }
                                        if (!var71) {
                                            var443 = false;
                                            break;
                                        }
                                        var553 = var442 - var438;
                                        var442 = var553;
                                        if (var553 < 0) {
                                            var60 += var61;
                                            var442 += var435;
                                        }
                                    }
                                } else {
                                    var559 = var206 + 1;
                                    for (var560 in var204...var559) {
                                        if (this._level == null) {
                                            var562 = null;
                                        } else {
                                            var562 = this._level.map;
                                        }
                                        if (var560 >= 0 && var560 < var562.wid && var60 >= 0 && var60 < var562.hei) {
                                            if (var560 >= 0 && var560 < var562.wid && var60 >= 0 && var60 < var562.hei) {
                                                wid13 = var562.wid;
                                                var584 = var562.collisions[var560 + var60 * var562.wid] & 1 != 0;
                                            } else {
                                                var584 = true;
                                            }
                                            if (var584) {
                                                wid14 = var562.wid;
                                                if (var562.collisions[var560 + var60 * var562.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var598 = null;
                                                        } else {
                                                            var598 = this._level.map;
                                                        }
                                                        if (var560 >= 0 && var560 < var598.wid && var60 >= 0 && var60 < var598.hei) {
                                                            var604 = var598.collisions;
                                                            var605 = var598.wid;
                                                            var607 = var560 + var60 * var605;
                                                            var609 = var604[var607];
                                                            if (var609 & 8 != 0) {
                                                                if (var560 < 0 || var560 >= var598.wid || var60 + 1 < 0 || var60 + 1 >= var598.hei || var598.collisions[var560 + (var60 + 1) * var598.wid] & 1 != 0) {
                                                                    var653 = var560 >= 0 && var560 < var598.wid && var60 - 1 >= 0 && var60 - 1 < var598.hei && var598.collisions[var560 + (var60 - 1) * var598.wid] & 512 != 0;
                                                                } else {
                                                                    var653 = true;
                                                                }
                                                            } else {
                                                                var653 = false;
                                                            }
                                                        } else {
                                                            var653 = false;
                                                        }
                                                    } else {
                                                        var653 = false;
                                                    }
                                                } else {
                                                    var653 = true;
                                                }
                                            } else {
                                                var653 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var598 = null;
                                                } else {
                                                    var598 = this._level.map;
                                                }
                                                if (var560 >= 0 && var560 < var598.wid && var60 >= 0 && var60 < var598.hei) {
                                                    var604 = var598.collisions;
                                                    var605 = var598.wid;
                                                    var607 = var560 + var60 * var605;
                                                    var609 = var604[var607];
                                                    if (var609 & 8 != 0) {
                                                        if (var560 < 0 || var560 >= var598.wid || var60 + 1 < 0 || var60 + 1 >= var598.hei || var598.collisions[var560 + (var60 + 1) * var598.wid] & 1 != 0) {
                                                            var653 = var560 >= 0 && var560 < var598.wid && var60 - 1 >= 0 && var60 - 1 < var598.hei && var598.collisions[var560 + (var60 - 1) * var598.wid] & 512 != 0;
                                                        } else {
                                                            var653 = true;
                                                        }
                                                    } else {
                                                        var653 = false;
                                                    }
                                                } else {
                                                    var653 = false;
                                                }
                                            } else {
                                                var653 = false;
                                            }
                                        }
                                        if (!var653) {
                                            if (this._level == null) {
                                                var655 = null;
                                            } else {
                                                var655 = this._level.map;
                                            }
                                            var657 = cast(null, Int);
                                            wid15 = var655.wid;
                                            var660 = var560 + var60 * var655.wid;
                                            if (var660 >= var655.fastSpots.length) {
                                                var663 = false;
                                            } else {
                                                fastSpots5 = cast var655.fastSpots;
                                                var666 = var655.fastSpots[var660];
                                                if (var666 != null) {
                                                    if (var657 > 31) {
                                                        var670 = var666.high;
                                                    } else {
                                                        var670 = var666.low;
                                                    }
                                                    var663 = var670 & 1 << var657 != 0;
                                                } else {
                                                    var663 = false;
                                                }
                                            }
                                        } else {
                                            var663 = true;
                                        }
                                        if (!var663) {
                                            var443 = false;
                                            break;
                                        }
                                        var676 = var442 - var438;
                                        var442 = var676;
                                        if (var676 < 0) {
                                            var60 += var61;
                                            var442 += var435;
                                        }
                                    }
                                }
                                var178 = var443;
                            }
                        } else {
                            var680 = var184;
                            var681 = var191;
                            var682 = var197;
                            var683 = var203;
                            if (false) {
                                var72 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var72 = this.isPositionEmpty;
                            }
                            if (var72(var184, var191) && var72(var197, var203)) {
                                var687 = var203 - var191;
                                var688 = var197 - var184;
                                var690 = (var687 < 0 ? -var687 : var687);
                                var692 = (var688 < 0 ? -var688 : var688);
                                var693 = var690 > var692;
                                if (var690 > var692) {
                                    var680 = var191;
                                    var681 = var184;
                                    var682 = var203;
                                    var683 = var197;
                                }
                                if (var682 < var680) {
                                    var694 = var680;
                                    var680 = var682;
                                    var682 = var694;
                                    var695 = var681;
                                    var681 = var683;
                                    var683 = var695;
                                }
                                var696 = var682 - var680;
                                var697 = var683 - var681;
                                var701 = Math.floor((var683 - var681 < 0 ? -var697 : var697));
                                var705 = Math.floor(var696 / 2.0);
                                var706 = var681;
                                var707 = (var681 < var683 ? 1 : -1);
                                var708 = true;
                                if (var693) {
                                    var711 = var682 + 1;
                                    for (var712 in var680...var711) {
                                        var713 = var72(var706, var712);
                                        if (!var713) {
                                            var708 = false;
                                            break;
                                        }
                                        var715 = var705 - var701;
                                        var705 = var715;
                                        if (var715 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                } else {
                                    var721 = var682 + 1;
                                    for (var722 in var680...var721) {
                                        var723 = var72(var722, var706);
                                        if (!var723) {
                                            var708 = false;
                                            break;
                                        }
                                        var725 = var705 - var701;
                                        var705 = var725;
                                        if (var725 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                }
                                var178 = var708;
                            } else {
                                var178 = false;
                            }
                        }
                    }
                } else {
                    var178 = false;
                }
                if (var178) {
                    onIt = e;
                    break;
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
                if (e1._level != null) {
                    if (e1._level == null) {
                        var742 = null;
                    } else {
                        var742 = e1._level.map;
                    }
                    if (var742 != null) {
                        if (e1._level == null) {
                            var745 = null;
                        } else {
                            var745 = e1._level.map;
                        }
                        e1Cx = e1.cx;
                        e1Cy = e1.cy;
                        var750 = e1.cy + 1;
                        if (e1Cx >= 0 && e1Cx < var745.wid && var750 >= 0 && var750 < var745.hei) {
                            wid16 = var745.wid;
                            var767 = var745.collisions[e1Cx + var750 * var745.wid] & 1 != 0;
                        } else {
                            var767 = true;
                        }
                        if (var767) {
                            e1Yr2 = e1.yr;
                            if (e1._level == null) {
                                var770 = null;
                            } else {
                                var770 = e1._level.map;
                            }
                            var27 = e1.xr;
                            e1Yr3 = e1.yr;
                            var27 = var770.getGroundYr(e1.cx, e1.cy, var27, e1.yr);
                            if (e1Yr2 >= var27 && e1.dy == 0.0) {
                                var802 = true;
                            } else {
                                if (!e1.ignoreSlopes && Math.abs(e1.dy) < 0.1) {
                                    if (e1._level == null) {
                                        var782 = null;
                                    } else {
                                        var782 = e1._level.map;
                                    }
                                    var784 = e1.cx;
                                    var785 = e1.cy;
                                    var802 = var784 >= 0 && var784 < var782.wid && var785 >= 0 && var785 < var782.hei && var782.collisions[var784 + var785 * var782.wid] & 512 != 0;
                                } else {
                                    var802 = false;
                                }
                            }
                        } else {
                            if (!e1.ignoreSlopes && Math.abs(e1.dy) < 0.1) {
                                if (e1._level == null) {
                                    var782 = null;
                                } else {
                                    var782 = e1._level.map;
                                }
                                var784 = e1.cx;
                                var785 = e1.cy;
                                var802 = var784 >= 0 && var784 < var782.wid && var785 >= 0 && var785 < var782.hei && var782.collisions[var784 + var785 * var782.wid] & 512 != 0;
                            } else {
                                var802 = false;
                            }
                        }
                    } else {
                        var802 = false;
                    }
                } else {
                    var802 = false;
                }
                if (var802) {
                    e1Cx2 = e1.cx;
                    e1Cx3 = e1.cx;
                    var43 = e1.xr;
                    var806 = (e1Cx3 + var43) * 24.0;
                    cx5 = this.cx;
                    var43 = this.cx;
                    xr3 = this.xr;
                    var43 += this.xr;
                    var43 *= 24.0;
                    var810 = var806 - var43;
                    var43 = (var810 < 0.0 ? -var810 : var810);
                    var813 = var43 <= 18.0;
                } else {
                    var813 = false;
                }
                if (var813 && e1.cy == this.cy) {
                    is3 = Std.is(e1, en.inter.Door);
                    if (!is3 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var844 = false;
                    } else {
                        if (this._level == null) {
                            var824 = null;
                        } else {
                            var824 = this._level.map;
                        }
                        e1Cx4 = e1.cx;
                        e1Cy2 = e1.cy;
                        if (e1Cx4 >= 0 && e1Cx4 < var824.wid && e1Cy2 >= 0 && e1Cy2 < var824.hei) {
                            wid17 = var824.wid;
                            var844 = var824.collisions[e1Cx4 + e1Cy2 * var824.wid] & 1 != 0;
                        } else {
                            var844 = true;
                        }
                    }
                    if (var844) {
                        e1Cx5 = e1.cx;
                        var847 = e1.cx - 1;
                        e1Cy3 = e1.cy;
                        var860 = super.sightCheckCase(var847, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        cx6 = this.cx;
                        cx7 = this.cx;
                        var43 = this.xr;
                        var866 = Std.int((cx7 + var43) * 24.0 / 24.0);
                        cy3 = this.cy;
                        var43 = this.cy;
                        yr3 = this.yr;
                        var43 += this.yr;
                        var43 *= 24.0;
                        hei2 = this.hei;
                        var43 -= this.hei * 0.5;
                        var43 /= 24.0;
                        var874 = Std.int(var43);
                        e1Cx6 = e1.cx;
                        e1Cx7 = e1.cx;
                        e1Xr = e1.xr;
                        var883 = Std.int((e1Cx7 + e1.xr) * 24.0 / 24.0);
                        e1Cy4 = e1.cy;
                        e1Cy5 = e1.cy;
                        e1Yr = e1.yr;
                        var888 = (e1Cy5 + e1.yr) * 24.0;
                        e1Hei = e1.hei;
                        var894 = Std.int((var888 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var895 = var866;
                            var896 = var874;
                            var897 = var883;
                            var898 = var894;
                            if (this._level == null) {
                                var900 = null;
                            } else {
                                var900 = this._level.map;
                            }
                            if (var866 >= 0 && var866 < var900.wid && var874 >= 0 && var874 < var900.hei) {
                                if (var866 >= 0 && var866 < var900.wid && var874 >= 0 && var874 < var900.hei) {
                                    wid18 = var900.wid;
                                    var922 = var900.collisions[var866 + var874 * var900.wid] & 1 != 0;
                                } else {
                                    var922 = true;
                                }
                                if (var922) {
                                    wid19 = var900.wid;
                                    if (var900.collisions[var866 + var874 * var900.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var936 = null;
                                            } else {
                                                var936 = this._level.map;
                                            }
                                            if (var866 >= 0 && var866 < var936.wid && var874 >= 0 && var874 < var936.hei) {
                                                var942 = var936.collisions;
                                                var943 = var936.wid;
                                                var945 = var866 + var874 * var943;
                                                var947 = var942[var945];
                                                if (var947 & 8 != 0) {
                                                    if (var866 < 0 || var866 >= var936.wid || var874 + 1 < 0 || var874 + 1 >= var936.hei || var936.collisions[var866 + (var874 + 1) * var936.wid] & 1 != 0) {
                                                        var991 = var866 >= 0 && var866 < var936.wid && var874 - 1 >= 0 && var874 - 1 < var936.hei && var936.collisions[var866 + (var874 - 1) * var936.wid] & 512 != 0;
                                                    } else {
                                                        var991 = true;
                                                    }
                                                } else {
                                                    var991 = false;
                                                }
                                            } else {
                                                var991 = false;
                                            }
                                        } else {
                                            var991 = false;
                                        }
                                    } else {
                                        var991 = true;
                                    }
                                } else {
                                    var991 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var936 = null;
                                    } else {
                                        var936 = this._level.map;
                                    }
                                    if (var866 >= 0 && var866 < var936.wid && var874 >= 0 && var874 < var936.hei) {
                                        var942 = var936.collisions;
                                        var943 = var936.wid;
                                        var945 = var866 + var874 * var943;
                                        var947 = var942[var945];
                                        if (var947 & 8 != 0) {
                                            if (var866 < 0 || var866 >= var936.wid || var874 + 1 < 0 || var874 + 1 >= var936.hei || var936.collisions[var866 + (var874 + 1) * var936.wid] & 1 != 0) {
                                                var991 = var866 >= 0 && var866 < var936.wid && var874 - 1 >= 0 && var874 - 1 < var936.hei && var936.collisions[var866 + (var874 - 1) * var936.wid] & 512 != 0;
                                            } else {
                                                var991 = true;
                                            }
                                        } else {
                                            var991 = false;
                                        }
                                    } else {
                                        var991 = false;
                                    }
                                } else {
                                    var991 = false;
                                }
                            }
                            if (!var991) {
                                if (this._level == null) {
                                    var993 = null;
                                } else {
                                    var993 = this._level.map;
                                }
                                var995 = cast(null, Int);
                                wid20 = var993.wid;
                                var998 = var866 + var874 * var993.wid;
                                if (var998 >= var993.fastSpots.length) {
                                    var1001 = false;
                                } else {
                                    fastSpots6 = cast var993.fastSpots;
                                    var1004 = var993.fastSpots[var998];
                                    if (var1004 != null) {
                                        if (var995 > 31) {
                                            var1008 = var1004.high;
                                        } else {
                                            var1008 = var1004.low;
                                        }
                                        var1001 = var1008 & 1 << var995 != 0;
                                    } else {
                                        var1001 = false;
                                    }
                                }
                            } else {
                                var1001 = true;
                            }
                            if (var1001) {
                                if (this._level == null) {
                                    var1014 = null;
                                } else {
                                    var1014 = this._level.map;
                                }
                                if (var883 >= 0 && var883 < var1014.wid && var894 >= 0 && var894 < var1014.hei) {
                                    if (var883 >= 0 && var883 < var1014.wid && var894 >= 0 && var894 < var1014.hei) {
                                        wid21 = var1014.wid;
                                        var1036 = var1014.collisions[var883 + var894 * var1014.wid] & 1 != 0;
                                    } else {
                                        var1036 = true;
                                    }
                                    if (var1036) {
                                        wid22 = var1014.wid;
                                        if (var1014.collisions[var883 + var894 * var1014.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1050 = null;
                                                } else {
                                                    var1050 = this._level.map;
                                                }
                                                if (var883 >= 0 && var883 < var1050.wid && var894 >= 0 && var894 < var1050.hei) {
                                                    var1056 = var1050.collisions;
                                                    var1057 = var1050.wid;
                                                    var1059 = var883 + var894 * var1057;
                                                    var1061 = var1056[var1059];
                                                    if (var1061 & 8 != 0) {
                                                        if (var883 < 0 || var883 >= var1050.wid || var894 + 1 < 0 || var894 + 1 >= var1050.hei || var1050.collisions[var883 + (var894 + 1) * var1050.wid] & 1 != 0) {
                                                            var1105 = var883 >= 0 && var883 < var1050.wid && var894 - 1 >= 0 && var894 - 1 < var1050.hei && var1050.collisions[var883 + (var894 - 1) * var1050.wid] & 512 != 0;
                                                        } else {
                                                            var1105 = true;
                                                        }
                                                    } else {
                                                        var1105 = false;
                                                    }
                                                } else {
                                                    var1105 = false;
                                                }
                                            } else {
                                                var1105 = false;
                                            }
                                        } else {
                                            var1105 = true;
                                        }
                                    } else {
                                        var1105 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1050 = null;
                                        } else {
                                            var1050 = this._level.map;
                                        }
                                        if (var883 >= 0 && var883 < var1050.wid && var894 >= 0 && var894 < var1050.hei) {
                                            var1056 = var1050.collisions;
                                            var1057 = var1050.wid;
                                            var1059 = var883 + var894 * var1057;
                                            var1061 = var1056[var1059];
                                            if (var1061 & 8 != 0) {
                                                if (var883 < 0 || var883 >= var1050.wid || var894 + 1 < 0 || var894 + 1 >= var1050.hei || var1050.collisions[var883 + (var894 + 1) * var1050.wid] & 1 != 0) {
                                                    var1105 = var883 >= 0 && var883 < var1050.wid && var894 - 1 >= 0 && var894 - 1 < var1050.hei && var1050.collisions[var883 + (var894 - 1) * var1050.wid] & 512 != 0;
                                                } else {
                                                    var1105 = true;
                                                }
                                            } else {
                                                var1105 = false;
                                            }
                                        } else {
                                            var1105 = false;
                                        }
                                    } else {
                                        var1105 = false;
                                    }
                                }
                                if (!var1105) {
                                    if (this._level == null) {
                                        var1107 = null;
                                    } else {
                                        var1107 = this._level.map;
                                    }
                                    var1109 = cast(null, Int);
                                    wid23 = var1107.wid;
                                    var1112 = var883 + var894 * var1107.wid;
                                    if (var1112 >= var1107.fastSpots.length) {
                                        var1115 = false;
                                    } else {
                                        fastSpots7 = cast var1107.fastSpots;
                                        var1118 = var1107.fastSpots[var1112];
                                        if (var1118 != null) {
                                            if (var1109 > 31) {
                                                var1122 = var1118.high;
                                            } else {
                                                var1122 = var1118.low;
                                            }
                                            var1115 = var1122 & 1 << var1109 != 0;
                                        } else {
                                            var1115 = false;
                                        }
                                    }
                                } else {
                                    var1115 = true;
                                }
                                var1128 = !var1115;
                            } else {
                                var1128 = true;
                            }
                            if (var1128) {
                                var860 = false;
                            } else {
                                var1131 = var894 - var874;
                                var1132 = var883 - var866;
                                var1134 = (var1131 < 0 ? -var1131 : var1131);
                                var1136 = (var1132 < 0 ? -var1132 : var1132);
                                var1137 = var1134 > var1136;
                                if (var1134 > var1136) {
                                    var895 = var874;
                                    var896 = var866;
                                    var897 = var894;
                                    var898 = var883;
                                }
                                if (var897 < var895) {
                                    var1138 = var895;
                                    var895 = var897;
                                    var897 = var1138;
                                    var1139 = var896;
                                    var896 = var898;
                                    var898 = var1139;
                                }
                                var1140 = var897 - var895;
                                var1141 = var898 - var896;
                                var1145 = Math.floor((var898 - var896 < 0 ? -var1141 : var1141));
                                var1149 = Math.floor(var1140 / 2.0);
                                var1150 = var896;
                                var1151 = (var896 < var898 ? 1 : -1);
                                var1152 = true;
                                if (var1137) {
                                    var1155 = var897 + 1;
                                    for (var1156 in var895...var1155) {
                                        if (this._level == null) {
                                            var1158 = null;
                                        } else {
                                            var1158 = this._level.map;
                                        }
                                        if (var1150 >= 0 && var1150 < var1158.wid && var1156 >= 0 && var1156 < var1158.hei) {
                                            if (var1150 >= 0 && var1150 < var1158.wid && var1156 >= 0 && var1156 < var1158.hei) {
                                                wid24 = var1158.wid;
                                                var1180 = var1158.collisions[var1150 + var1156 * var1158.wid] & 1 != 0;
                                            } else {
                                                var1180 = true;
                                            }
                                            if (var1180) {
                                                wid25 = var1158.wid;
                                                if (var1158.collisions[var1150 + var1156 * var1158.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var1194 = null;
                                                        } else {
                                                            var1194 = this._level.map;
                                                        }
                                                        if (var1150 >= 0 && var1150 < var1194.wid && var1156 >= 0 && var1156 < var1194.hei) {
                                                            var1200 = var1194.collisions;
                                                            var1201 = var1194.wid;
                                                            var1203 = var1150 + var1156 * var1201;
                                                            var1205 = var1200[var1203];
                                                            if (var1205 & 8 != 0) {
                                                                if (var1150 < 0 || var1150 >= var1194.wid || var1156 + 1 < 0 || var1156 + 1 >= var1194.hei || var1194.collisions[var1150 + (var1156 + 1) * var1194.wid] & 1 != 0) {
                                                                    var1249 = var1150 >= 0 && var1150 < var1194.wid && var1156 - 1 >= 0 && var1156 - 1 < var1194.hei && var1194.collisions[var1150 + (var1156 - 1) * var1194.wid] & 512 != 0;
                                                                } else {
                                                                    var1249 = true;
                                                                }
                                                            } else {
                                                                var1249 = false;
                                                            }
                                                        } else {
                                                            var1249 = false;
                                                        }
                                                    } else {
                                                        var1249 = false;
                                                    }
                                                } else {
                                                    var1249 = true;
                                                }
                                            } else {
                                                var1249 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1194 = null;
                                                } else {
                                                    var1194 = this._level.map;
                                                }
                                                if (var1150 >= 0 && var1150 < var1194.wid && var1156 >= 0 && var1156 < var1194.hei) {
                                                    var1200 = var1194.collisions;
                                                    var1201 = var1194.wid;
                                                    var1203 = var1150 + var1156 * var1201;
                                                    var1205 = var1200[var1203];
                                                    if (var1205 & 8 != 0) {
                                                        if (var1150 < 0 || var1150 >= var1194.wid || var1156 + 1 < 0 || var1156 + 1 >= var1194.hei || var1194.collisions[var1150 + (var1156 + 1) * var1194.wid] & 1 != 0) {
                                                            var1249 = var1150 >= 0 && var1150 < var1194.wid && var1156 - 1 >= 0 && var1156 - 1 < var1194.hei && var1194.collisions[var1150 + (var1156 - 1) * var1194.wid] & 512 != 0;
                                                        } else {
                                                            var1249 = true;
                                                        }
                                                    } else {
                                                        var1249 = false;
                                                    }
                                                } else {
                                                    var1249 = false;
                                                }
                                            } else {
                                                var1249 = false;
                                            }
                                        }
                                        if (!var1249) {
                                            if (this._level == null) {
                                                var1251 = null;
                                            } else {
                                                var1251 = this._level.map;
                                            }
                                            var1253 = cast(null, Int);
                                            wid26 = var1251.wid;
                                            var1256 = var1150 + var1156 * var1251.wid;
                                            if (var1256 >= var1251.fastSpots.length) {
                                                var1259 = false;
                                            } else {
                                                fastSpots8 = cast var1251.fastSpots;
                                                var1262 = var1251.fastSpots[var1256];
                                                if (var1262 != null) {
                                                    if (var1253 > 31) {
                                                        var1266 = var1262.high;
                                                    } else {
                                                        var1266 = var1262.low;
                                                    }
                                                    var1259 = var1266 & 1 << var1253 != 0;
                                                } else {
                                                    var1259 = false;
                                                }
                                            }
                                        } else {
                                            var1259 = true;
                                        }
                                        if (!var1259) {
                                            var1152 = false;
                                            break;
                                        }
                                        var1272 = var1149 - var1145;
                                        var1149 = var1272;
                                        if (var1272 < 0) {
                                            var1150 += var1151;
                                            var1149 += var1140;
                                        }
                                    }
                                } else {
                                    var1278 = var897 + 1;
                                    for (var1279 in var895...var1278) {
                                        if (this._level == null) {
                                            var1281 = null;
                                        } else {
                                            var1281 = this._level.map;
                                        }
                                        if (var1279 >= 0 && var1279 < var1281.wid && var1150 >= 0 && var1150 < var1281.hei) {
                                            if (var1279 >= 0 && var1279 < var1281.wid && var1150 >= 0 && var1150 < var1281.hei) {
                                                wid27 = var1281.wid;
                                                var1303 = var1281.collisions[var1279 + var1150 * var1281.wid] & 1 != 0;
                                            } else {
                                                var1303 = true;
                                            }
                                            if (var1303) {
                                                wid28 = var1281.wid;
                                                if (var1281.collisions[var1279 + var1150 * var1281.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var1317 = null;
                                                        } else {
                                                            var1317 = this._level.map;
                                                        }
                                                        if (var1279 >= 0 && var1279 < var1317.wid && var1150 >= 0 && var1150 < var1317.hei) {
                                                            var1323 = var1317.collisions;
                                                            var1324 = var1317.wid;
                                                            var1326 = var1279 + var1150 * var1324;
                                                            var1328 = var1323[var1326];
                                                            if (var1328 & 8 != 0) {
                                                                if (var1279 < 0 || var1279 >= var1317.wid || var1150 + 1 < 0 || var1150 + 1 >= var1317.hei || var1317.collisions[var1279 + (var1150 + 1) * var1317.wid] & 1 != 0) {
                                                                    var1372 = var1279 >= 0 && var1279 < var1317.wid && var1150 - 1 >= 0 && var1150 - 1 < var1317.hei && var1317.collisions[var1279 + (var1150 - 1) * var1317.wid] & 512 != 0;
                                                                } else {
                                                                    var1372 = true;
                                                                }
                                                            } else {
                                                                var1372 = false;
                                                            }
                                                        } else {
                                                            var1372 = false;
                                                        }
                                                    } else {
                                                        var1372 = false;
                                                    }
                                                } else {
                                                    var1372 = true;
                                                }
                                            } else {
                                                var1372 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1317 = null;
                                                } else {
                                                    var1317 = this._level.map;
                                                }
                                                if (var1279 >= 0 && var1279 < var1317.wid && var1150 >= 0 && var1150 < var1317.hei) {
                                                    var1323 = var1317.collisions;
                                                    var1324 = var1317.wid;
                                                    var1326 = var1279 + var1150 * var1324;
                                                    var1328 = var1323[var1326];
                                                    if (var1328 & 8 != 0) {
                                                        if (var1279 < 0 || var1279 >= var1317.wid || var1150 + 1 < 0 || var1150 + 1 >= var1317.hei || var1317.collisions[var1279 + (var1150 + 1) * var1317.wid] & 1 != 0) {
                                                            var1372 = var1279 >= 0 && var1279 < var1317.wid && var1150 - 1 >= 0 && var1150 - 1 < var1317.hei && var1317.collisions[var1279 + (var1150 - 1) * var1317.wid] & 512 != 0;
                                                        } else {
                                                            var1372 = true;
                                                        }
                                                    } else {
                                                        var1372 = false;
                                                    }
                                                } else {
                                                    var1372 = false;
                                                }
                                            } else {
                                                var1372 = false;
                                            }
                                        }
                                        if (!var1372) {
                                            if (this._level == null) {
                                                var1374 = null;
                                            } else {
                                                var1374 = this._level.map;
                                            }
                                            var1376 = cast(null, Int);
                                            wid29 = var1374.wid;
                                            var1379 = var1279 + var1150 * var1374.wid;
                                            if (var1379 >= var1374.fastSpots.length) {
                                                var1382 = false;
                                            } else {
                                                fastSpots9 = cast var1374.fastSpots;
                                                var1385 = var1374.fastSpots[var1379];
                                                if (var1385 != null) {
                                                    if (var1376 > 31) {
                                                        var1389 = var1385.high;
                                                    } else {
                                                        var1389 = var1385.low;
                                                    }
                                                    var1382 = var1389 & 1 << var1376 != 0;
                                                } else {
                                                    var1382 = false;
                                                }
                                            }
                                        } else {
                                            var1382 = true;
                                        }
                                        if (!var1382) {
                                            var1152 = false;
                                            break;
                                        }
                                        var1395 = var1149 - var1145;
                                        var1149 = var1395;
                                        if (var1395 < 0) {
                                            var1150 += var1151;
                                            var1149 += var1140;
                                        }
                                    }
                                }
                                var860 = var1152;
                            }
                        } else {
                            var1399 = var866;
                            var1400 = var874;
                            var1401 = var883;
                            var1402 = var894;
                            if (false) {
                                var1403 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var1403 = this.isPositionEmpty;
                            }
                            if (var1403(var866, var874) && var1403(var883, var894)) {
                                var1407 = var894 - var874;
                                var1408 = var883 - var866;
                                var1410 = (var1407 < 0 ? -var1407 : var1407);
                                var1412 = (var1408 < 0 ? -var1408 : var1408);
                                var1413 = var1410 > var1412;
                                if (var1410 > var1412) {
                                    var1399 = var874;
                                    var1400 = var866;
                                    var1401 = var894;
                                    var1402 = var883;
                                }
                                if (var1401 < var1399) {
                                    var1414 = var1399;
                                    var1399 = var1401;
                                    var1401 = var1414;
                                    var1415 = var1400;
                                    var1400 = var1402;
                                    var1402 = var1415;
                                }
                                var1416 = var1401 - var1399;
                                var1417 = var1402 - var1400;
                                var1421 = Math.floor((var1402 - var1400 < 0 ? -var1417 : var1417));
                                var1425 = Math.floor(var1416 / 2.0);
                                var1426 = var1400;
                                var1427 = (var1400 < var1402 ? 1 : -1);
                                var1428 = true;
                                if (var1413) {
                                    var1431 = var1401 + 1;
                                    for (var1432 in var1399...var1431) {
                                        var1433 = var1403(var1426, var1432);
                                        if (!var1433) {
                                            var1428 = false;
                                            break;
                                        }
                                        var1435 = var1425 - var1421;
                                        var1425 = var1435;
                                        if (var1435 < 0) {
                                            var1426 += var1427;
                                            var1425 += var1416;
                                        }
                                    }
                                } else {
                                    var1441 = var1401 + 1;
                                    for (var1442 in var1399...var1441) {
                                        var1443 = var1403(var1442, var1426);
                                        if (!var1443) {
                                            var1428 = false;
                                            break;
                                        }
                                        var1445 = var1425 - var1421;
                                        var1425 = var1445;
                                        if (var1445 < 0) {
                                            var1426 += var1427;
                                            var1425 += var1416;
                                        }
                                    }
                                }
                                var860 = var1428;
                            } else {
                                var860 = false;
                            }
                        }
                    }
                } else {
                    var860 = false;
                }
                if (var860) {
                    onIt = e1;
                    break;
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40423) : Array<pow.PolloPower>)) {
                if (e2._level != null) {
                    if (e2._level == null) {
                        var1462 = null;
                    } else {
                        var1462 = e2._level.map;
                    }
                    if (var1462 != null) {
                        if (e2._level == null) {
                            var1465 = null;
                        } else {
                            var1465 = e2._level.map;
                        }
                        e2Cx = e2.cx;
                        e2Cy = e2.cy;
                        var1470 = e2.cy + 1;
                        if (e2Cx >= 0 && e2Cx < var1465.wid && var1470 >= 0 && var1470 < var1465.hei) {
                            wid30 = var1465.wid;
                            var1487 = var1465.collisions[e2Cx + var1470 * var1465.wid] & 1 != 0;
                        } else {
                            var1487 = true;
                        }
                        if (var1487) {
                            e2Yr2 = e2.yr;
                            if (e2._level == null) {
                                var1490 = null;
                            } else {
                                var1490 = e2._level.map;
                            }
                            var43 = e2.xr;
                            e2Yr3 = e2.yr;
                            var43 = var1490.getGroundYr(e2.cx, e2.cy, var43, e2.yr);
                            if (e2Yr2 >= var43 && e2.dy == 0.0) {
                                var1524 = true;
                            } else {
                                if (!e2.ignoreSlopes && Math.abs(e2.dy) < 0.1) {
                                    if (e2._level == null) {
                                        var1504 = null;
                                    } else {
                                        var1504 = e2._level.map;
                                    }
                                    var1506 = e2.cx;
                                    var1507 = e2.cy;
                                    var1524 = var1506 >= 0 && var1506 < var1504.wid && var1507 >= 0 && var1507 < var1504.hei && var1504.collisions[var1506 + var1507 * var1504.wid] & 512 != 0;
                                } else {
                                    var1524 = false;
                                }
                            }
                        } else {
                            if (!e2.ignoreSlopes && Math.abs(e2.dy) < 0.1) {
                                if (e2._level == null) {
                                    var1504 = null;
                                } else {
                                    var1504 = e2._level.map;
                                }
                                var1506 = e2.cx;
                                var1507 = e2.cy;
                                var1524 = var1506 >= 0 && var1506 < var1504.wid && var1507 >= 0 && var1507 < var1504.hei && var1504.collisions[var1506 + var1507 * var1504.wid] & 512 != 0;
                            } else {
                                var1524 = false;
                            }
                        }
                    } else {
                        var1524 = false;
                    }
                } else {
                    var1524 = false;
                }
                if (var1524) {
                    e2Cx2 = e2.cx;
                    e2Cx3 = e2.cx;
                    e2Xr = e2.xr;
                    var1530 = (e2Cx3 + e2.xr) * 24.0;
                    cx8 = this.cx;
                    cx9 = this.cx;
                    xr4 = this.xr;
                    var1537 = var1530 - (cx9 + this.xr) * 24.0;
                    var1541 = (var1537 < 0.0 ? -var1537 : var1537) <= 18.0;
                } else {
                    var1541 = false;
                }
                if (var1541 && e2.cy == this.cy) {
                    is4 = Std.is(e2, en.inter.Door);
                    if (!is4 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        var1572 = false;
                    } else {
                        if (this._level == null) {
                            var1552 = null;
                        } else {
                            var1552 = this._level.map;
                        }
                        e2Cx4 = e2.cx;
                        e2Cy2 = e2.cy;
                        if (e2Cx4 >= 0 && e2Cx4 < var1552.wid && e2Cy2 >= 0 && e2Cy2 < var1552.hei) {
                            wid31 = var1552.wid;
                            var1572 = var1552.collisions[e2Cx4 + e2Cy2 * var1552.wid] & 1 != 0;
                        } else {
                            var1572 = true;
                        }
                    }
                    if (var1572) {
                        e2Cx5 = e2.cx;
                        var1575 = e2.cx - 1;
                        e2Cy3 = e2.cy;
                        var1588 = super.sightCheckCase(var1575, e2.cy, false, null) || super.sightCheckCase(e2.cx + 1, e2.cy, false, null);
                    } else {
                        cx10 = this.cx;
                        cx11 = this.cx;
                        xr5 = this.xr;
                        var1597 = Std.int((cx11 + this.xr) * 24.0 / 24.0);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr4 = this.yr;
                        var1603 = (cy5 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var1610 = Std.int((var1603 - this.hei * 0.5) / 24.0);
                        e2Cx6 = e2.cx;
                        e2Cx7 = e2.cx;
                        e2Xr2 = e2.xr;
                        var1619 = Std.int((e2Cx7 + e2.xr) * 24.0 / 24.0);
                        e2Cy4 = e2.cy;
                        e2Cy5 = e2.cy;
                        e2Yr = e2.yr;
                        var1624 = (e2Cy5 + e2.yr) * 24.0;
                        e2Hei = e2.hei;
                        var1630 = Std.int((var1624 - e2.hei * 0.5) / 24.0);
                        if (null != null) {
                            var1631 = var1597;
                            var1632 = var1610;
                            var1633 = var1619;
                            var1634 = var1630;
                            if (this._level == null) {
                                var1636 = null;
                            } else {
                                var1636 = this._level.map;
                            }
                            if (var1597 >= 0 && var1597 < var1636.wid && var1610 >= 0 && var1610 < var1636.hei) {
                                if (var1597 >= 0 && var1597 < var1636.wid && var1610 >= 0 && var1610 < var1636.hei) {
                                    wid32 = var1636.wid;
                                    var1658 = var1636.collisions[var1597 + var1610 * var1636.wid] & 1 != 0;
                                } else {
                                    var1658 = true;
                                }
                                if (var1658) {
                                    wid33 = var1636.wid;
                                    if (var1636.collisions[var1597 + var1610 * var1636.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var1672 = null;
                                            } else {
                                                var1672 = this._level.map;
                                            }
                                            if (var1597 >= 0 && var1597 < var1672.wid && var1610 >= 0 && var1610 < var1672.hei) {
                                                var1678 = var1672.collisions;
                                                var1679 = var1672.wid;
                                                var1681 = var1597 + var1610 * var1679;
                                                var1683 = var1678[var1681];
                                                if (var1683 & 8 != 0) {
                                                    if (var1597 < 0 || var1597 >= var1672.wid || var1610 + 1 < 0 || var1610 + 1 >= var1672.hei || var1672.collisions[var1597 + (var1610 + 1) * var1672.wid] & 1 != 0) {
                                                        var1727 = var1597 >= 0 && var1597 < var1672.wid && var1610 - 1 >= 0 && var1610 - 1 < var1672.hei && var1672.collisions[var1597 + (var1610 - 1) * var1672.wid] & 512 != 0;
                                                    } else {
                                                        var1727 = true;
                                                    }
                                                } else {
                                                    var1727 = false;
                                                }
                                            } else {
                                                var1727 = false;
                                            }
                                        } else {
                                            var1727 = false;
                                        }
                                    } else {
                                        var1727 = true;
                                    }
                                } else {
                                    var1727 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var1672 = null;
                                    } else {
                                        var1672 = this._level.map;
                                    }
                                    if (var1597 >= 0 && var1597 < var1672.wid && var1610 >= 0 && var1610 < var1672.hei) {
                                        var1678 = var1672.collisions;
                                        var1679 = var1672.wid;
                                        var1681 = var1597 + var1610 * var1679;
                                        var1683 = var1678[var1681];
                                        if (var1683 & 8 != 0) {
                                            if (var1597 < 0 || var1597 >= var1672.wid || var1610 + 1 < 0 || var1610 + 1 >= var1672.hei || var1672.collisions[var1597 + (var1610 + 1) * var1672.wid] & 1 != 0) {
                                                var1727 = var1597 >= 0 && var1597 < var1672.wid && var1610 - 1 >= 0 && var1610 - 1 < var1672.hei && var1672.collisions[var1597 + (var1610 - 1) * var1672.wid] & 512 != 0;
                                            } else {
                                                var1727 = true;
                                            }
                                        } else {
                                            var1727 = false;
                                        }
                                    } else {
                                        var1727 = false;
                                    }
                                } else {
                                    var1727 = false;
                                }
                            }
                            if (!var1727) {
                                if (this._level == null) {
                                    var1729 = null;
                                } else {
                                    var1729 = this._level.map;
                                }
                                var1731 = cast(null, Int);
                                wid34 = var1729.wid;
                                var1734 = var1597 + var1610 * var1729.wid;
                                if (var1734 >= var1729.fastSpots.length) {
                                    var1737 = false;
                                } else {
                                    fastSpots10 = cast var1729.fastSpots;
                                    var1740 = var1729.fastSpots[var1734];
                                    if (var1740 != null) {
                                        if (var1731 > 31) {
                                            var1744 = var1740.high;
                                        } else {
                                            var1744 = var1740.low;
                                        }
                                        var1737 = var1744 & 1 << var1731 != 0;
                                    } else {
                                        var1737 = false;
                                    }
                                }
                            } else {
                                var1737 = true;
                            }
                            if (var1737) {
                                if (this._level == null) {
                                    var1750 = null;
                                } else {
                                    var1750 = this._level.map;
                                }
                                if (var1619 >= 0 && var1619 < var1750.wid && var1630 >= 0 && var1630 < var1750.hei) {
                                    if (var1619 >= 0 && var1619 < var1750.wid && var1630 >= 0 && var1630 < var1750.hei) {
                                        wid35 = var1750.wid;
                                        var1772 = var1750.collisions[var1619 + var1630 * var1750.wid] & 1 != 0;
                                    } else {
                                        var1772 = true;
                                    }
                                    if (var1772) {
                                        wid36 = var1750.wid;
                                        if (var1750.collisions[var1619 + var1630 * var1750.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1786 = null;
                                                } else {
                                                    var1786 = this._level.map;
                                                }
                                                if (var1619 >= 0 && var1619 < var1786.wid && var1630 >= 0 && var1630 < var1786.hei) {
                                                    var1792 = var1786.collisions;
                                                    var1793 = var1786.wid;
                                                    var1795 = var1619 + var1630 * var1793;
                                                    var1797 = var1792[var1795];
                                                    if (var1797 & 8 != 0) {
                                                        if (var1619 < 0 || var1619 >= var1786.wid || var1630 + 1 < 0 || var1630 + 1 >= var1786.hei || var1786.collisions[var1619 + (var1630 + 1) * var1786.wid] & 1 != 0) {
                                                            var1841 = var1619 >= 0 && var1619 < var1786.wid && var1630 - 1 >= 0 && var1630 - 1 < var1786.hei && var1786.collisions[var1619 + (var1630 - 1) * var1786.wid] & 512 != 0;
                                                        } else {
                                                            var1841 = true;
                                                        }
                                                    } else {
                                                        var1841 = false;
                                                    }
                                                } else {
                                                    var1841 = false;
                                                }
                                            } else {
                                                var1841 = false;
                                            }
                                        } else {
                                            var1841 = true;
                                        }
                                    } else {
                                        var1841 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1786 = null;
                                        } else {
                                            var1786 = this._level.map;
                                        }
                                        if (var1619 >= 0 && var1619 < var1786.wid && var1630 >= 0 && var1630 < var1786.hei) {
                                            var1792 = var1786.collisions;
                                            var1793 = var1786.wid;
                                            var1795 = var1619 + var1630 * var1793;
                                            var1797 = var1792[var1795];
                                            if (var1797 & 8 != 0) {
                                                if (var1619 < 0 || var1619 >= var1786.wid || var1630 + 1 < 0 || var1630 + 1 >= var1786.hei || var1786.collisions[var1619 + (var1630 + 1) * var1786.wid] & 1 != 0) {
                                                    var1841 = var1619 >= 0 && var1619 < var1786.wid && var1630 - 1 >= 0 && var1630 - 1 < var1786.hei && var1786.collisions[var1619 + (var1630 - 1) * var1786.wid] & 512 != 0;
                                                } else {
                                                    var1841 = true;
                                                }
                                            } else {
                                                var1841 = false;
                                            }
                                        } else {
                                            var1841 = false;
                                        }
                                    } else {
                                        var1841 = false;
                                    }
                                }
                                if (!var1841) {
                                    if (this._level == null) {
                                        var1843 = null;
                                    } else {
                                        var1843 = this._level.map;
                                    }
                                    var1845 = cast(null, Int);
                                    wid37 = var1843.wid;
                                    var1848 = var1619 + var1630 * var1843.wid;
                                    if (var1848 >= var1843.fastSpots.length) {
                                        var1851 = false;
                                    } else {
                                        fastSpots11 = cast var1843.fastSpots;
                                        var1854 = var1843.fastSpots[var1848];
                                        if (var1854 != null) {
                                            if (var1845 > 31) {
                                                var1858 = var1854.high;
                                            } else {
                                                var1858 = var1854.low;
                                            }
                                            var1851 = var1858 & 1 << var1845 != 0;
                                        } else {
                                            var1851 = false;
                                        }
                                    }
                                } else {
                                    var1851 = true;
                                }
                                var1864 = !var1851;
                            } else {
                                var1864 = true;
                            }
                            if (var1864) {
                                var1588 = false;
                            } else {
                                var1867 = var1630 - var1610;
                                var1868 = var1619 - var1597;
                                var1870 = (var1867 < 0 ? -var1867 : var1867);
                                var1872 = (var1868 < 0 ? -var1868 : var1868);
                                var1873 = var1870 > var1872;
                                if (var1870 > var1872) {
                                    var1631 = var1610;
                                    var1632 = var1597;
                                    var1633 = var1630;
                                    var1634 = var1619;
                                }
                                if (var1633 < var1631) {
                                    var1874 = var1631;
                                    var1631 = var1633;
                                    var1633 = var1874;
                                    var1875 = var1632;
                                    var1632 = var1634;
                                    var1634 = var1875;
                                }
                                var1876 = var1633 - var1631;
                                var1877 = var1634 - var1632;
                                var1881 = Math.floor((var1634 - var1632 < 0 ? -var1877 : var1877));
                                var1885 = Math.floor(var1876 / 2.0);
                                var1886 = var1632;
                                var1887 = (var1632 < var1634 ? 1 : -1);
                                var1888 = true;
                                if (var1873) {
                                    var1891 = var1633 + 1;
                                    for (var1892 in var1631...var1891) {
                                        if (this._level == null) {
                                            var1894 = null;
                                        } else {
                                            var1894 = this._level.map;
                                        }
                                        if (var1886 >= 0 && var1886 < var1894.wid && var1892 >= 0 && var1892 < var1894.hei) {
                                            if (var1886 >= 0 && var1886 < var1894.wid && var1892 >= 0 && var1892 < var1894.hei) {
                                                wid38 = var1894.wid;
                                                var1916 = var1894.collisions[var1886 + var1892 * var1894.wid] & 1 != 0;
                                            } else {
                                                var1916 = true;
                                            }
                                            if (var1916) {
                                                wid39 = var1894.wid;
                                                if (var1894.collisions[var1886 + var1892 * var1894.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var1930 = null;
                                                        } else {
                                                            var1930 = this._level.map;
                                                        }
                                                        if (var1886 >= 0 && var1886 < var1930.wid && var1892 >= 0 && var1892 < var1930.hei) {
                                                            var1936 = var1930.collisions;
                                                            var1937 = var1930.wid;
                                                            var1939 = var1886 + var1892 * var1937;
                                                            var1941 = var1936[var1939];
                                                            if (var1941 & 8 != 0) {
                                                                if (var1886 < 0 || var1886 >= var1930.wid || var1892 + 1 < 0 || var1892 + 1 >= var1930.hei || var1930.collisions[var1886 + (var1892 + 1) * var1930.wid] & 1 != 0) {
                                                                    var1985 = var1886 >= 0 && var1886 < var1930.wid && var1892 - 1 >= 0 && var1892 - 1 < var1930.hei && var1930.collisions[var1886 + (var1892 - 1) * var1930.wid] & 512 != 0;
                                                                } else {
                                                                    var1985 = true;
                                                                }
                                                            } else {
                                                                var1985 = false;
                                                            }
                                                        } else {
                                                            var1985 = false;
                                                        }
                                                    } else {
                                                        var1985 = false;
                                                    }
                                                } else {
                                                    var1985 = true;
                                                }
                                            } else {
                                                var1985 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1930 = null;
                                                } else {
                                                    var1930 = this._level.map;
                                                }
                                                if (var1886 >= 0 && var1886 < var1930.wid && var1892 >= 0 && var1892 < var1930.hei) {
                                                    var1936 = var1930.collisions;
                                                    var1937 = var1930.wid;
                                                    var1939 = var1886 + var1892 * var1937;
                                                    var1941 = var1936[var1939];
                                                    if (var1941 & 8 != 0) {
                                                        if (var1886 < 0 || var1886 >= var1930.wid || var1892 + 1 < 0 || var1892 + 1 >= var1930.hei || var1930.collisions[var1886 + (var1892 + 1) * var1930.wid] & 1 != 0) {
                                                            var1985 = var1886 >= 0 && var1886 < var1930.wid && var1892 - 1 >= 0 && var1892 - 1 < var1930.hei && var1930.collisions[var1886 + (var1892 - 1) * var1930.wid] & 512 != 0;
                                                        } else {
                                                            var1985 = true;
                                                        }
                                                    } else {
                                                        var1985 = false;
                                                    }
                                                } else {
                                                    var1985 = false;
                                                }
                                            } else {
                                                var1985 = false;
                                            }
                                        }
                                        if (!var1985) {
                                            if (this._level == null) {
                                                var1987 = null;
                                            } else {
                                                var1987 = this._level.map;
                                            }
                                            var1989 = cast(null, Int);
                                            wid40 = var1987.wid;
                                            var1992 = var1886 + var1892 * var1987.wid;
                                            if (var1992 >= var1987.fastSpots.length) {
                                                var1995 = false;
                                            } else {
                                                fastSpots12 = cast var1987.fastSpots;
                                                var1998 = var1987.fastSpots[var1992];
                                                if (var1998 != null) {
                                                    if (var1989 > 31) {
                                                        var2002 = var1998.high;
                                                    } else {
                                                        var2002 = var1998.low;
                                                    }
                                                    var1995 = var2002 & 1 << var1989 != 0;
                                                } else {
                                                    var1995 = false;
                                                }
                                            }
                                        } else {
                                            var1995 = true;
                                        }
                                        if (!var1995) {
                                            var1888 = false;
                                            break;
                                        }
                                        var2008 = var1885 - var1881;
                                        var1885 = var2008;
                                        if (var2008 < 0) {
                                            var1886 += var1887;
                                            var1885 += var1876;
                                        }
                                    }
                                } else {
                                    var2014 = var1633 + 1;
                                    for (var2015 in var1631...var2014) {
                                        if (this._level == null) {
                                            var2017 = null;
                                        } else {
                                            var2017 = this._level.map;
                                        }
                                        if (var2015 >= 0 && var2015 < var2017.wid && var1886 >= 0 && var1886 < var2017.hei) {
                                            if (var2015 >= 0 && var2015 < var2017.wid && var1886 >= 0 && var1886 < var2017.hei) {
                                                wid41 = var2017.wid;
                                                var2039 = var2017.collisions[var2015 + var1886 * var2017.wid] & 1 != 0;
                                            } else {
                                                var2039 = true;
                                            }
                                            if (var2039) {
                                                wid42 = var2017.wid;
                                                if (var2017.collisions[var2015 + var1886 * var2017.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var2053 = null;
                                                        } else {
                                                            var2053 = this._level.map;
                                                        }
                                                        if (var2015 >= 0 && var2015 < var2053.wid && var1886 >= 0 && var1886 < var2053.hei) {
                                                            var2059 = var2053.collisions;
                                                            var2060 = var2053.wid;
                                                            var2062 = var2015 + var1886 * var2060;
                                                            var2064 = var2059[var2062];
                                                            if (var2064 & 8 != 0) {
                                                                if (var2015 < 0 || var2015 >= var2053.wid || var1886 + 1 < 0 || var1886 + 1 >= var2053.hei || var2053.collisions[var2015 + (var1886 + 1) * var2053.wid] & 1 != 0) {
                                                                    var2108 = var2015 >= 0 && var2015 < var2053.wid && var1886 - 1 >= 0 && var1886 - 1 < var2053.hei && var2053.collisions[var2015 + (var1886 - 1) * var2053.wid] & 512 != 0;
                                                                } else {
                                                                    var2108 = true;
                                                                }
                                                            } else {
                                                                var2108 = false;
                                                            }
                                                        } else {
                                                            var2108 = false;
                                                        }
                                                    } else {
                                                        var2108 = false;
                                                    }
                                                } else {
                                                    var2108 = true;
                                                }
                                            } else {
                                                var2108 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var2053 = null;
                                                } else {
                                                    var2053 = this._level.map;
                                                }
                                                if (var2015 >= 0 && var2015 < var2053.wid && var1886 >= 0 && var1886 < var2053.hei) {
                                                    var2059 = var2053.collisions;
                                                    var2060 = var2053.wid;
                                                    var2062 = var2015 + var1886 * var2060;
                                                    var2064 = var2059[var2062];
                                                    if (var2064 & 8 != 0) {
                                                        if (var2015 < 0 || var2015 >= var2053.wid || var1886 + 1 < 0 || var1886 + 1 >= var2053.hei || var2053.collisions[var2015 + (var1886 + 1) * var2053.wid] & 1 != 0) {
                                                            var2108 = var2015 >= 0 && var2015 < var2053.wid && var1886 - 1 >= 0 && var1886 - 1 < var2053.hei && var2053.collisions[var2015 + (var1886 - 1) * var2053.wid] & 512 != 0;
                                                        } else {
                                                            var2108 = true;
                                                        }
                                                    } else {
                                                        var2108 = false;
                                                    }
                                                } else {
                                                    var2108 = false;
                                                }
                                            } else {
                                                var2108 = false;
                                            }
                                        }
                                        if (!var2108) {
                                            if (this._level == null) {
                                                var2110 = null;
                                            } else {
                                                var2110 = this._level.map;
                                            }
                                            var2112 = cast(null, Int);
                                            wid43 = var2110.wid;
                                            var2115 = var2015 + var1886 * var2110.wid;
                                            if (var2115 >= var2110.fastSpots.length) {
                                                var2118 = false;
                                            } else {
                                                fastSpots13 = cast var2110.fastSpots;
                                                var2121 = var2110.fastSpots[var2115];
                                                if (var2121 != null) {
                                                    if (var2112 > 31) {
                                                        var2125 = var2121.high;
                                                    } else {
                                                        var2125 = var2121.low;
                                                    }
                                                    var2118 = var2125 & 1 << var2112 != 0;
                                                } else {
                                                    var2118 = false;
                                                }
                                            }
                                        } else {
                                            var2118 = true;
                                        }
                                        if (!var2118) {
                                            var1888 = false;
                                            break;
                                        }
                                        var2131 = var1885 - var1881;
                                        var1885 = var2131;
                                        if (var2131 < 0) {
                                            var1886 += var1887;
                                            var1885 += var1876;
                                        }
                                    }
                                }
                                var1588 = var1888;
                            }
                        } else {
                            var2135 = var1597;
                            var2136 = var1610;
                            var2137 = var1619;
                            var2138 = var1630;
                            if (false) {
                                var2139 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var2139 = this.isPositionEmpty;
                            }
                            if (var2139(var1597, var1610) && var2139(var1619, var1630)) {
                                var2143 = var1630 - var1610;
                                var2144 = var1619 - var1597;
                                var2146 = (var2143 < 0 ? -var2143 : var2143);
                                var2148 = (var2144 < 0 ? -var2144 : var2144);
                                var2149 = var2146 > var2148;
                                if (var2146 > var2148) {
                                    var2135 = var1610;
                                    var2136 = var1597;
                                    var2137 = var1630;
                                    var2138 = var1619;
                                }
                                if (var2137 < var2135) {
                                    var2150 = var2135;
                                    var2135 = var2137;
                                    var2137 = var2150;
                                    var2151 = var2136;
                                    var2136 = var2138;
                                    var2138 = var2151;
                                }
                                var2152 = var2137 - var2135;
                                var2153 = var2138 - var2136;
                                var2157 = Math.floor((var2138 - var2136 < 0 ? -var2153 : var2153));
                                var2161 = Math.floor(var2152 / 2.0);
                                var2162 = var2136;
                                var2163 = (var2136 < var2138 ? 1 : -1);
                                var2164 = true;
                                if (var2149) {
                                    var2167 = var2137 + 1;
                                    for (var2168 in var2135...var2167) {
                                        var2169 = var2139(var2162, var2168);
                                        if (!var2169) {
                                            var2164 = false;
                                            break;
                                        }
                                        var2171 = var2161 - var2157;
                                        var2161 = var2171;
                                        if (var2171 < 0) {
                                            var2162 += var2163;
                                            var2161 += var2152;
                                        }
                                    }
                                } else {
                                    var2177 = var2137 + 1;
                                    for (var2178 in var2135...var2177) {
                                        var2179 = var2139(var2178, var2162);
                                        if (!var2179) {
                                            var2164 = false;
                                            break;
                                        }
                                        var2181 = var2161 - var2157;
                                        var2161 = var2181;
                                        if (var2181 < 0) {
                                            var2162 += var2163;
                                            var2161 += var2152;
                                        }
                                    }
                                }
                                var1588 = var2164;
                            } else {
                                var1588 = false;
                            }
                        }
                    }
                } else {
                    var1588 = false;
                }
                if (var1588) {
                    onIt = e2;
                    break;
                }
            }
            if (this.active && onIt != null) {
                this.trigger(onIt);
            }
            if (!this.active && this.multiUse && onIt == null) {
                this.lastTriggerer = null;
                this.active = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PressurePlate.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.PressurePlate.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.active ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var16: Int = (this.multiUse ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var16;
        __ctx.addKnownRef(this.lastTriggerer);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("active");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("multiUse");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lastTriggerer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.PressurePlate.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.active = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.multiUse = input3.get(inPos3) != 0;
        this.lastTriggerer = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public static function __anon_24341(all: Array<Dynamic>, x: Int): Bool {
        for (e in (cast all : Array<en.ltrap.TriggeredSpikes>)) {
            if (e.cx == x) {
                e.toggle(false);
                return true;
            }
        }
        return false;
    }
}
