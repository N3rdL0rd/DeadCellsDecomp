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
        super(l, r);
        var level2: pr.Level = this.level;
        var var12: tool.CPoint;
        if (this._pile == null) {
            var12 = super.getMarkerPoint("pile");
            this._pile = var12;
        } else {
            var12 = this._pile;
        }
        var var19: Int = var12.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        var var22: tool.CPoint;
        if (this._pile == null) {
            var22 = super.getMarkerPoint("pile");
            this._pile = var22;
        } else {
            var22 = this._pile;
        }
        new Rat(level2, var19, var22.cy);
        var level3: pr.Level = this.level;
        var var28: tool.CPoint;
        if (this._pile == null) {
            var28 = super.getMarkerPoint("pile");
            this._pile = var28;
        } else {
            var28 = this._pile;
        }
        var var39: Int = var28.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        var var42: tool.CPoint;
        if (this._pile == null) {
            var42 = super.getMarkerPoint("pile");
            this._pile = var42;
        } else {
            var42 = this._pile;
        }
        new Rat(level3, var39, var42.cy);
        var level4: pr.Level = this.level;
        var var48: tool.CPoint;
        if (this._pile == null) {
            var48 = super.getMarkerPoint("pile");
            this._pile = var48;
        } else {
            var48 = this._pile;
        }
        var var59: Int = var48.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        var var62: tool.CPoint;
        if (this._pile == null) {
            var62 = super.getMarkerPoint("pile");
            this._pile = var62;
        } else {
            var62 = this._pile;
        }
        new Rat(level4, var59, var62.cy);
        var level5: pr.Level = this.level;
        var var68: tool.CPoint;
        if (this._pile == null) {
            var68 = super.getMarkerPoint("pile");
            this._pile = var68;
        } else {
            var68 = this._pile;
        }
        var var79: Int = var68.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        var var82: tool.CPoint;
        if (this._pile == null) {
            var82 = super.getMarkerPoint("pile");
            this._pile = var82;
        } else {
            var82 = this._pile;
        }
        new Rat(level5, var79, var82.cy);
        var level6: pr.Level = this.level;
        var var88: tool.CPoint;
        if (this._pile == null) {
            var88 = super.getMarkerPoint("pile");
            this._pile = var88;
        } else {
            var88 = this._pile;
        }
        var var99: Int = var88.cx + Std.random(3) * (Std.random(2) * 2 - 1);
        var var102: tool.CPoint;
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
        var userUserStats: UserStats = pr.Game.ME.user.userStats;
        var var25: Int = 0 + userUserStats.deathByTrapCL + userUserStats.deathByTrap + userUserStats.deathByFatalFall + userUserStats.deathByInfection + userUserStats.deathBySuicide;
        for (var12 in userUserStats.monsters) {
            var25 += var12.killedBy;
        }
        var var32: Int;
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
        super.initGfx();
        var s: HSprite = super.getSprite("shopPerk");
        if (s != null) {
            var e: en.inter.Examinable = super.getExaminable("pile");
            var size2: Int = this.size;
                        s.set(null, "shopPerk", size2);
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
        super.postUpdate(dt);
        if (!this.cd._hasSetF(417333248, 0.06 * this.cd.baseFps, false)) {
            switch (this.size) {
                case 0:
                    this.get_fx().smellSmokeXY(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - 24.0 * (0.5 + Math.random() * 1.5), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
                case 1:
                    this.get_fx().smellSmokeXY(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - 24.0 * (2.0 + Math.random() * 2.0), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
                case 2:
                    this.get_fx().smellSmokeXY(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 65.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - 24.0 * (2.0 + Math.random() * 2.0), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
            }
        }
        if (!this.cd._hasSetF(#if deadcells_windows 843055104 #else 849346560 #end, 0.03 * this.cd.baseFps, false)) {
            switch (this.size) {
                case 0:
                    this.get_fx().flies(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - 24.0 * (0.5 + Math.random()), null, null);
                case 1:
                    this.get_fx().flies(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - 24.0 * (1.0 + Math.random() * 3.0), null, null);
                case 2:
                    this.get_fx().flies(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 60.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - 24.0 * (1.0 + Math.random() * 3.0), null, null);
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
