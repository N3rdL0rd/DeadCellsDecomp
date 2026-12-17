// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import critter.Rat;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import UserStats;
class PerkShop extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.PerkShop);

    public var _pile: tool.CPoint;
    public var size: Int;

    public function new(l: pr.Level, r: Room) {
        var var12: tool.CPoint;
        var var22: tool.CPoint;
        var var28: tool.CPoint;
        var var42: tool.CPoint;
        var var48: tool.CPoint;
        var var62: tool.CPoint;
        var var68: tool.CPoint;
        var var82: tool.CPoint;
        var var88: tool.CPoint;
        var var102: tool.CPoint;
        super(l, r);
        var level2: pr.Level = this.level;
        if (this._pile == null) {
            var12 = super.getMarkerPoint("pile");
            this._pile = var12;
        } else {
            var12 = this._pile;
        }
        var var19: Int = var12.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var22 = super.getMarkerPoint("pile");
            this._pile = var22;
        } else {
            var22 = this._pile;
        }
        new Rat(level2, var19, var22.cy);
        var level3: pr.Level = this.level;
        if (this._pile == null) {
            var28 = super.getMarkerPoint("pile");
            this._pile = var28;
        } else {
            var28 = this._pile;
        }
        var var39: Int = var28.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var42 = super.getMarkerPoint("pile");
            this._pile = var42;
        } else {
            var42 = this._pile;
        }
        new Rat(level3, var39, var42.cy);
        var level4: pr.Level = this.level;
        if (this._pile == null) {
            var48 = super.getMarkerPoint("pile");
            this._pile = var48;
        } else {
            var48 = this._pile;
        }
        var var59: Int = var48.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var62 = super.getMarkerPoint("pile");
            this._pile = var62;
        } else {
            var62 = this._pile;
        }
        new Rat(level4, var59, var62.cy);
        var level5: pr.Level = this.level;
        if (this._pile == null) {
            var68 = super.getMarkerPoint("pile");
            this._pile = var68;
        } else {
            var68 = this._pile;
        }
        var var79: Int = var68.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var82 = super.getMarkerPoint("pile");
            this._pile = var82;
        } else {
            var82 = this._pile;
        }
        new Rat(level5, var79, var82.cy);
        var level6: pr.Level = this.level;
        if (this._pile == null) {
            var88 = super.getMarkerPoint("pile");
            this._pile = var88;
        } else {
            var88 = this._pile;
        }
        var var99: Int = var88.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var102 = super.getMarkerPoint("pile");
            this._pile = var102;
        } else {
            var102 = this._pile;
        }
        new Rat(level6, var99, var102.cy);
    }

    public function get_pile(): tool.CPoint {
        if (this._pile == null) {
            var markerPoint: tool.CPoint = super.getMarkerPoint("pile");
            this._pile = markerPoint;
            return markerPoint;
        }
        return this._pile;
    }

    public override function init(): Void {
        var var32: Int;
        var userUserStats: UserStats = pr.Game.ME.user.userStats;
        var var25: Int = 0 + userUserStats.deathByTrapCL + userUserStats.deathByTrap + userUserStats.deathByFatalFall + userUserStats.deathByInfection + userUserStats.deathBySuicide;
        for (var12 in userUserStats.monsters) {
            var25 += var12.killedBy;
        }
        if (var25 >= 1000) {
            var32 = 2;
        } else {
            var userUserStats2: UserStats = pr.Game.ME.user.userStats;
            var var46: Int = 0 + userUserStats2.deathByTrapCL + userUserStats2.deathByTrap + userUserStats2.deathByFatalFall + userUserStats2.deathByInfection + userUserStats2.deathBySuicide;
            for (var50 in userUserStats2.monsters) {
                var46 += var50.killedBy;
            }
            var32 = (var46 >= 500 ? 1 : 0);
        }
        this.size = var32;
        super.init();
    }

    public override function initGfx(): Void {
        var sPivot: SpritePivot;
        var sLib2: SpriteLib;
        var sGroupName: String;
        var var17: LibGroup;
        var sLib: SpriteLib;
        var sGroupName2: String;
        var var54: LibGroup;
        var var22: FrameData;
        super.initGfx();
        var s: HSprite = super.getSprite("shopPerk");
        if (s != null) {
            var e: en.inter.Examinable = super.getExaminable("pile");
            var size2: Int = this.size;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (s.allocated && s.lib != null) {
                    s.lib.removeChild(s);
                }
                s.lib = null;
                if (s.allocated) {
                    s.lib.addChild(s);
                }
                if (s.pivot.isUndefined) {
                    sPivot = s.pivot;
                    sPivot.centerFactorX = s.lib.defaultCenterX;
                    sPivot.centerFactorY = s.lib.defaultCenterY;
                    sPivot.usingFactor = true;
                    sPivot.isUndefined = false;
                }
            }
            if (s.groupName != "shopPerk") {
                s.groupName = "shopPerk";
            }
            if (!s.destroyed && s.lib != null && s.groupName != null) {
                sLib2 = s.lib;
                sGroupName = s.groupName;
                if (sGroupName == null) {
                    var17 = sLib2.currentGroup;
                } else {
                    var17 = sLib2.groups.get(sGroupName);
                }
                s.group = var17;
                sLib = s.lib;
                sGroupName2 = s.groupName;
                if (sGroupName2 == null) {
                    var54 = sLib.currentGroup;
                } else {
                    var54 = sLib.groups.get(sGroupName2);
                }
                if (var54 == null) {
                    var22 = null;
                } else {
                    var22 = var54.frames[size2];
                }
                s.frameData = var22;
                if (s.frameData == null) {
                    throw 'Unknown frame: ${s.groupName}($size2)';
                }
                if (s.rawTile == null) {
                    s.rawTile = s.lib.pages[s.frameData.page].clone();
                } else {
                    s.rawTile.setTexture(s.lib.pages[s.frameData.page].innerTex);
                }
                if (s.lastPage != s.frameData.page && s.onPageChange != null) {
                    s.onPageChange();
                }
                s.lastPage = s.frameData.page;
                s.setFrame(size2);
            } else {
                s.setEmptyTexture();
            }
            var sPivot2: SpritePivot = s.pivot;
            sPivot2.centerFactorX = 0.5;
            sPivot2.centerFactorY = 0.0;
            sPivot2.usingFactor = true;
            sPivot2.isUndefined = false;
            s.posChanged = true;
            s.x = (e.cx + e.xr) * 24.0;
        }
    }

    public override function isCdbExaminableEntryActive(id: String, idx: Int): Bool {
        var var4: Bool;
        if (id == "pile") {
            var4 = idx == this.size;
        } else {
            return super.isCdbExaminableEntryActive(id, idx);
        }
        return var4;
    }

    public override function postUpdate(dt: Float): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var fx: Fx;
        var var50: tool.CPoint;
        var var67: Float;
        var var70: tool.CPoint;
        var var75: Int;
        var var80: Float;
        var fx2: Fx;
        var var96: tool.CPoint;
        var var114: Float;
        var var117: tool.CPoint;
        var var122: Int;
        var var130: Float;
        var fx3: Fx;
        var var147: tool.CPoint;
        var var165: Float;
        var var168: tool.CPoint;
        var var173: Int;
        var var181: Float;
        var var27: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var fx4: Fx;
        var var230: tool.CPoint;
        var var248: Float;
        var var251: tool.CPoint;
        var var256: Int;
        var var262: Float;
        var fx5: Fx;
        var var269: tool.CPoint;
        var var287: Float;
        var var290: tool.CPoint;
        var var295: Int;
        var var302: Float;
        var fx6: Fx;
        var var310: tool.CPoint;
        var var328: Float;
        var var331: tool.CPoint;
        var var336: Int;
        var var344: Float;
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
            var size2: Int = this.size;
            switch (size2) {
                case 0:
                    fx = this.get_fx();
                    if (this._pile == null) {
                        var50 = super.getMarkerPoint("pile");
                        this._pile = var50;
                    } else {
                        var50 = this._pile;
                    }
                    var67 = (var50.cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1);
                    if (this._pile == null) {
                        var70 = super.getMarkerPoint("pile");
                        this._pile = var70;
                    } else {
                        var70 = this._pile;
                    }
                    var75 = (var70.cy + 1) * 24;
                    var80 = 24.0 * (0.5 + Math.random() * 1.5);
                    fx.smellSmokeXY(var67, var75 - var80, 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
                case 1:
                    fx2 = this.get_fx();
                    if (this._pile == null) {
                        var96 = super.getMarkerPoint("pile");
                        this._pile = var96;
                    } else {
                        var96 = this._pile;
                    }
                    var114 = (var96.cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1);
                    if (this._pile == null) {
                        var117 = super.getMarkerPoint("pile");
                        this._pile = var117;
                    } else {
                        var117 = this._pile;
                    }
                    var122 = (var117.cy + 1) * 24;
                    var130 = 24.0 * (2.0 + Math.random() * 2.0);
                    fx2.smellSmokeXY(var114, var122 - var130, 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
                case 2:
                    fx3 = this.get_fx();
                    if (this._pile == null) {
                        var147 = super.getMarkerPoint("pile");
                        this._pile = var147;
                    } else {
                        var147 = this._pile;
                    }
                    var165 = (var147.cx + 0.5) * 24.0 + Math.random() * 65.0 * (Std.random(2) * 2 - 1);
                    if (this._pile == null) {
                        var168 = super.getMarkerPoint("pile");
                        this._pile = var168;
                    } else {
                        var168 = this._pile;
                    }
                    var173 = (var168.cy + 1) * 24;
                    var181 = 24.0 * (2.0 + Math.random() * 2.0);
                    fx3.smellSmokeXY(var165, var173 - var181, 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var197: Float = 0.03 * this.cd.baseFps;
        if (cd3.fastCheck.exists(#if deadcells_windows 843055104 #else 849346560 #end)) {
            var27 = true;
        } else {
            var var205: Float = Math.ffloor(var197 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(#if deadcells_windows 843055104 #else 849346560 #end);
            if (get3 == null || !(var205 < get3.frames) || !false) {
                if (var205 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var205;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(#if deadcells_windows 843055104 #else 849346560 #end, var205);
                        cd3.fastCheck.set(#if deadcells_windows 843055104 #else 849346560 #end, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var27 = false;
        }
        if (!var27) {
            var size3: Int = this.size;
            switch (size3) {
                case 0:
                    fx4 = this.get_fx();
                    if (this._pile == null) {
                        var230 = super.getMarkerPoint("pile");
                        this._pile = var230;
                    } else {
                        var230 = this._pile;
                    }
                    var248 = (var230.cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1);
                    if (this._pile == null) {
                        var251 = super.getMarkerPoint("pile");
                        this._pile = var251;
                    } else {
                        var251 = this._pile;
                    }
                    var256 = (var251.cy + 1) * 24;
                    var262 = 24.0 * (0.5 + Math.random());
                    fx4.flies(var248, var256 - var262, null, null);
                case 1:
                    fx5 = this.get_fx();
                    if (this._pile == null) {
                        var269 = super.getMarkerPoint("pile");
                        this._pile = var269;
                    } else {
                        var269 = this._pile;
                    }
                    var287 = (var269.cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1);
                    if (this._pile == null) {
                        var290 = super.getMarkerPoint("pile");
                        this._pile = var290;
                    } else {
                        var290 = this._pile;
                    }
                    var295 = (var290.cy + 1) * 24;
                    var302 = 24.0 * (1.0 + Math.random() * 3.0);
                    fx5.flies(var287, var295 - var302, null, null);
                case 2:
                    fx6 = this.get_fx();
                    if (this._pile == null) {
                        var310 = super.getMarkerPoint("pile");
                        this._pile = var310;
                    } else {
                        var310 = this._pile;
                    }
                    var328 = (var310.cx + 0.5) * 24.0 + Math.random() * 60.0 * (Std.random(2) * 2 - 1);
                    if (this._pile == null) {
                        var331 = super.getMarkerPoint("pile");
                        this._pile = var331;
                    } else {
                        var331 = this._pile;
                    }
                    var336 = (var331.cy + 1) * 24;
                    var344 = 24.0 * (1.0 + Math.random() * 3.0);
                    fx6.flies(var328, var336 - var344, null, null);
            }
        }
    }

    public override function getCLID(): Int {
        return PerkShop.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var size2: Int = this.size;
        if (size2 >= 0 && size2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = size2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), size2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("size");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(PerkShop.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var var8: Int = input2.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.size = var8;
    }
}
