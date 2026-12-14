package sdl;

abstract Cursor(hl.Abstract<"sdl_cursor">) from hl.Abstract<"sdl_cursor"> to hl.Abstract<"sdl_cursor"> {
    public function set(): Void {
        Native.n31157_set_cursor(this);
    }
}
