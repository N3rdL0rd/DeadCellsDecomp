// This file has been completely decompiled.
package en.mob;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import ui.Text;
import tool.Cooldown.Weapon;
import en.Active;

class Scarecrow extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Scarecrow {
        var e: en.mob.Scarecrow = new en.mob.Scarecrow(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [17484, 32068, 38538];

    @:s public var da: Float = 0.0;
    @:s public var firstHit: Float = -1.0;
    @:s public var lastHit: Float = -1.0;
    @:s public var totalDmg: Float = 0.0;
    @:s public var avg: Float = -1.0;
    @:s public var highest: Float = 0.0;
    public var canLog: Bool = false;
    public var lastWeaponHit: tool.InventItem = null;
    public var stringBuf: StringBuf;
    public var dumpFolderPath: String = "logs/ScarecrowLogs/";
    public var dumpFileName: String = "logs.txt";

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Scarecrow", dmgTier, lifeTier);
        this.hei = 50.400000000000006;
        this.radius = 19.200000000000003;
    }

    public override function init(): Void {
        super.init();
        this.stringBuf = new StringBuf();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "scareCrow", 0.5, 0.95, null, true, null, null);
    }

    public function endDamageSession(): Void {
        var value: Float = this.lastHit - this.firstHit;
        var value2: Float;
        if (value > 0.0) {
            var n: Int = Std.int(value + 0.5);
            var n2: Int = (n < value ? n + 1 : n);
            value2 = n2;
        } else {
            if (value < 0.0) {
                var n3: Int = Std.int(value - 0.5);
                var n4: Int = (n3 < value ? n3 + 1 : n3);
                value2 = n4;
            } else {
                value2 = 0.0;
            }
        }
        var t: Float = value2 / 60.0;
        var dps: Float;
        if (t < 1.0) {
            dps = this.totalDmg;
        } else {
            dps = this.totalDmg / t;
        }
        var langT: GetText = Lang.t;
        var n5: Null<Int> = 1;
        if (n5 == null) {
            n5 = 1;
        }
        var n6: Int = cast(n5, Int);
        var value3: Float;
        if (n6 <= 0) {
            value3 = Std.int((dps > 0.0 ? dps + 0.5 : (dps < 0.0 ? dps - 0.5 : 0.0)));
        } else {
            var value4: Float = Math.pow(10.0, n6);
            var value5: Float = dps * value4;
            value3 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / value4;
        }
        var dpsTxt: String = GetText.inlineL113(langT, "U34_DPS ::dps::", { _dps: value3 });
        var langT2: GetText = Lang.t;
        var avg: Float = this.avg;
        var n7: Null<Int> = 1;
        if (n7 == null) {
            n7 = 1;
        }
        var n8: Int = cast(n7, Int);
        var value6: Float;
        if (n8 <= 0) {
            value6 = Std.int((avg > 0.0 ? avg + 0.5 : (avg < 0.0 ? avg - 0.5 : 0.0)));
        } else {
            var value7: Float = Math.pow(10.0, n8);
            var value8: Float = avg * value7;
            value6 = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / value7;
        }
        var avgTxt: String = GetText.inlineL113(langT2, "U34_AVG ::avg::", { _avg: value6 });
        var langT3: GetText = Lang.t;
        var highest: Float = this.highest;
        var n9: Null<Int> = 1;
        if (n9 == null) {
            n9 = 1;
        }
        var n10: Int = cast(n9, Int);
        var value9: Float;
        if (n10 <= 0) {
            value9 = Std.int((highest > 0.0 ? highest + 0.5 : (highest < 0.0 ? highest - 0.5 : 0.0)));
        } else {
            var value10: Float = Math.pow(10.0, n10);
            var value11: Float = highest * value10;
            value9 = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / value10;
        }
        var highestTxt: String = GetText.inlineL113(langT3, "U34_HIGHEST ::highest::", { _highest: value9 });
        var langT4: GetText = Lang.t;
        var value12: Float = Math.pow(10.0, 1.0);
        var value13: Float = t * value12;
        var timeTxt: String = GetText.inlineL113(langT4, "U34_TIME ::time::", { _time: Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / value12 });
        var totalTxt: String = GetText.inlineL113(Lang.t, "U34_TOTAL ::total::", { _total: this.totalDmg });
        var txt: String = dpsTxt + " | " + avgTxt + " | " + highestTxt + " | " + timeTxt + " | " + totalTxt;
        var stringBuf: StringBuf = this.stringBuf;
        var str: String = Std.string(Date.now()) + " - ";
        var onlyName: String;
        var str2: String;
        var str3: String;
        if (this.lastWeaponHit != null) {
            var lastWeaponHit: tool.InventItem = this.lastWeaponHit;
            switch (lastWeaponHit.kind) {
                case Weapon(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Active(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Talisman(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case BagItem(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case __D_Passive:
                    str3 = "";
                case Consumable(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case PreciousLoot(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Meta(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Perk(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Skin(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Head(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case Aspect(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
                case BossRushStatueUnlock(_):
                    onlyName = lastWeaponHit.getOnlyName(false);
                    if (lastWeaponHit.hasLevels()) {
                        str2 = (" " : LocaleString).add(lastWeaponHit.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str3 = (onlyName : LocaleString).add(str2);
            }
        } else {
            str3 = "";
        }
        stringBuf.add(str + str3 + " : " + txt + "\n");
        this.canLog = true;
        this.lastWeaponHit = null;
        this.highest = 0.0;
        this.avg = -1.0;
        ui.Console.ME.log(txt, 13186266);
        super.setGameplayLabel(txt, 16777215);
        this.totalDmg = 0.0;
        this.firstHit = -1.0;
        this.lastHit = -1.0;
        super.heal(this.maxLife);
        en.loot.Ammo.dropFromEntity(this, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "dmg") {
            this.endDamageSession();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.totalDmg += a.finalDmg;
        if (this.firstHit <= 0.0) {
            this.firstHit = pr.Game.ME.ftime;
        }
        this.lastHit = pr.Game.ME.ftime;
        var value: Float = this.lastHit - this.firstHit;
        var value2: Float;
        if (value > 0.0) {
            var n: Int = Std.int(value + 0.5);
            var n2: Int = (n < value ? n + 1 : n);
            value2 = n2;
        } else {
            if (value < 0.0) {
                var n3: Int = Std.int(value - 0.5);
                var n4: Int = (n3 < value ? n3 + 1 : n3);
                value2 = n4;
            } else {
                value2 = 0.0;
            }
        }
        var t: Float = value2 / 60.0;
        var dps: Float = (t < 1.0 ? this.totalDmg : this.totalDmg / t);
        this.highest = (this.highest < dps ? dps : this.highest);
        if (this.avg < 0.0) {
            this.avg = dps;
        } else {
            this.avg = (this.avg + dps) * 0.5;
        }
        this.cd._setF(2095054848, 2.1 * this.cd.baseFps, false);
        if ((a.carrier != null ? a.carrier : a.source) != null && !a.hasTag(29)) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var value3: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
            var spr: HSprite = this.spr;
            var carrier: Entity = (a.carrier != null ? a.carrier : a.source);
            spr.rotation += -((carrier.cx + carrier.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
        }
        if (a.sourceWeapon != null || a.sourceItem != null) {
            var item: tool.InventItem = (a.sourceWeapon != null ? a.sourceWeapon.item : a.sourceItem);
            this.lastWeaponHit = item;
        }
    }

    public override function behaviourAi(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX *= -1.0;
        this.da += (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var da: Float = this.da;
        if ((da < 0.0 ? -da : da) >= 0.5) {
            var da2: Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3: HSprite = this.spr;
        var value: Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.rotation = (value < -1.57 ? -1.57 : (value > 1.57 ? 1.57 : value));
        this.da *= Math.pow(0.9, super.get_tmod());
        if (this.gameplayLabel != null) {
            var gameplayLabel: Text = this.gameplayLabel;
            var toGlobalY2: Float = this._level.toGlobalY((this.cy + this.yr) * 24.0);
            gameplayLabel.y = toGlobalY2;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Scarecrow.__eclids;
    }
}
