// Natives that only exist in the Windows build (chroma.hdll, discord.hdll).
extern class WindowsNative {
    @:hlNative("chroma", "init")
    public static function chromaInit(): Void;
    @:hlNative("chroma", "release")
    public static function chromaRelease(): Void;
    @:hlNative("chroma", "setHeadsetEffect")
    public static function setHeadsetEffect(arg0: hl.Bytes): Void;
    @:hlNative("chroma", "setKeyboardKeysEffect")
    public static function setKeyboardKeysEffect(arg0: hl.Bytes): Void;
    @:hlNative("chroma", "setKeypadEffect")
    public static function setKeypadEffect(arg0: hl.Bytes): Void;
    @:hlNative("chroma", "setLinkedEffect")
    public static function setLinkedEffect(arg0: hl.Bytes): Void;
    @:hlNative("chroma", "setMouseEffect")
    public static function setMouseEffect(arg0: hl.Bytes): Void;
    @:hlNative("chroma", "setMousepadEffect")
    public static function setMousepadEffect(arg0: hl.Bytes): Void;
    @:hlNative("discord", "init")
    public static function discordInit(arg0: hl.Bytes, arg1: hl.Bytes): Void;
    @:hlNative("discord", "update_largeImageKey")
    public static function discordUpdateLargeImageKey(arg0: hl.Bytes, arg1: Bool): Void;
    @:hlNative("discord", "update_largeImageText")
    public static function discordUpdateLargeImageText(arg0: hl.Bytes, arg1: Bool): Void;
    @:hlNative("discord", "update_smallImageKey")
    public static function discordUpdateSmallImageKey(arg0: hl.Bytes, arg1: Bool): Void;
    @:hlNative("discord", "update_smallImageText")
    public static function discordUpdateSmallImageText(arg0: hl.Bytes, arg1: Bool): Void;
    @:hlNative("discord", "update_state")
    public static function discordUpdateState(arg0: hl.Bytes, arg1: Bool): Void;
}
