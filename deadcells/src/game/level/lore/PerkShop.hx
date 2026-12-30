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
    public var _pile: tool.CPoint;
    @:s public var size: Int;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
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

}
