// This file has been completely decompiled.
package spine.attachments;

class Attachment {
    public var name: String;

    public function new(name: String) {
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.name = name;
    }

    public function toString(): String {
        return this.name;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
