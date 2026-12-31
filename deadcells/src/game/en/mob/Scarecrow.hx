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
        var var72: Float = this.lastHit - this.firstHit;
        var var76: Float;
        if (var72 > 0.0) {
            var var5: Int = Std.int(var72 + 0.5);
            var var6: Int = (var5 < var72 ? var5 + 1 : var5);
            var76 = var6;
        } else {
            if (var72 < 0.0) {
                var var79: Int = Std.int(var72 - 0.5);
                var var80: Int = (var79 < var72 ? var79 + 1 : var79);
                var76 = var80;
            } else {
                var76 = 0.0;
            }
        }
        var t: Float = var76 / 60.0;
        var dps: Float;
        if (t < 1.0) {
            dps = this.totalDmg;
        } else {
            dps = this.totalDmg / t;
        }
        var langT: GetText = Lang.t;
        var var12: Null<Int> = 1;
        if (var12 == null) {
            var12 = 1;
        }
        var var87: Int = cast(var12, Int);
        var var94: Float;
        if (var87 <= 0) {
            var94 = Std.int((dps > 0.0 ? dps + 0.5 : (dps < 0.0 ? dps - 0.5 : 0.0)));
        } else {
            var var97: Float = Math.pow(10.0, var87);
            var var98: Float = dps * var97;
            var94 = Std.int((var98 > 0.0 ? var98 + 0.5 : (var98 < 0.0 ? var98 - 0.5 : 0.0))) / var97;
        }
        var dpsTxt: String = GetText.inlineL113(langT, "U34_DPS ::dps::", { _dps: var94 });
        var langT2: GetText = Lang.t;
        var avg2: Float = this.avg;
        var var108: Null<Int> = 1;
        if (var108 == null) {
            var108 = 1;
        }
        var var110: Int = cast(var108, Int);
        var var118: Float;
        if (var110 <= 0) {
            var118 = Std.int((avg2 > 0.0 ? avg2 + 0.5 : (avg2 < 0.0 ? avg2 - 0.5 : 0.0)));
        } else {
            var var121: Float = Math.pow(10.0, var110);
            var var122: Float = avg2 * var121;
            var118 = Std.int((var122 > 0.0 ? var122 + 0.5 : (var122 < 0.0 ? var122 - 0.5 : 0.0))) / var121;
        }
        var avgTxt: String = GetText.inlineL113(langT2, "U34_AVG ::avg::", { _avg: var118 });
        var langT3: GetText = Lang.t;
        var highest2: Float = this.highest;
        var var132: Null<Int> = 1;
        if (var132 == null) {
            var132 = 1;
        }
        var var134: Int = cast(var132, Int);
        var var142: Float;
        if (var134 <= 0) {
            var142 = Std.int((highest2 > 0.0 ? highest2 + 0.5 : (highest2 < 0.0 ? highest2 - 0.5 : 0.0)));
        } else {
            var var145: Float = Math.pow(10.0, var134);
            var var146: Float = highest2 * var145;
            var142 = Std.int((var146 > 0.0 ? var146 + 0.5 : (var146 < 0.0 ? var146 - 0.5 : 0.0))) / var145;
        }
        var highestTxt: String = GetText.inlineL113(langT3, "U34_HIGHEST ::highest::", { _highest: var142 });
        var langT4: GetText = Lang.t;
        var var156: Float = Math.pow(10.0, 1.0);
        var var157: Float = t * var156;
        var timeTxt: String = GetText.inlineL113(langT4, "U34_TIME ::time::", { _time: Std.int((var157 > 0.0 ? var157 + 0.5 : (var157 < 0.0 ? var157 - 0.5 : 0.0))) / var156 });
        var totalTxt: String = GetText.inlineL113(Lang.t, "U34_TOTAL ::total::", { _total: this.totalDmg });
        var txt: String = dpsTxt + " | " + avgTxt + " | " + highestTxt + " | " + timeTxt + " | " + totalTxt;
        var stringBuf2: StringBuf = this.stringBuf;
        var var178: String = Std.string(Date.now()) + " - ";
        var onlyName: String;
        var var53: String;
        var var52: String;
        if (this.lastWeaponHit != null) {
            var lastWeaponHit2: tool.InventItem = this.lastWeaponHit;
            switch (lastWeaponHit2.kind) {
                case Weapon(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Active(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Talisman(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case BagItem(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case __D_Passive:
                    var52 = "";
                case Consumable(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case PreciousLoot(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Meta(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Perk(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Skin(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Head(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case Aspect(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
                case BossRushStatueUnlock(_):
                    onlyName = lastWeaponHit2.getOnlyName(false);
                    if (lastWeaponHit2.hasLevels()) {
                        var53 = (" " : LocaleString).add(lastWeaponHit2.getNameSuffix());
                    } else {
                        var53 = "";
                    }
                    var52 = (onlyName : LocaleString).add(var53);
            }
        } else {
            var52 = "";
        }
        stringBuf2.add(var178 + var52 + " : " + txt + "\n");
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
        var var41: Float = this.lastHit - this.firstHit;
        var var46: Float;
        if (var41 > 0.0) {
            var var44: Int = Std.int(var41 + 0.5);
            var var45: Int = (var44 < var41 ? var44 + 1 : var44);
            var46 = var45;
        } else {
            if (var41 < 0.0) {
                var var49: Int = Std.int(var41 - 0.5);
                var var50: Int = (var49 < var41 ? var49 + 1 : var49);
                var46 = var50;
            } else {
                var46 = 0.0;
            }
        }
        var t: Float = var46 / 60.0;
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
            var var93: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (var93 < 0.0 ? 0.0 : (var93 > 1.0 ? 1.0 : var93));
            var spr2: HSprite = this.spr;
            var var96: Entity = (a.carrier != null ? a.carrier : a.source);
            spr2.rotation += -((var96.cx + var96.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
        }
        if (a.sourceWeapon != null || a.sourceItem != null) {
            var var119: tool.InventItem = (a.sourceWeapon != null ? a.sourceWeapon.item : a.sourceItem);
            this.lastWeaponHit = var119;
        }
    }

    public override function behaviourAi(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX *= -1.0;
        this.da += (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var var21: Float = this.da;
        if ((var21 < 0.0 ? -var21 : var21) >= 0.5) {
            var da2: Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3: HSprite = this.spr;
        var var35: Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.rotation = (var35 < -1.57 ? -1.57 : (var35 > 1.57 ? 1.57 : var35));
        this.da *= Math.pow(0.9, super.get_tmod());
        if (this.gameplayLabel != null) {
            var gameplayLabel2: Text = this.gameplayLabel;
            var toGlobalY2: Float = this._level.toGlobalY((this.cy + this.yr) * 24.0);
            gameplayLabel2.y = toGlobalY2;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Scarecrow.__eclids;
    }
}
