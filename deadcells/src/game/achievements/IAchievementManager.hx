// This file has been completely decompiled.
package achievements;

import achievements.EAchievement;

interface IAchievementManager {
    function unlock(a0: EAchievement): Void;
    function shouldDisplayInGameNotification(): Bool;
    function isUnlocked(a0: EAchievement): Bool;
    function init(a0: haxe.ds.EnumValueMap<Dynamic,Dynamic>): Void;
    function getConfigResourceName(): String;
}
