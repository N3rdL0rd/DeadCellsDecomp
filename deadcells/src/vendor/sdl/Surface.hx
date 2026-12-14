package sdl;

abstract Surface(Dynamic) from Dynamic to Dynamic {
    public static function fromBGRA(pixels: hl.Bytes, width: Int, height: Int): hl.Abstract<"sdl_surface"> {
        return Native.n31161_surface_from(pixels, width, height, 32, width * 4, 16711680, 65280, 255, -16777216);
    }
}
