// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import ui.LightTip;
import libs.Rand;
import libs.data.GetText;

class SubTeleporter extends en.Interactive {
    public static var __eclids: Array<Int> = [46206, 47977, 38538];

    @:s public var targetRoomId: Int;
    @:s public var tpId: String;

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
        e.addActivate(Lang.t.get("Utiliser",null), null, null);
    }

    public function getTarget(searchInLevel: Bool = false): { var isTeleporter: Bool; var pt: tool.CPoint; } {
        var room: Room;
        var levelMap: LevelMap;
        var room2: Room;
        var levelMap2: LevelMap;
        var room3: Room;
        var levelMap3: LevelMap;
        var room4: Room;
        var levelMap4: LevelMap;
        var room5: Room;
        var levelMap5: LevelMap;
        var room6: Room;
        var levelMap6: LevelMap;
        var cellToRoom4: Int;
        var levelMap7: LevelMap;
        var cellToRoom: Int;
        var x2: Int;
        var n2: Int;
        var dist: Float;
        var cellToRoom5: Int;
        var levelMap8: LevelMap;
        var cellToRoom2: Int;
        var result: Float;
        var cellToRoom6: Int;
        var levelMap9: LevelMap;
        var cellToRoom3: Int;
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
        for (e in (cast this._level.entitiesByClass.get(46206) : Array<en.inter.SubTeleporter>)) {
            if (e._level == null) {
                cellToRoom4 = -1;
            } else {
                if (e._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = e._level.map;
                }
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                if (eCx >= 0 && eCx < levelMap7.wid && eCy >= 0 && eCy < levelMap7.hei) {
                    cellToRoom = levelMap7.cellToRoom[eCx + eCy * levelMap7.wid];
                } else {
                    cellToRoom = -1;
                }
                cellToRoom4 = cellToRoom;
            }
            if (cellToRoom4 == this.targetRoomId) {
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
                x2 = x.next();
                var diff: Int = x2 - pf.left;
                var n6: Int = pf.left + pf.wid - 1 - x2;
                if (diff < n6) {
                    n2 = diff;
                } else {
                    n2 = n6;
                }
                if (n2 > 2) {
                    pts.push(new tool.CPoint(x2, pf.walkY));
                }
            }
        }
        if (pts.length == 0) {
            var pf2: Platform = super.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf2.left, pf2.left + pf2.wid - 1 + 1);
            while (x.hasNext()) {
                x2 = x.next();
                pts.push(new tool.CPoint(x2, super.get_pf().walkY));
            }
        }
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
        dh.score(function(element1) {
            element1;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            return ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
        });
        dh.score(function(element2) {
            var cx2: Null<Float> = (this.cx : Float);
            var cy2: Null<Float> = (this.cy : Float);
            var omitted: Null<Int> = null;
            if (omitted != null) {
                var cx3: Float = element2.cx;
                var cy4: Float = element2.cy;
                var cx4: Float = null.cx;
                var cy3: Float = null.cy;
                dist = Math.sqrt((cx3 - cx4) * (cx3 - cx4) + (cy4 - cy3) * (cy4 - cy3));
            } else {
                var cx5: Float = element2.cx;
                var cy5: Float = element2.cy;
                var cx2_2: Float = cast(cx2, Float);
                var cy2_2: Float = cast(cy2, Float);
                dist = Math.sqrt((cx5 - cx2_2) * (cx5 - cx2_2) + (cy5 - cy2_2) * (cy5 - cy2_2));
            }
            return dist >= 10.0 ? 3.0 : -5.0;
        });
        for (e in (cast this._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            if (e._level == null) {
                cellToRoom5 = -1;
            } else {
                if (e._level == null) {
                    levelMap8 = null;
                } else {
                    levelMap8 = e._level.map;
                }
                var e1Cx: Int = e.cx;
                var e1Cy: Int = e.cy;
                if (e1Cx >= 0 && e1Cx < levelMap8.wid && e1Cy >= 0 && e1Cy < levelMap8.hei) {
                    cellToRoom2 = levelMap8.cellToRoom[e1Cx + e1Cy * levelMap8.wid];
                } else {
                    cellToRoom2 = -1;
                }
                cellToRoom5 = cellToRoom2;
            }
            if (cellToRoom5 == this.targetRoomId) {
                dh.score(function(element3) {
                    var cx6: Float = element3.cx;
                    var cy6: Float = element3.cy;
                    var e1Cx2: Float = e.cx;
                    var e1Cy2: Float = e.cy;
                    if ((cx6 - e1Cx2) * (cx6 - e1Cx2) + (cy6 - e1Cy2) * (cy6 - e1Cy2) <= 9.0) {
                        result = -3.0;
                    } else {
                        var cx7: Float = element3.cx;
                        var cy7: Float = element3.cy;
                        var e1Cx3: Float = e.cx;
                        var e1Cy3: Float = e.cy;
                        result = ((cx7 - e1Cx3) * (cx7 - e1Cx3) + (cy7 - e1Cy3) * (cy7 - e1Cy3) <= 9.0 ? -1.0 : 0.0);
                    }
                    return result;
                });
            }
        }
        for (e in (cast this._level.entitiesByClass.get(41441) : Array<en.LevelTrap>)) {
            if (e._level == null) {
                cellToRoom6 = -1;
            } else {
                if (e._level == null) {
                    levelMap9 = null;
                } else {
                    levelMap9 = e._level.map;
                }
                var e2Cx: Int = e.cx;
                var e2Cy: Int = e.cy;
                if (e2Cx >= 0 && e2Cx < levelMap9.wid && e2Cy >= 0 && e2Cy < levelMap9.hei) {
                    cellToRoom3 = levelMap9.cellToRoom[e2Cx + e2Cy * levelMap9.wid];
                } else {
                    cellToRoom3 = -1;
                }
                cellToRoom6 = cellToRoom3;
            }
            if (cellToRoom6 == this.targetRoomId) {
                dh.score(function(element4) {
                    var cx8: Float = element4.cx;
                    var cy8: Float = element4.cy;
                    var e2Cx2: Float = e.cx;
                    var e2Cy2: Float = e.cy;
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
            new cine.SubTeleportation(by, this, to.pt, to.isTeleporter, function() {}, () -> (cast this._level.entitiesByClass.get(37352) : Array<en.MIChallengeRoom>)[0].endChallenge(true));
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
                for (e in (cast cThis._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                    var dist: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float = cBy.cx + cBy.xr - (e.cx + e.xr);
                            var value4: Float = 0.020833333333333332;
                            var cByCenterY: Float = cBy.cy + cBy.yr - value4 * cBy.hei - (e.cy + e.yr - value4 * e.hei);
                            distSq = dx * dx + cByCenterY * cByCenterY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (dist <= 8.0) {
                        e.setAffectS(9, 2.0);
                    }
                }
                cBy.setAffectS(28, 3.0);
            }
        }, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.hasSetF("fx", 0.06 * this.cd.baseFps, false)) {
            this._level.fx.entranceTeleporter((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 38.400000000000006, 3830168);
        }
    }

    public function failed(h: en.Hero): Void {
        var text: String = Lang.t.get("Ça ne semble pas fonctionner.",null);
        if (h.life > 0 && !h.destroyed) {
            h.say(text, null, null, null);
            if (h.lastSay != null) {
                var hCd: tool.Cooldown;
                hCd = h.cd;
                var hCd2: tool.Cooldown;
                hCd2 = h.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = h.cd.fastCheck.get(h.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                hCd.setF("keepSaying", frames / h.cd.baseFps * 0.7 * hCd2.baseFps, false);
                h.lastSay.hideBg();
                h.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SubTeleporter.__eclids;
    }
}
