package format.gif;

import format.gif.ApplicationExtension as Pkg_format_gif_ApplicationExtension;
import format.gif.DisposalMethod as Pkg_format_gif_DisposalMethod;

enum Extension {
    EGraphicControl(arg0: { var delay: Int; var disposalMethod: Pkg_format_gif_DisposalMethod; var hasTransparentColor: Bool; var transparentIndex: Int; var userInput: Bool; });
    EComment(arg0: String);
    EText(arg0: { var charCellHeight: Int; var charCellWidth: Int; var text: String; var textBackgroundColorIndex: Int; var textForegroundColorIndex: Int; var textGridHeight: Int; var textGridWidth: Int; var textGridX: Int; var textGridY: Int; });
    EApplicationExtension(arg0: Pkg_format_gif_ApplicationExtension);
    EUnknown(arg0: Int, arg1: haxe.io.Bytes);
}
