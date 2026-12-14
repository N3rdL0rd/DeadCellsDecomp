package format.gif;

import format.gif.Block as Pkg_format_gif_Block;
import format.gif.DisposalMethod as Pkg_format_gif_DisposalMethod;
import format.gif.Version as Pkg_format_gif_Version;

class Tools {
    public static function extractFullBGRA(data: { var blocks: haxe.ds.List<Dynamic>; var globalColorTable: haxe.io.Bytes; var logicalScreenDescriptor: { var backgroundColorIndex: Int; var colorResolution: Int; var globalColorTableSize: Int; var hasGlobalColorTable: Bool; var height: Int; var pixelAspectRatio: Float; var sorted: Bool; var width: Int; }; var version: Pkg_format_gif_Version; }, frameIndex: Int): haxe.io.Bytes {
        var ct: haxe.io.Bytes;
        var transparentIndex: Int;
        var disposalMethod: Pkg_format_gif_DisposalMethod;
        var pixelsLength: Int;
        var i: Int;
        var index: Int;
        var pixelsLength2: Int;
        var gce: { var delay: Int; var disposalMethod: Pkg_format_gif_DisposalMethod; var hasTransparentColor: Bool; var transparentIndex: Int; var userInput: Bool; } = null;
        var frameCaret: Int = 0;
        var bytes: haxe.io.Bytes = haxe.io.Bytes.alloc(data.logicalScreenDescriptor.width * data.logicalScreenDescriptor.height * 4);
        var var9 = (@:privateAccess data.blocks.h);
        while (var9 != null) {
            var item2: Dynamic = var9.item;
            var block: Pkg_format_gif_Block = var9.item;
            var next2 = var9.next;
            var9 = var9.next;
            switch (block) {
                case BFrame(frame):
                    if (frame.localColorTable) {
                        ct = frame.colorTable;
                    } else {
                        ct = data.globalColorTable;
                    }
                    if (ct == null) {
                        throw "Frame does not have a color table!";
                    }
                    if (gce != null && gce.hasTransparentColor) {
                        transparentIndex = gce.transparentIndex * 3;
                    } else {
                        transparentIndex = -1;
                    }
                    var pixels: haxe.io.Bytes = frame.pixels;
                    var x: Int = 0;
                    var frameY: Int = frame.y;
                    var var40: Int = frame.y * data.logicalScreenDescriptor.width;
                    var frameX: Int = frame.x;
                    var writeCaret: Int = (var40 + frame.x) * 4;
                    var logicalScreenDescriptorWidth: Int = data.logicalScreenDescriptor.width;
                    var frameWidth: Int = frame.width;
                    var lineSkip: Int = (logicalScreenDescriptorWidth - frame.width) * 4 + 4;
                    if (frameCaret != frameIndex && gce != null) {
                        disposalMethod = gce.disposalMethod;
                    } else {
                        disposalMethod = Pkg_format_gif_DisposalMethod.NO_ACTION;
                    }
                    switch (disposalMethod) {
                        case FILL_BACKGROUND:
                            i = 0;
                            pixelsLength2 = pixels.length;
                            while (i < pixelsLength2) {
                                i++;
                                bytes.set(writeCaret, 0);
                                bytes.set(writeCaret + 1, 0);
                                bytes.set(writeCaret + 2, 0);
                                bytes.set(writeCaret + 3, 0);
                                x++;
                                if (x == frame.width) {
                                    x = 0;
                                    writeCaret += lineSkip;
                                } else {
                                    writeCaret += 4;
                                }
                            }
                        case RENDER_PREVIOUS:
                        default:
                            pixelsLength = pixels.length;
                            for (i in 0...pixelsLength) {
                                index = pixels.get(i) * 3;
                                if (transparentIndex != index) {
                                    bytes.set(writeCaret, ct.get(index + 2));
                                    bytes.set(writeCaret + 1, ct.get(index + 1));
                                    bytes.set(writeCaret + 2, ct.get(index));
                                    bytes.set(writeCaret + 3, 255);
                                }
                                x++;
                                if (x == frame.width) {
                                    x = 0;
                                    writeCaret += lineSkip;
                                } else {
                                    writeCaret += 4;
                                }
                            }
                    }
                    if (frameCaret == frameIndex) {
                        return bytes;
                    }
                    frameCaret++;
                    gce = null;
                case BExtension(ext):
                    switch (ext) {
                        case EGraphicControl(g):
                            gce = g;
                        default:
                            continue;
                    }
                default:
            }
        }
        return bytes;
    }
}
