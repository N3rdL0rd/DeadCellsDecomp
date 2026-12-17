// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import critter.Crow;
import critter.Rat;
class MassGrave1 extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.MassGrave1);

    public var _pile: tool.CPoint;

    public function new(l: pr.Level, r: Room) {
        var var13: tool.CPoint;
        var var23: tool.CPoint;
        var var29: tool.CPoint;
        var var43: tool.CPoint;
        var var49: tool.CPoint;
        var var63: tool.CPoint;
        var var69: tool.CPoint;
        var var83: tool.CPoint;
        var var89: tool.CPoint;
        var var103: tool.CPoint;
        var var109: tool.CPoint;
        var var123: tool.CPoint;
        var var129: tool.CPoint;
        var var143: tool.CPoint;
        var var149: tool.CPoint;
        var var163: tool.CPoint;
        var var169: tool.CPoint;
        var var183: tool.CPoint;
        var var189: tool.CPoint;
        var var203: tool.CPoint;
        var var209: tool.CPoint;
        var var223: tool.CPoint;
        var var229: tool.CPoint;
        var var243: tool.CPoint;
        var var249: tool.CPoint;
        var var263: tool.CPoint;
        var var269: tool.CPoint;
        var var283: tool.CPoint;
        var var289: tool.CPoint;
        var var303: tool.CPoint;
        var var308: tool.CPoint;
        var var322: tool.CPoint;
        var var328: tool.CPoint;
        var var342: tool.CPoint;
        var var348: tool.CPoint;
        var var362: tool.CPoint;
        var var368: tool.CPoint;
        var var382: tool.CPoint;
        var var388: tool.CPoint;
        var var402: tool.CPoint;
        super(l, r);
        var level2: pr.Level = this.level;
        if (this._pile == null) {
            var13 = super.getMarkerPoint("pile");
            this._pile = var13;
        } else {
            var13 = this._pile;
        }
        var var20: Int = var13.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var23 = super.getMarkerPoint("pile");
            this._pile = var23;
        } else {
            var23 = this._pile;
        }
        new Crow(level2, var20, var23.cy);
        var level3: pr.Level = this.level;
        if (this._pile == null) {
            var29 = super.getMarkerPoint("pile");
            this._pile = var29;
        } else {
            var29 = this._pile;
        }
        var var40: Int = var29.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var43 = super.getMarkerPoint("pile");
            this._pile = var43;
        } else {
            var43 = this._pile;
        }
        new Crow(level3, var40, var43.cy);
        var level4: pr.Level = this.level;
        if (this._pile == null) {
            var49 = super.getMarkerPoint("pile");
            this._pile = var49;
        } else {
            var49 = this._pile;
        }
        var var60: Int = var49.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var63 = super.getMarkerPoint("pile");
            this._pile = var63;
        } else {
            var63 = this._pile;
        }
        new Crow(level4, var60, var63.cy);
        var level5: pr.Level = this.level;
        if (this._pile == null) {
            var69 = super.getMarkerPoint("pile");
            this._pile = var69;
        } else {
            var69 = this._pile;
        }
        var var80: Int = var69.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var83 = super.getMarkerPoint("pile");
            this._pile = var83;
        } else {
            var83 = this._pile;
        }
        new Crow(level5, var80, var83.cy);
        var level6: pr.Level = this.level;
        if (this._pile == null) {
            var89 = super.getMarkerPoint("pile");
            this._pile = var89;
        } else {
            var89 = this._pile;
        }
        var var100: Int = var89.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var103 = super.getMarkerPoint("pile");
            this._pile = var103;
        } else {
            var103 = this._pile;
        }
        new Crow(level6, var100, var103.cy);
        var level7: pr.Level = this.level;
        if (this._pile == null) {
            var109 = super.getMarkerPoint("pile");
            this._pile = var109;
        } else {
            var109 = this._pile;
        }
        var var120: Int = var109.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var123 = super.getMarkerPoint("pile");
            this._pile = var123;
        } else {
            var123 = this._pile;
        }
        new Crow(level7, var120, var123.cy);
        var level8: pr.Level = this.level;
        if (this._pile == null) {
            var129 = super.getMarkerPoint("pile");
            this._pile = var129;
        } else {
            var129 = this._pile;
        }
        var var140: Int = var129.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var143 = super.getMarkerPoint("pile");
            this._pile = var143;
        } else {
            var143 = this._pile;
        }
        new Crow(level8, var140, var143.cy);
        var level9: pr.Level = this.level;
        if (this._pile == null) {
            var149 = super.getMarkerPoint("pile");
            this._pile = var149;
        } else {
            var149 = this._pile;
        }
        var var160: Int = var149.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var163 = super.getMarkerPoint("pile");
            this._pile = var163;
        } else {
            var163 = this._pile;
        }
        new Crow(level9, var160, var163.cy);
        var level10: pr.Level = this.level;
        if (this._pile == null) {
            var169 = super.getMarkerPoint("pile");
            this._pile = var169;
        } else {
            var169 = this._pile;
        }
        var var180: Int = var169.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var183 = super.getMarkerPoint("pile");
            this._pile = var183;
        } else {
            var183 = this._pile;
        }
        new Crow(level10, var180, var183.cy);
        var level11: pr.Level = this.level;
        if (this._pile == null) {
            var189 = super.getMarkerPoint("pile");
            this._pile = var189;
        } else {
            var189 = this._pile;
        }
        var var200: Int = var189.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var203 = super.getMarkerPoint("pile");
            this._pile = var203;
        } else {
            var203 = this._pile;
        }
        new Crow(level11, var200, var203.cy);
        var level12: pr.Level = this.level;
        if (this._pile == null) {
            var209 = super.getMarkerPoint("pile");
            this._pile = var209;
        } else {
            var209 = this._pile;
        }
        var var220: Int = var209.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var223 = super.getMarkerPoint("pile");
            this._pile = var223;
        } else {
            var223 = this._pile;
        }
        new Crow(level12, var220, var223.cy);
        var level13: pr.Level = this.level;
        if (this._pile == null) {
            var229 = super.getMarkerPoint("pile");
            this._pile = var229;
        } else {
            var229 = this._pile;
        }
        var var240: Int = var229.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var243 = super.getMarkerPoint("pile");
            this._pile = var243;
        } else {
            var243 = this._pile;
        }
        new Crow(level13, var240, var243.cy);
        var level14: pr.Level = this.level;
        if (this._pile == null) {
            var249 = super.getMarkerPoint("pile");
            this._pile = var249;
        } else {
            var249 = this._pile;
        }
        var var260: Int = var249.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var263 = super.getMarkerPoint("pile");
            this._pile = var263;
        } else {
            var263 = this._pile;
        }
        new Crow(level14, var260, var263.cy);
        var level15: pr.Level = this.level;
        if (this._pile == null) {
            var269 = super.getMarkerPoint("pile");
            this._pile = var269;
        } else {
            var269 = this._pile;
        }
        var var280: Int = var269.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var283 = super.getMarkerPoint("pile");
            this._pile = var283;
        } else {
            var283 = this._pile;
        }
        new Crow(level15, var280, var283.cy);
        var level16: pr.Level = this.level;
        if (this._pile == null) {
            var289 = super.getMarkerPoint("pile");
            this._pile = var289;
        } else {
            var289 = this._pile;
        }
        var var300: Int = var289.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var303 = super.getMarkerPoint("pile");
            this._pile = var303;
        } else {
            var303 = this._pile;
        }
        new Crow(level16, var300, var303.cy);
        var level17: pr.Level = this.level;
        if (this._pile == null) {
            var308 = super.getMarkerPoint("pile");
            this._pile = var308;
        } else {
            var308 = this._pile;
        }
        var var319: Int = var308.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var322 = super.getMarkerPoint("pile");
            this._pile = var322;
        } else {
            var322 = this._pile;
        }
        new Rat(level17, var319, var322.cy);
        var level18: pr.Level = this.level;
        if (this._pile == null) {
            var328 = super.getMarkerPoint("pile");
            this._pile = var328;
        } else {
            var328 = this._pile;
        }
        var var339: Int = var328.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var342 = super.getMarkerPoint("pile");
            this._pile = var342;
        } else {
            var342 = this._pile;
        }
        new Rat(level18, var339, var342.cy);
        var level19: pr.Level = this.level;
        if (this._pile == null) {
            var348 = super.getMarkerPoint("pile");
            this._pile = var348;
        } else {
            var348 = this._pile;
        }
        var var359: Int = var348.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var362 = super.getMarkerPoint("pile");
            this._pile = var362;
        } else {
            var362 = this._pile;
        }
        new Rat(level19, var359, var362.cy);
        var level20: pr.Level = this.level;
        if (this._pile == null) {
            var368 = super.getMarkerPoint("pile");
            this._pile = var368;
        } else {
            var368 = this._pile;
        }
        var var379: Int = var368.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var382 = super.getMarkerPoint("pile");
            this._pile = var382;
        } else {
            var382 = this._pile;
        }
        new Rat(level20, var379, var382.cy);
        var level21: pr.Level = this.level;
        if (this._pile == null) {
            var388 = super.getMarkerPoint("pile");
            this._pile = var388;
        } else {
            var388 = this._pile;
        }
        var var399: Int = var388.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var402 = super.getMarkerPoint("pile");
            this._pile = var402;
        } else {
            var402 = this._pile;
        }
        new Rat(level21, var399, var402.cy);
    }

    public function get_pile(): tool.CPoint {
        if (this._pile == null) {
            var markerPoint: tool.CPoint = super.getMarkerPoint("pile");
            this._pile = markerPoint;
            return markerPoint;
        }
        return this._pile;
    }

    public override function postUpdate(dt: Float): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var49: tool.CPoint;
        var var69: tool.CPoint;
        var var27: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var126: tool.CPoint;
        var var147: tool.CPoint;
        super.postUpdate(dt);
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(417333248)) {
            var10 = true;
        } else {
            var var33: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(417333248);
            if (get2 == null || !(var33 < get2.frames) || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(417333248, var33);
                        cd2.fastCheck.set(417333248, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var fx: Fx = this.get_fx();
            if (this._pile == null) {
                var49 = super.getMarkerPoint("pile");
                this._pile = var49;
            } else {
                var49 = this._pile;
            }
            var var66: Float = (var49.cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1);
            if (this._pile == null) {
                var69 = super.getMarkerPoint("pile");
                this._pile = var69;
            } else {
                var69 = this._pile;
            }
            var var74: Int = (var69.cy + 1) * 24;
            var var79: Float = 24.0 * (3.0 + Math.random() * 3.0);
            fx.smellSmokeXY(var66, var74 - var79, 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        }
        var cd3: tool.Cooldown = this.cd;
        var var94: Float = 0.03 * this.cd.baseFps;
        if (cd3.fastCheck.exists(#if deadcells_windows 843055104 #else 849346560 #end)) {
            var27 = true;
        } else {
            var var102: Float = Math.ffloor(var94 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(#if deadcells_windows 843055104 #else 849346560 #end);
            if (get3 == null || !(var102 < get3.frames) || !false) {
                if (var102 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var102;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(#if deadcells_windows 843055104 #else 849346560 #end, var102);
                        cd3.fastCheck.set(#if deadcells_windows 843055104 #else 849346560 #end, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var27 = false;
        }
        if (!var27) {
            var fx2: Fx = this.get_fx();
            if (this._pile == null) {
                var126 = super.getMarkerPoint("pile");
                this._pile = var126;
            } else {
                var126 = this._pile;
            }
            var var144: Float = (var126.cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1);
            if (this._pile == null) {
                var147 = super.getMarkerPoint("pile");
                this._pile = var147;
            } else {
                var147 = this._pile;
            }
            var var152: Int = (var147.cy + 1) * 24;
            var var159: Float = 24.0 * (1.0 + Math.random() * 2.0);
            fx2.flies(var144, var152 - var159, null, null);
        }
    }

    public override function getCLID(): Int {
        return MassGrave1.__clid;
    }
}
