// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import ui.LightTip;
import libs.Rand;
import libs.data.GetText;

enum __ClosureCtx_9503 {
    Ctx(arg0: en.Hero, arg1: en.inter.SubTeleporter, arg2: { var isTeleporter: Bool; var pt: tool.CPoint; });
}

class SubTeleporter extends en.Interactive {
    public static var __eclids: Array<Int> = [46206, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.SubTeleporter);

    public var targetRoomId: Int;
    public var tpId: String;

    public function new(lvl: pr.Level, x: Int, y: Int, toRid: Int, id: String) {
        super(lvl, x, y);
        this.tpId = id;
        this.targetRoomId = toRid;
        this.hei = 43.2;
        super.setAffectS(31, 99999.0, 0.0, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "subTeleport", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, Assets.gameElements.getNormalMapFromGroup("subTeleport"));
        super.setGlowColor(16754446, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this.activationPriority = 1.0;
        var l: tool.EntityLight = super.createConfLight("SubTeleporter");
        l.offY = -5.0;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
    }

    public function getTarget(searchInLevel: Bool = false): { var isTeleporter: Bool; var pt: tool.CPoint; } {
        var var15: Room;
        var var74: LevelMap;
        var var90: Room;
        var var92: LevelMap;
        var var98: Int;
        var var100: Room;
        var var102: LevelMap;
        var var112: Room;
        var var114: LevelMap;
        var var128: Room;
        var var130: LevelMap;
        var var136: Int;
        var var138: Room;
        var var140: LevelMap;
        var var159: Int;
        var var161: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var171: Int;
        var x: { function hasNext(): Bool; function next(): Int; };
        var x1: Int;
        var var214: Int;
        var var220: Int;
        var var221: Int;
        var var250: tool.DecisionHelper.DecisionElement;
        var var261: Float;
        var var281: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: tool.CPoint;
        var cx2: Null<Float>;
        var cy2: Null<Float>;
        var cx3: Float;
        var cy4: Float;
        var cx4: Float;
        var cy3: Float;
        var var307: Float;
        var cx5: Float;
        var cy5: Float;
        var var312: Float;
        var var313: Float;
        var var336: Int;
        var var338: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var var351: Int;
        var dhElementsCount3: Int;
        var item3: tool.CPoint;
        var cx6: Float;
        var cy6: Float;
        var e1Cx2: Float;
        var e1Cy2: Float;
        var var387: Float;
        var cx7: Float;
        var cy7: Float;
        var e1Cx3: Float;
        var e1Cy3: Float;
        var var404: tool.DecisionHelper.DecisionElement;
        var var421: Int;
        var var423: LevelMap;
        var e2Cx: Int;
        var e2Cy: Int;
        var var436: Int;
        var dhElementsCount4: Int;
        var item4: tool.CPoint;
        var cx8: Float;
        var cy8: Float;
        var e2Cx2: Float;
        var e2Cy2: Float;
        var var467: tool.DecisionHelper.DecisionElement;
        if (searchInLevel) {
            for (r in pr.Game.ME.curLevel.map.rooms) {
                for (m in (cast r.markers : Array<Marker>)) {
                    if (m.kind == "SubTeleportTarget" && m.customId == this.tpId) {
                        return { pt: new tool.CPoint(r.x + m.cx, r.y + m.cy), isTeleporter: false };
                    }
                }
            }
        }
        if (this._level == null) {
            var15 = null;
        } else {
            if (this._level == null) {
                var74 = null;
            } else {
                var74 = this._level.map;
            }
            var15 = var74.getRoomAt(this.cx, this.cy);
        }
        var m: Marker = null;
        for (m_it in var15.markers) {
            m = m_it;
            if (m.kind == "SubTeleportTarget" && m.customId == this.tpId) {
                if (this._level == null) {
                    var90 = null;
                } else {
                    if (this._level == null) {
                        var92 = null;
                    } else {
                        var92 = this._level.map;
                    }
                    var90 = var92.getRoomAt(this.cx, this.cy);
                }
                var98 = var90.x + m.cx;
                if (this._level == null) {
                    var100 = null;
                } else {
                    if (this._level == null) {
                        var102 = null;
                    } else {
                        var102 = this._level.map;
                    }
                    var100 = var102.getRoomAt(this.cx, this.cy);
                }
                return { pt: new tool.CPoint(var98, var100.y + m.cy), isTeleporter: false };
            }
        }
        if (this._level == null) {
            var112 = null;
        } else {
            if (this._level == null) {
                var114 = null;
            } else {
                var114 = this._level.map;
            }
            var112 = var114.getRoomAt(this.cx, this.cy);
        }
        for (m in var112.markers) {
            if (m.kind == "SubTeleportTarget") {
                if (this._level == null) {
                    var128 = null;
                } else {
                    if (this._level == null) {
                        var130 = null;
                    } else {
                        var130 = this._level.map;
                    }
                    var128 = var130.getRoomAt(this.cx, this.cy);
                }
                var136 = var128.x + m.cx;
                if (this._level == null) {
                    var138 = null;
                } else {
                    if (this._level == null) {
                        var140 = null;
                    } else {
                        var140 = this._level.map;
                    }
                    var138 = var140.getRoomAt(this.cx, this.cy);
                }
                return { pt: new tool.CPoint(var136, var138.y + m.cy), isTeleporter: false };
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 46206) : Array<en.inter.SubTeleporter>)) {
            if (e._level == null) {
                var159 = -1;
            } else {
                if (e._level == null) {
                    var161 = null;
                } else {
                    var161 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var161.wid && eCy >= 0 && eCy < var161.hei) {
                    var171 = var161.cellToRoom[eCx + eCy * var161.wid];
                } else {
                    var171 = -1;
                }
                var159 = var171;
            }
            if (var159 == this.targetRoomId) {
                return { pt: new tool.CPoint(e.cx, e.cy), isTeleporter: true };
            }
        }
        var pfs: Array<Platform> = this._level.map.getRoomPlatforms(this.targetRoomId, true);
        if (pfs.length == 0) {
            pfs = this._level.map.getRoomPlatforms(this.targetRoomId, false);
            if (pfs.length == 0) {
                return null;
            }
        }
        var rseed: Rand = new Rand(this._level.map.seed);
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (pf in pfs) {
            x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                x1 = x.next();
                var214 = x1 - pf.left;
                var220 = pf.left + pf.wid - 1 - x1;
                if (var214 < var220) {
                    var221 = var214;
                } else {
                    var221 = var220;
                }
                if (var221 > 2) {
                    pts.push(new tool.CPoint(x1, pf.walkY));
                }
            }
        }
        if (pts.length == 0) {
            var pf2: Platform = super.get_pf();
            x = new IntIterator(pf2.left, pf2.left + pf2.wid - 1 + 1);
            while (x.hasNext()) {
                x1 = x.next();
                pts.push(new tool.CPoint(x1, super.get_pf().walkY));
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var243 in 0...dhElementsCount) {
            if (!dh.all[var243].out) {
                var250 = dh.all[var243];
                dh.all[var243].item;
                var261 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var261;
                var250.score += ((Std.int(var261) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var272 in 0...dhElementsCount2) {
            if (!dh.all[var272].out) {
                var281 = dh.all[var272];
                score2 = var281.score;
                item2 = dh.all[var272].item;
                cx2 = (this.cx : Float);
                cy2 = (this.cy : Float);
                if (null != null) {
                    cx3 = item2.cx;
                    cy4 = item2.cy;
                    cx4 = null.cx;
                    cy3 = null.cy;
                    var307 = Math.sqrt((cx3 - cx4) * (cx3 - cx4) + (cy4 - cy3) * (cy4 - cy3));
                } else {
                    cx5 = item2.cx;
                    cy5 = item2.cy;
                    var312 = cast(cx2, Float);
                    var313 = cast(cy2, Float);
                    var307 = Math.sqrt((cx5 - var312) * (cx5 - var312) + (cy5 - var313) * (cy5 - var313));
                }
                var281.score = score2 + (var307 >= 10.0 ? 3.0 : -5.0);
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e1._level == null) {
                var336 = -1;
            } else {
                if (e1._level == null) {
                    var338 = null;
                } else {
                    var338 = e1._level.map;
                }
                e1Cx = e1.cx;
                e1Cy = e1.cy;
                if (e1Cx >= 0 && e1Cx < var338.wid && e1Cy >= 0 && e1Cy < var338.hei) {
                    var351 = var338.cellToRoom[e1Cx + e1Cy * var338.wid];
                } else {
                    var351 = -1;
                }
                var336 = var351;
            }
            if (var336 == this.targetRoomId) {
                dhElementsCount3 = dh.elementsCount;
                for (var358 in 0...dhElementsCount3) {
                    if (!dh.all[var358].out) {
                        item3 = dh.all[var358].item;
                        cx6 = item3.cx;
                        cy6 = item3.cy;
                        e1Cx2 = e1.cx;
                        e1Cy2 = e1.cy;
                        if ((cx6 - e1Cx2) * (cx6 - e1Cx2) + (cy6 - e1Cy2) * (cy6 - e1Cy2) <= 9.0) {
                            var387 = -3.0;
                        } else {
                            cx7 = item3.cx;
                            cy7 = item3.cy;
                            e1Cx3 = e1.cx;
                            e1Cy3 = e1.cy;
                            var387 = ((cx7 - e1Cx3) * (cx7 - e1Cx3) + (cy7 - e1Cy3) * (cy7 - e1Cy3) <= 9.0 ? -1.0 : 0.0);
                        }
                        var404 = dh.all[var358];
                        var404.score += var387;
                    }
                }
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41441) : Array<en.LevelTrap>)) {
            if (e2._level == null) {
                var421 = -1;
            } else {
                if (e2._level == null) {
                    var423 = null;
                } else {
                    var423 = e2._level.map;
                }
                e2Cx = e2.cx;
                e2Cy = e2.cy;
                if (e2Cx >= 0 && e2Cx < var423.wid && e2Cy >= 0 && e2Cy < var423.hei) {
                    var436 = var423.cellToRoom[e2Cx + e2Cy * var423.wid];
                } else {
                    var436 = -1;
                }
                var421 = var436;
            }
            if (var421 == this.targetRoomId) {
                dhElementsCount4 = dh.elementsCount;
                for (var443 in 0...dhElementsCount4) {
                    if (!dh.all[var443].out) {
                        item4 = dh.all[var443].item;
                        cx8 = item4.cx;
                        cy8 = item4.cy;
                        e2Cx2 = e2.cx;
                        e2Cy2 = e2.cy;
                        var467 = dh.all[var443];
                        var467.score += ((cx8 - e2Cx2) * (cx8 - e2Cx2) + (cy8 - e2Cy2) * (cy8 - e2Cy2) <= 36.0 ? -5.0 : 0.0);
                    }
                }
            }
        }
        return { pt: dh.getBest(), isTeleporter: false };
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var to: { var isTeleporter: Bool; var pt: tool.CPoint; };
        super.onActivate(by, lp);
        if (this.tpId == "MI_BankChallenge" && this._level.map.id == "Bank") {
            to = this.getTarget(true);
            new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, __anon_23248, () -> (pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<Dynamic>)[0].endChallenge(true));
            return;
        }
        to = this.getTarget();
        if (to == null) {
            this.failed(by);
            return;
        }
        new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, (__anon_23250).bind(__ClosureCtx_9503.Ctx(by, this, to)), null);
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            var var21: Float = Math.ffloor(var18 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 == null || var21 >= get2.frames || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(423624704, var21);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.entranceTeleporter((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 38.400000000000006, 3830168);
        }
    }

    public function failed(h: en.Hero): Void {
        var hCd: tool.Cooldown;
        var hCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var26: String = GetText.inlineL113(Lang.t, "Ça ne semble pas fonctionner.", null);
        if (h.life > 0 && !h.destroyed) {
            h.say(var26, null, null, null);
            if (h.lastSay != null) {
                hCd = h.cd;
                hCd2 = h.cd;
                get2 = h.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / h.cd.baseFps * 0.7 * hCd2.baseFps * 1000.0) / 1000.0;
                get3 = hCd.fastCheck.get(226492416);
                if (get3 == null || var38 >= get3.frames || !false) {
                    if (var38 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            hCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            hCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var38;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var38);
                            hCd.fastCheck.set(226492416, cdInst);
                            hCd.cdList.push(cdInst);
                        }
                    }
                }
                h.lastSay.hideBg();
                h.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SubTeleporter.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.SubTeleporter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var targetRoomId2: Int = this.targetRoomId;
        if (targetRoomId2 >= 0 && targetRoomId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = targetRoomId2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), targetRoomId2);
            @:privateAccess out4.pos += 4;
        }
        var tpId2: String = this.tpId;
        if (tpId2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(tpId2, null);
            var var48: Int = ofString2.length + 1;
            if (var48 >= 0 && var48 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var48;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var48);
                @:privateAccess out8.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("targetRoomId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tpId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.SubTeleporter.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.targetRoomId = var12;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var21: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var23: Int = input3.get(inPos3);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var23 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var23 - 1, null);
            __ctx.inPos += var23 - 1;
        }
        this.tpId = var9;
    }

    public static function __anon_23248(): Void {
    }

    public static function __anon_23250(by: __ClosureCtx_9503): Void {
        var var14: Float;
        var var27: Float;
        var var35: Float;
        var var51: Float;
        if (!(switch (by) { case __ClosureCtx_9503.Ctx(_, _, __param): __param; }).isTeleporter) {
            for (e in (cast pr.Level.inlineL41((switch (by) { case __ClosureCtx_9503.Ctx(_, __param, _): __param; })._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (e == null) {
                    var14 = 99999.0;
                } else {
                    if (e == null) {
                        var27 = 99999.0;
                    } else {
                        var35 = (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).xr - (e.cx + e.xr);
                        var51 = (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).cy + (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).yr - 0.020833333333333332 * (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var27 = var35 * var35 + var51 * var51;
                    }
                    var14 = Math.sqrt(var27);
                }
                if (var14 <= 8.0) {
                    e.setAffectS(9, 2.0, 0.0, null);
                }
            }
            (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).setAffectS(28, 3.0, 0.0, null);
        }
    }
}
