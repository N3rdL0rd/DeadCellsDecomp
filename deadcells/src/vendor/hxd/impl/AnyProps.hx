package hxd.impl;

class AnyProps {
    public var props: Dynamic;

    public function set_props(p: Dynamic): Dynamic {
        this.props = p;
        this.refreshProps();
        return p;
    }

    public function getDefaultProps(kind: String): Dynamic {
        return {};
    }

    public function refreshProps(): Void {
    }
}
