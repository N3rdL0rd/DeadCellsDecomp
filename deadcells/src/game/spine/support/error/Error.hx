// This file has been completely decompiled.
package spine.support.error;

class Error {
    public var errorID: Int;
    public var message: String;
    public var name: String;

    public function new(message: String = "", id: Int = 0) {
        this.message = message;
        this.errorID = id;
        this.name = "Error";
    }

    public function toString(): String {
        if (this.message != null) {
            return this.message;
        }
        return "Error";
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
