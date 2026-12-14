// This file has been completely decompiled.
package spine.support.utils;

class SerializationException extends spine.support.error.Error {
    public function new(message: String = "", originalError: Dynamic) {
        if (originalError != null) {
            if (message != "") {
                message = message + " " + Std.string(originalError);
            } else {
                message = "" + Std.string(originalError);
            }
        }
        super(message);
        this.name = "SerializationException";
    }
}
