// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import steam.Api;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class DLCWindow extends h2d.Layers {
    public var dlcId: tool.DLCId;
    public var wid: Int;
    public var hei: Int;

    public function new(screen: UIDlc, wid: Int, hei: Int, dlcId: tool.DLCId) {
        super(null);
        this.dlcId = dlcId;
        this.wid = wid;
        this.hei = hei;
        var inter: h2d.Interactive = new h2d.Interactive(wid, hei, null, null);
        super.addChild(inter);
        {
        var screenCd: Cooldown = screen.cd;
        var var8: Int = 281018368 | (Type.enumIndex(dlcId) & 4194303);
        var rtCd = 1.0;
        var var16: (Void -> Void) = function() {
        inter.onMove = __anon_37689;
        inter.onClick = __anon_37690;
    };
        var var11: Float = Math.ffloor(rtCd * 1000.0);
        var11 /= 1000.0;
        var var18: CdInst = screenCd._getCdObject(var8);
        if (!(var18 != null && var11 < var18.frames && false)) {
            if (var11 <= 0.0) {
                if (var18 != null) {
                    screenCd.cdList.remove(var18);
                    var18.frames = 0.0;
                    var18.cb = null;
                    screenCd.fastCheck.remove(var18.k);
                }
            } else {
                screenCd.fastCheck.set(var8, true);
                if (var18 != null) {
                    var18.frames = var11;
                } else {
                    screenCd.cdList.push(new CdInst(var8, var11));
                }
            }
            if (var16 != null) {
                if (var11 <= 0.0) {
                    inter.onMove = __anon_37691;
                    inter.onClick = __anon_37692;
                } else {
                    var var88: CdInst;
                    var88 = screenCd._getCdObject(var8);
                    if (var88 == null) {
                        throw 'cannot bind onComplete($var8): cooldown $var8 isn\'t running';
                    }
                    var88.cb = var16;
                }
            }
        }
        }
        var box: UIBox = UIBox.drawBoxMain(wid, hei, 0, 0, 0, null);
        box.alpha = 0.05;
        super.addChild(box);
        var outlineBox: UIBox = UIBox.drawBoxOutline(wid, hei, 0, 0, 1067633, null);
        super.addChild(outlineBox);
        var pixel: ((Float) -> Int) = screen.pixel;
        var pixelScale: Float = screen.get_pixelScale();
        var isCurSlot: Bool = true;
        var dlcName: String = tool.DLC.getDLCName(dlcId);
        var dlcInfo: { var desc: String; var img: String; var kind: String; } = tool.DLC.getDLCInfo(dlcId);
        var var39: Bool = tool.DLC.installMaskCacheDirty;
        if (var39) {
            var var8 = 0;
            var var14: Int = 1;
            for (var7 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var7))) {
                    var8 = var8 | var14;
                }
                var14 = var14 << 1;
            }
            tool.DLC.installMask = var8;
            var39 = false;
            tool.DLC.installMaskCacheDirty = var39;
        }
        switch (dlcId) {
            case RiseOfTheGiant:
                var39 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var39 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var39 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var39 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var39 = tool.DLC.installMask & 16 != 0;
        }
        var installedText: String = (var39 ? ((Lang.t.untranslated("{") : LocaleString).add(GetText.inlineL113(Lang.t, "Installé", null)) : LocaleString).add(Lang.t.untranslated("@AF}")) : ((Lang.t.untranslated("{") : LocaleString).add(dlcInfo.kind) : LocaleString).add(Lang.t.untranslated("@CC}")));
        var tSlot: Text = Assets.makeText(((dlcName : LocaleString).add(Lang.t.untranslated("\n")) : LocaleString).add(installedText), null, true, this);
        tSlot.maxWidthWanted = wid;
        tSlot.onResize();
        tSlot.set_textAlign(h2d.Align.Center);
        var rtY:Float = pixel(3.0);
        tSlot.posChanged = true;
        tSlot.y = rtY;
        var zzSmooth0: Null<Bool> = null;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth0 != null) {
            line.smooth = zzSmooth0;
        }
        {
        var var159: Int = wid - pixel(6.0);
        var var11: Float;
        var var17: Float;
        var var64: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
            line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
            var11 = lineFrameData.realX;
            var17 = lineFrameData.realY;
            var realWid2: Float = lineFrameData.realWid;
            var realHei2: Float = lineFrameData.realHei;
            var64 = new h2d.col.IPoint();
            var rtP = line.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                var64.x = -Std.int(line.pivot.coordX + var11);
                var64.y = -Std.int(line.pivot.coordY + var17);
            } else {
                var rtP = line.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    var64.x = -Std.int(realWid2 * line.pivot.centerFactorX + var11);
                    var64.y = -Std.int(realHei2 * line.pivot.centerFactorY + var17);
                }
            }
        } else {
            var11 = line.rawTile.width;
            var17 = line.rawTile.height;
            var64 = new h2d.col.IPoint();
            var rtP = line.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                var64.x = -Std.int(line.pivot.coordX);
                var64.y = -Std.int(line.pivot.coordY);
            } else {
                var rtP = line.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    var64.x = -Std.int(var11 * line.pivot.centerFactorX);
                    var64.y = -Std.int(var17 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = var64.x;
        line.rawTile.dy = var64.y;
        line.posChanged = true;
        line.scaleX = var159 / line.rawTile.width;
        line.posChanged = true;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var11 = pixel(3.0);
        var var215: Float = tSlot.y + Std.int(tSlot.get_textHeight() * tSlot.scaleY) + pixel(3.0);
        line.posChanged = true;
        line.x = var11;
        line.posChanged = true;
        line.y = var215;
        }
        var imageSlot: h2d.Flow = new h2d.Flow(this);
        imageSlot.set_overflow(true);
        imageSlot.set_maxHeight(hei >> 1);
        imageSlot.set_maxWidth(wid - pixel(4.0));
        imageSlot.set_verticalAlign(h2d.FlowAlign.Bottom);
        imageSlot.set_padding(pixel(5.0));
        var bmp: h2d.Bitmap = new h2d.Bitmap(Assets.lib.get("atlas/titleScreen.atlas").getTile(dlcInfo.img, 0, 0.0, 0.0, null), imageSlot);
        bmp.alpha = 0.3;
        imageSlot.onAfterReflow = () -> {
        bmp.tile.scaleToSize(imageSlot.get_innerWidth(), imageSlot.get_innerHeight());
        var screenCd: h2d.Bitmap = bmp;
        var var16: Float = screenCd.y + hei / 2.0;
        screenCd.posChanged = true;
        screenCd.y = var16;
        var var17: h2d.Bitmap = bmp;
        var x2: Float = var17.x;
        var outerWidth: Int = imageSlot.get_outerWidth();
        var var25: Float = x2 + (wid - outerWidth) / 2.0;
        var17.posChanged = true;
        var17.x = var25;
        return;
    };
        imageSlot.reflow();
        var tDesc: Text = Assets.makeText(dlcInfo.desc, null, false, this);
        var rtMax: Float = wid - pixel(12.0);
        tDesc.maxWidthWanted = rtMax;
        tDesc.onResize();
        tDesc.set_textAlign(h2d.Align.Center);
        var var246: Float = pixel(6.0);
        var var251: Float = line.y + pixel(3.0);
        tDesc.posChanged = true;
        tDesc.x = var246;
        tDesc.posChanged = true;
        tDesc.y = var251;
    }

    public static function __anon_37689(e: hxd.Event): Void {
    }

    public static function __anon_37690(e: hxd.Event): Void {
    }

    public static function __anon_37691(var0: hxd.Event): Void {
    }

    public static function __anon_37692(var0: hxd.Event): Void {
    }
}
