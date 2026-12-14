// This file has been completely decompiled.
package tools.pak;

import libs.GitVersion;

class PakUtils {
    public static function getPakStampHash(): String {
        var hashBytes: haxe.io.Bytes = haxe.io.Bytes.ofString("Dc02&0hQC#G0" + ":" + GitVersion.SHORT_HASH, null);
        return sys.ssl.Digest.make(hashBytes, cast "SHA256").toHex();
    }
}
