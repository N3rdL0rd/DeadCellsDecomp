package format.png;

import format.png.Color as Pkg_format_png_Color;

enum Chunk {
    CEnd;
    CHeader(arg0: { var colbits: Int; var color: Pkg_format_png_Color; var height: Int; var interlaced: Bool; var width: Int; });
    CData(arg0: haxe.io.Bytes);
    CPalette(arg0: haxe.io.Bytes);
    CUnknown(arg0: String, arg1: haxe.io.Bytes);
}
