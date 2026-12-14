// This file has been completely decompiled.
package spine.support.error;

class IllegalStateException extends spine.support.error.Error {
    public function new(message: String = "") {
        super(message);
        this.name = "IllegalStateException";
    }
}
