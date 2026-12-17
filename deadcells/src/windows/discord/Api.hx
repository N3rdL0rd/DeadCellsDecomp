package discord;

class Api {
    public static function init(discordAppID: String, steamAppID: String): Void {
        WindowsNative.discordInit(@:privateAccess discordAppID.toUtf8(), @:privateAccess steamAppID.toUtf8());
    }
}
