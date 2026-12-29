// This file has been completely decompiled.
enum LaunchMode {
    LoadSave;
    NewGame(arg0: Bool, arg1: Bool);
    NewScoringGame;
    NewTrainingGame(arg0: Bool);
    NewBossRushGame(arg0: Bool, arg1: tool.bossRush.BossRushModeLength, arg2: tool.bossRush.BossRushModeDifficulty, arg3: Array<{ var bossData: { var boss: String; var level: String; var props: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }; }; var state: Int; var tier: Int; }>);
    Debug(arg0: Bool, arg1: Bool, arg2: Bool);
}
