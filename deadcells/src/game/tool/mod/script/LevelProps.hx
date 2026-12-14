// This file has been completely decompiled.
package tool.mod.script;

class LevelProps {
    public var timedDoor: Float;
    public var perfectKillsDoor: Float;
    public var timedBlueprint: String;
    public var timedGoldMul: Float;
    public var timedScrolls: Int;
    public var brutalityTier: Int;
    public var survivalTier: Int;
    public var wind: Float;
    public var musicIntro: String;
    public var musicLoop: String;
    public var doorColor: Int;
    public var zDoorColor: Int;
    public var chromaColor: Int;
    public var loadingColor: Int;
    public var loadingDescColor: Int;

    public function new() {
    }

    public function p_CopyPropsFrom(_props: Dynamic): Void {
        var var5: String;
        var var12: Float;
        var var21: String;
        var var23: String;
        this.brutalityTier = cast((_props : Dynamic).brutalityTier, Int);
        this.timedDoor = cast((_props : Dynamic).timedDoor, Float);
        this.perfectKillsDoor = cast((_props : Dynamic).perfectKillsDoor, Float);
        var timedBlueprint2: Dynamic = (_props : Dynamic).timedBlueprint;
        if (timedBlueprint2 == null) {
            var5 = null;
        } else {
            var5 = Std.string(timedBlueprint2);
        }
        this.timedBlueprint = var5;
        if ((_props : Dynamic).timedGoldMul == null) {
            var12 = 1.0;
        } else {
            var12 = cast((_props : Dynamic).timedGoldMul, Float);
        }
        this.timedGoldMul = var12;
        this.timedScrolls = cast((_props : Dynamic).timedScrolls, Int);
        this.survivalTier = cast((_props : Dynamic).survivalTier, Int);
        this.wind = cast((_props : Dynamic).wind, Float);
        var musicIntro2: Dynamic = (_props : Dynamic).musicIntro;
        if (musicIntro2 == null) {
            var21 = null;
        } else {
            var21 = Std.string(musicIntro2);
        }
        this.musicIntro = var21;
        var musicLoop2: Dynamic = (_props : Dynamic).musicLoop;
        if (musicLoop2 == null) {
            var23 = null;
        } else {
            var23 = Std.string(musicLoop2);
        }
        this.musicLoop = var23;
        this.doorColor = cast((_props : Dynamic).doorColor, Int);
        this.zDoorColor = cast((_props : Dynamic).zDoorColor, Int);
        this.chromaColor = cast((_props : Dynamic).chromaColor, Int);
        this.loadingColor = cast((_props : Dynamic).loadingColor, Int);
        this.loadingDescColor = cast((_props : Dynamic).loadingDescColor, Int);
    }
}
