// This file has been completely decompiled.
enum LaunchMode {
    LoadSave;
    NewGame(arg0: Bool, arg1: Bool);
    NewScoringGame;
    NewTrainingGame(arg0: Bool);
    NewBossRushGame(arg0: Bool, arg1: tool.bossRush.BossRushModeLength, arg2: tool.bossRush.BossRushModeDifficulty, arg3: Array<{ var bossData: Rows.BossRushBossesRow; var state: Int; var tier: Int; }>);
    Debug(arg0: Bool, arg1: Bool, arg2: Bool);
}
