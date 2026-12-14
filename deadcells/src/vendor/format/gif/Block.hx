package format.gif;

import format.gif.Extension as Pkg_format_gif_Extension;

enum Block {
    BFrame(arg0: { var colorTable: haxe.io.Bytes; var height: Int; var interlaced: Bool; var localColorTable: Bool; var localColorTableSize: Int; var pixels: haxe.io.Bytes; var sorted: Bool; var width: Int; var x: Int; var y: Int; });
    BExtension(arg0: Pkg_format_gif_Extension);
    BEOF;
}
