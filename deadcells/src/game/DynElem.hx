/**
 * Element type of cdb struct arrays: an object (not Dynamic) as far as HashLink is concerned, so that
 * `Array<DynElem>` is an `hl.types.ArrayObj` like the original rows, while field reads stay dynamic.
 */
class DynObj {
    public function new() {}
}

abstract DynElem(DynObj) from Dynamic to Dynamic {
    @:resolve function get(name: String): Dynamic {
        return Reflect.field(this, name);
    }

    @:op(A == B) @:commutative static inline function eq(a: DynElem, b: Dynamic): Bool {
        return (a : Dynamic) == b;
    }

    @:op(A != B) @:commutative static inline function ne(a: DynElem, b: Dynamic): Bool {
        return (a : Dynamic) != b;
    }
}
