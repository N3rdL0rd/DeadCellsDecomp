// This file has been completely decompiled.
package achievements;

import achievements.EAchievement;
import achievements.IAchievementManager;
import steam.Api;

class SteamAchievementManager implements IAchievementManager {
    public var isApiAvailable: Bool;
    public var idByAchievement: haxe.ds.EnumValueMap<Dynamic,String>;

    public function new() {
        this.isApiAvailable = false;
        this.idByAchievement = new haxe.ds.EnumValueMap<Dynamic,String>();
        Api.whenAchievementStored = SteamAchievementManager.onAchievementStored;
    }

    public static function onAchievementStored(id: String): Void {
        tool.log.LogUtils.logInformation("Achievement stored: " + id, cast { fileName: "src/achievements/SteamAchievementManager.hx", lineNumber: 59, className: "achievements.SteamAchievementManager", methodName: "onAchievementStored" });
    }

    public function shouldDisplayInGameNotification(): Bool {
        return true;
    }

    public function init(achievementsMapping: haxe.ds.EnumValueMap<Dynamic,Dynamic>): Void {
        this.isApiAvailable = Api.isUserLoggedIn();
        this.idByAchievement = cast achievementsMapping;
    }

    public function getConfigResourceName(): String {
        return null;
    }

    public function isUnlocked(achievement: EAchievement): Bool {
        if (this.isApiAvailable) {
            var id: String = this.idByAchievement.get(achievement);
            if (id != null) {
                return Api.getAchievement(id);
            }
            return false;
        }
        return Main.ME.user != null && Main.ME.user.localAchievements.indexOf(achievement, null) != -1;
    }

    public function unlock(achievement: EAchievement): Void {
        if (this.isApiAvailable) {
            var id: String = this.idByAchievement.get(achievement);
            if (id != null) {
                Api.setAchievement(id);
            }
        } else {
            if (Main.ME.user != null && !this.isUnlocked(achievement)) {
                Main.ME.user.localAchievements.push(achievement);
            }
        }
    }
}
