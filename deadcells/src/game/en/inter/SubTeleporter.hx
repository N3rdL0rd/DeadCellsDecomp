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
        super.setAffectS(31, 99999.0);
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
        var var100: Room;
        var var102: LevelMap;
        var var112: Room;
        var var114: LevelMap;
        var var128: Room;
        var var130: LevelMap;
        var var138: Room;
        var var140: LevelMap;
        var var159: Int;
        var var161: LevelMap;
        var var171: Int;
        var x1: Int;
        var var221: Int;
        var var307: Float;
        var var336: Int;
        var var338: LevelMap;
        var var351: Int;
        var var387: Float;
        var var421: Int;
        var var423: LevelMap;
        var var436: Int;
        if (searchInLevel) {
            for (r in pr.Game.ME.curLevel.map.rooms) {
                for (m in (cast r.markers : Array<Marker>)) {
                    if (m.kind == "SubTeleportTarget" && m.customId == this.tpId) {
                        return { pt: new tool.CPoint(r.x + m.cx, r.y + m.cy), isTeleporter: false };
                    }
                }
            }
        }
        for (m in (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).markers) {
            if (m.kind == "SubTeleportTarget" && m.customId == this.tpId) {
                return { pt: new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + m.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + m.cy), isTeleporter: false };
            }
        }
        for (m in (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).markers) {
            if (m.kind == "SubTeleportTarget") {
                return { pt: new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + m.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + m.cy), isTeleporter: false };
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
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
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
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                x1 = x.next();
                var var214: Int = x1 - pf.left;
                var var220: Int = pf.left + pf.wid - 1 - x1;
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
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf2.left, pf2.left + pf2.wid - 1 + 1);
            while (x.hasNext()) {
                x1 = x.next();
                pts.push(new tool.CPoint(x1, super.get_pf().walkY));
            }
        }
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
        dh.score(function(element1) {
            element1;
            var var261: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var261;
            return ((Std.int(var261) & 1073741823) : Int) % 10007 / 10007.0;
        });
        dh.score(function(element2) {
            var cx2: Null<Float> = (this.cx : Float);
            var cy2: Null<Float> = (this.cy : Float);
            var omitted6559: Null<Int> = null;
            if (omitted6559 != null) {
                var cx3: Float = element2.cx;
                var cy4: Float = element2.cy;
                var cx4: Float = null.cx;
                var cy3: Float = null.cy;
                var307 = Math.sqrt((cx3 - cx4) * (cx3 - cx4) + (cy4 - cy3) * (cy4 - cy3));
            } else {
                var cx5: Float = element2.cx;
                var cy5: Float = element2.cy;
                var var312: Float = cast(cx2, Float);
                var var313: Float = cast(cy2, Float);
                var307 = Math.sqrt((cx5 - var312) * (cx5 - var312) + (cy5 - var313) * (cy5 - var313));
            }
            return var307 >= 10.0 ? 3.0 : -5.0;
        });
        for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e1._level == null) {
                var336 = -1;
            } else {
                if (e1._level == null) {
                    var338 = null;
                } else {
                    var338 = e1._level.map;
                }
                var e1Cx: Int = e1.cx;
                var e1Cy: Int = e1.cy;
                if (e1Cx >= 0 && e1Cx < var338.wid && e1Cy >= 0 && e1Cy < var338.hei) {
                    var351 = var338.cellToRoom[e1Cx + e1Cy * var338.wid];
                } else {
                    var351 = -1;
                }
                var336 = var351;
            }
            if (var336 == this.targetRoomId) {
                dh.score(function(element3) {
                    var cx6: Float = element3.cx;
                    var cy6: Float = element3.cy;
                    var e1Cx2: Float = e1.cx;
                    var e1Cy2: Float = e1.cy;
                    if ((cx6 - e1Cx2) * (cx6 - e1Cx2) + (cy6 - e1Cy2) * (cy6 - e1Cy2) <= 9.0) {
                        var387 = -3.0;
                    } else {
                        var cx7: Float = element3.cx;
                        var cy7: Float = element3.cy;
                        var e1Cx3: Float = e1.cx;
                        var e1Cy3: Float = e1.cy;
                        var387 = ((cx7 - e1Cx3) * (cx7 - e1Cx3) + (cy7 - e1Cy3) * (cy7 - e1Cy3) <= 9.0 ? -1.0 : 0.0);
                    }
                    return var387;
                });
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
                var e2Cx: Int = e2.cx;
                var e2Cy: Int = e2.cy;
                if (e2Cx >= 0 && e2Cx < var423.wid && e2Cy >= 0 && e2Cy < var423.hei) {
                    var436 = var423.cellToRoom[e2Cx + e2Cy * var423.wid];
                } else {
                    var436 = -1;
                }
                var421 = var436;
            }
            if (var421 == this.targetRoomId) {
                dh.score(function(element4) {
                    var cx8: Float = element4.cx;
                    var cy8: Float = element4.cy;
                    var e2Cx2: Float = e2.cx;
                    var e2Cy2: Float = e2.cy;
                    return (cx8 - e2Cx2) * (cx8 - e2Cx2) + (cy8 - e2Cy2) * (cy8 - e2Cy2) <= 36.0 ? -5.0 : 0.0;
                });
            }
        }
        return { pt: dh.getBest(), isTeleporter: false };
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var to: { var isTeleporter: Bool; var pt: tool.CPoint; };
        if (this.tpId == "MI_BankChallenge" && this._level.map.id == "Bank") {
            to = this.getTarget(true);
            new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, function() {}, () -> (pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<en.MIChallengeRoom>)[0].endChallenge(true));
            return;
        }
        to = this.getTarget();
        if (to == null) {
            this.failed(by);
            return;
        }
        var cBy: en.Hero = by;
        var cThis: en.inter.SubTeleporter = this;
        var cTo: { var isTeleporter: Bool; var pt: tool.CPoint; } = to;
        new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, function() {
            if (!cTo.isTeleporter) {
                for (e in (cast pr.Level.inlineL41(cThis._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    var var14: Float;
                    if (e == null) {
                        var14 = 99999.0;
                    } else {
                        var var27: Float;
                        if (e == null) {
                            var27 = 99999.0;
                        } else {
                            var var35: Float = cBy.cx + cBy.xr - (e.cx + e.xr);
                            var var16: Float = 0.020833333333333332;
                            var var51: Float = cBy.cy + cBy.yr - var16 * cBy.hei - (e.cy + e.yr - var16 * e.hei);
                            var27 = var35 * var35 + var51 * var51;
                        }
                        var14 = Math.sqrt(var27);
                    }
                    if (var14 <= 8.0) {
                        e.setAffectS(9, 2.0);
                    }
                }
                cBy.setAffectS(28, 3.0);
            }
        }, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.entranceTeleporter((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 38.400000000000006, 3830168);
        }
    }

    public function failed(h: en.Hero): Void {
        var var26: String = GetText.inlineL113(Lang.t, "Ça ne semble pas fonctionner.", null);
        if (h.life > 0 && !h.destroyed) {
            h.say(var26, null, null, null);
            if (h.lastSay != null) {
                var hCd: tool.Cooldown;
                hCd = h.cd;
                var hCd2: tool.Cooldown;
                hCd2 = h.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = h.cd.fastCheck.get(226492416);
                var var19: Float = (get2 == null ? 0.0 : get2.frames);
                hCd._setF(226492416, var19 / h.cd.baseFps * 0.7 * hCd2.baseFps, false);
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
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out6.b);
                var pos5: Int;
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var48;
            } else {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                var out8: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        var var12: Int = __ctx.input.get(__ctx.inPos++);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.targetRoomId = var12;
        var var23: Int = __ctx.input.get(__ctx.inPos++);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: String;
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
        if (!(switch (by) { case __ClosureCtx_9503.Ctx(_, _, __param): __param; }).isTeleporter) {
            for (e in (cast pr.Level.inlineL41((switch (by) { case __ClosureCtx_9503.Ctx(_, __param, _): __param; })._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                var var14: Float;
                if (e == null) {
                    var14 = 99999.0;
                } else {
                    var var27: Float;
                    if (e == null) {
                        var27 = 99999.0;
                    } else {
                        var var35: Float;
                        var35 = (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).cx + (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).xr - (e.cx + e.xr);
                        var var51: Float;
                        var51 = (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).cy + (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).yr - 0.020833333333333332 * (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var27 = var35 * var35 + var51 * var51;
                    }
                    var14 = Math.sqrt(var27);
                }
                if (var14 <= 8.0) {
                    e.setAffectS(9, 2.0);
                }
            }
            (switch (by) { case __ClosureCtx_9503.Ctx(__param, _, _): __param; }).setAffectS(28, 3.0);
        }
    }
}
