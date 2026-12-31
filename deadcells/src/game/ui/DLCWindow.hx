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
        var installMask: Int = 281018368 | (Type.enumIndex(dlcId) & 4194303);
        var rtCd = 1.0;
        var cb: (Void -> Void) = function() {
        inter.onMove = function(e: hxd.Event): Void {
        };
        inter.onClick = function(e: hxd.Event): Void {
        };
    };
        var ffloor: Float = Math.ffloor(rtCd * 1000.0);
        ffloor /= 1000.0;
        var getCdObject: CdInst = screenCd._getCdObject(installMask);
        if (!(getCdObject != null && ffloor < getCdObject.frames && false)) {
            if (ffloor <= 0.0) {
                if (getCdObject != null) {
                    screenCd.cdList.remove(getCdObject);
                    getCdObject.frames = 0.0;
                    getCdObject.cb = null;
                    screenCd.fastCheck.remove(getCdObject.k);
                }
            } else {
                screenCd.fastCheck.set(installMask, true);
                if (getCdObject != null) {
                    getCdObject.frames = ffloor;
                } else {
                    screenCd.cdList.push(new CdInst(installMask, ffloor));
                }
            }
            if (cb != null) {
                if (ffloor <= 0.0) {
                    inter.onMove = function(event: hxd.Event): Void {
                    };
                    inter.onClick = function(event: hxd.Event): Void {
                    };
                } else {
                    var getCdObject2: CdInst;
                    getCdObject2 = screenCd._getCdObject(installMask);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete($installMask): cooldown $installMask isn\'t running';
                    }
                    getCdObject2.cb = cb;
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
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = installMaskCacheDirty;
        }
        switch (dlcId) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        var installedText: String = (installMaskCacheDirty ? ((Lang.t.untranslated("{") : LocaleString).add(GetText.inlineL113(Lang.t, "Installé", null)) : LocaleString).add(Lang.t.untranslated("@AF}")) : ((Lang.t.untranslated("{") : LocaleString).add(dlcInfo.kind) : LocaleString).add(Lang.t.untranslated("@CC}")));
        var tSlot: Text = Assets.makeText(((dlcName : LocaleString).add(Lang.t.untranslated("\n")) : LocaleString).add(installedText), null, true, this);
        tSlot.maxWidthWanted = wid;
        tSlot.onResize();
        tSlot.set_textAlign(h2d.Text.Align.Center);
        var rtY:Float = pixel(3.0);
        tSlot.y = rtY;
        var zzSmooth: Null<Bool> = null;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth != null) {
            line.smooth = zzSmooth;
        }
        {
        var n2: Int = wid - pixel(6.0);
        var ffloor: Float;
        var bmp2: Float;
        var iPoint: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
            line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
            ffloor = lineFrameData.realX;
            bmp2 = lineFrameData.realY;
            var realWid: Float = lineFrameData.realWid;
            var realHei: Float = lineFrameData.realHei;
            iPoint = new h2d.col.IPoint();
            var rtP = line.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                iPoint.x = -Std.int(line.pivot.coordX + ffloor);
                iPoint.y = -Std.int(line.pivot.coordY + bmp2);
            } else {
                var rtP = line.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    iPoint.x = -Std.int(realWid * line.pivot.centerFactorX + ffloor);
                    iPoint.y = -Std.int(realHei * line.pivot.centerFactorY + bmp2);
                }
            }
        } else {
            ffloor = line.rawTile.width;
            bmp2 = line.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var rtP = line.pivot;
            if (!rtP.isUndefined && !rtP.usingFactor) {
                iPoint.x = -Std.int(line.pivot.coordX);
                iPoint.y = -Std.int(line.pivot.coordY);
            } else {
                var rtP = line.pivot;
                if (!rtP.isUndefined && rtP.usingFactor) {
                    iPoint.x = -Std.int(ffloor * line.pivot.centerFactorX);
                    iPoint.y = -Std.int(bmp2 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = iPoint.x;
        line.rawTile.dy = iPoint.y;
        line.scaleX = n2 / line.rawTile.width;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        ffloor = pixel(3.0);
        var y: Float = tSlot.y + Std.int(tSlot.get_textHeight() * tSlot.scaleY) + pixel(3.0);
        line.x = ffloor;
        line.y = y;
        }
        var imageSlot: h2d.Flow = new h2d.Flow(this);
        imageSlot.set_overflow(true);
        imageSlot.set_maxHeight(hei >> 1);
        imageSlot.set_maxWidth(wid - pixel(4.0));
        imageSlot.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        imageSlot.set_padding(pixel(5.0));
        var bmp: h2d.Bitmap = new h2d.Bitmap(Assets.lib.get("atlas/titleScreen.atlas").getTile(dlcInfo.img, 0, 0.0, 0.0, null), imageSlot);
        bmp.alpha = 0.3;
        imageSlot.onAfterReflow = () -> {
        bmp.tile.scaleToSize(imageSlot.get_innerWidth(), imageSlot.get_innerHeight());
        var screenCd: h2d.Bitmap = bmp;
        var cb: Float = screenCd.y + hei / 2.0;
        screenCd.y = cb;
        var bmp2: h2d.Bitmap = bmp;
        var x2: Float = bmp2.x;
        var outerWidth: Int = imageSlot.get_outerWidth();
        var x: Float = x2 + (wid - outerWidth) / 2.0;
        bmp2.x = x;
        return;
    };
        imageSlot.reflow();
        var tDesc: Text = Assets.makeText(dlcInfo.desc, null, false, this);
        var rtMax: Float = wid - pixel(12.0);
        tDesc.maxWidthWanted = rtMax;
        tDesc.onResize();
        tDesc.set_textAlign(h2d.Text.Align.Center);
        var pixel2: Float = pixel(6.0);
        var y2: Float = line.y + pixel(3.0);
        tDesc.x = pixel2;
        tDesc.y = y2;
    }
}
