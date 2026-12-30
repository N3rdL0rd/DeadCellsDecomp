// This file has been completely decompiled.
package tool;

class TierDistribution implements hxbit.Serializable {
    @:s public var droppedDef: Int;
    @:s public var droppedWeapon: Int;
    @:s public var droppedActive: Int;
    public function new() {
        this.droppedDef = this.droppedWeapon = this.droppedActive = 0;
    }

    public function registerPick(k: String, n: Null<Int> = 1): Void {
        var i: Int = 0;
        while (i < cast(n, Int)) {
            i++;
            switch (k) {
                case "BrutalityUp":
                    this.droppedWeapon++;
                case "SurvivalUp":
                    this.droppedDef++;
                case "TacticUp":
                    this.droppedActive++;
                default:
                    throw "Unknown item " + k + " registered in TierDistrib";
            }
        }
    }

}
