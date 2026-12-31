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
        this.brutalityTier = cast((_props : Dynamic).brutalityTier, Int);
        this.timedDoor = cast((_props : Dynamic).timedDoor, Float);
        this.perfectKillsDoor = cast((_props : Dynamic).perfectKillsDoor, Float);
        var timedBlueprint: Dynamic = (_props : Dynamic).timedBlueprint;
        var timedBlueprint3: String = (timedBlueprint == null ? null : Std.string(timedBlueprint));
        this.timedBlueprint = timedBlueprint3;
        var timedGoldMul: Float = ((_props : Dynamic).timedGoldMul == null ? 1.0 : cast((_props : Dynamic).timedGoldMul, Float));
        this.timedGoldMul = timedGoldMul;
        this.timedScrolls = cast((_props : Dynamic).timedScrolls, Int);
        this.survivalTier = cast((_props : Dynamic).survivalTier, Int);
        this.wind = cast((_props : Dynamic).wind, Float);
        var musicIntro: Dynamic = (_props : Dynamic).musicIntro;
        var musicIntro3: String = (musicIntro == null ? null : Std.string(musicIntro));
        this.musicIntro = musicIntro3;
        var musicLoop: Dynamic = (_props : Dynamic).musicLoop;
        var musicLoop3: String = (musicLoop == null ? null : Std.string(musicLoop));
        this.musicLoop = musicLoop3;
        this.doorColor = cast((_props : Dynamic).doorColor, Int);
        this.zDoorColor = cast((_props : Dynamic).zDoorColor, Int);
        this.chromaColor = cast((_props : Dynamic).chromaColor, Int);
        this.loadingColor = cast((_props : Dynamic).loadingColor, Int);
        this.loadingDescColor = cast((_props : Dynamic).loadingDescColor, Int);
    }
}
