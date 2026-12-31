// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24281;

class SaveWindow extends h2d.Layers {
    public var si: { @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; };
    public var wid: Int;
    public var hei: Int;

    public function new(save: SaveChoice, wid: Int, hei: Int, si: { @:optional var dlcMask: Null<Int>; var exists: Bool; @:optional var header: { var buildDate: String; var flags: Int; var hsize: Int; var version: String; }; var index: Int; @:optional var lastChange: Date; var loadError: Bool; var usable: Bool; @:optional var user: User; @:optional var versionNumber: Null<Float>; }) {
        super(null);
        this.si = si;
        this.wid = wid;
        this.hei = hei;
        var inter: h2d.Interactive = new h2d.Interactive(wid, hei, null, null);
        super.addChild(inter);
        {
            var saveCd: Cooldown = save.cd;
            var n: Int = 281018368 | (si.index & 4194303);
            var duration = 1.0;
            var cb: Void -> Void = function():Void {
                inter.onMove = (this_) -> {
                    var indexOf: Int = save.saves.indexOf(this, null);
                    save.select(indexOf);
                    return;
                };
                inter.onClick = (this_) -> {
                    var indexOf: Int = save.saves.indexOf(this, null);
                    save.select(indexOf);
                    save.onValidate();
                    return;
                };
            };
            duration = Math.ffloor(duration * 1000.0) / 1000.0;
            var getCdObject: CdInst = saveCd._getCdObject(n);
            if (getCdObject == null || !(duration < getCdObject.frames) || !(false:Bool)) {
                if (duration <= 0.0) {
                    if (getCdObject != null) {
                        saveCd.cdList.remove(getCdObject);
                        getCdObject.frames = 0.0;
                        getCdObject.cb = null;
                        saveCd.fastCheck.remove(getCdObject.k);
                    }
                } else {
                    saveCd.fastCheck.set(n, true);
                    if (getCdObject != null) {
                        getCdObject.frames = duration;
                    } else {
                        saveCd.cdList.push(new CdInst(n, duration));
                    }
                }
                if (cb != null) {
                    if (duration <= 0.0) {
                        inter.onMove = (this_) -> {
                            var indexOf: Int = save.saves.indexOf(this, null);
                            save.select(indexOf);
                            return;
                        };
                        inter.onClick = (this_) -> {
                            var indexOf: Int = save.saves.indexOf(this, null);
                            save.select(indexOf);
                            save.onValidate();
                            return;
                        };
                    } else {
                        var getCdObject2: CdInst = saveCd._getCdObject(n);
                        if (getCdObject2 == null) {
                            throw 'cannot bind onComplete($n): cooldown $n isn\'t running';
                        }
                        getCdObject2.cb = cb;
                    }
                }
            }
        }
        var isCurSlot: Bool = Main.ME.options.curSlot == si.index;
        var pixelScale: Float = save.get_pixelScale();
        var pixel: ((Float) -> Int) = save.pixel;
        var box: UIBox = UIBox.drawBoxMain(wid, hei, 0, 0, 0, null);
        box.alpha = (isCurSlot ? 0.05 : 0.2);
        super.addChild(box);
        var outlineBox: UIBox = UIBox.drawBoxOutline(wid, hei, 0, 0, 1067633, null);
        super.addChild(outlineBox);
        if (isCurSlot) {
            {
                var n2: Null<Int> = 0;
                var centerFactorX: Null<Float> = cast 1;
                var centerFactorY: Null<Float> = cast 1;
                var zzSmooth0: Null<Bool> = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n2 == null) {
                    n2 = 0;
                }
                var gbBot: HSprite = new HSprite(Assets.ui, "gradientBot", n2);
                super.addChild(gbBot);
                var gbBotPivot: SpritePivot = gbBot.pivot;
                gbBotPivot.centerFactorX = cast(centerFactorX, Float);
                gbBotPivot.centerFactorY = cast(centerFactorY, Float);
                gbBotPivot.usingFactor = true;
                gbBotPivot.isUndefined = false;
                if (zzSmooth0 != null) {
                    gbBot.smooth = zzSmooth0;
                }
                gbBot.fitToBox(wid - pixel(1.0), (pixel(56.0) : Float), true);
                gbBot.alpha = 0.15;
                {
                    var gbBotColor: h3d.Vector = gbBot.color;
                    var value2: Null<Float> = 1.0;
                    if (value2 == null) {
                        value2 = 1.0;
                    }
                    var n3: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 2075850;
                    gbBotColor.x = (n3 >> 16 & 255) / 255.0;
                    gbBotColor.y = (n3 >> 8 & 255) / 255.0;
                    gbBotColor.z = (n3 & 255) / 255.0;
                    gbBotColor.w = (n3 >>> 24) / 255.0;
                }
                var x: Float = wid - pixel(1.0);
                var botY:Float = hei - pixel(1.0);
                gbBot.x = x;
                gbBot.y = botY;
            }
            {
                var n4: Null<Int> = 0;
                var centerFactorX2: Null<Float> = cast 1;
                var centerFactorY2: Null<Float> = cast 1;
                var zzSmooth1: Null<Bool> = null;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                if (n4 == null) {
                    n4 = 0;
                }
                var gbTop: HSprite = new HSprite(Assets.ui, "gradientBot", n4);
                super.addChild(gbTop);
                var gbTopPivot: SpritePivot = gbTop.pivot;
                gbTopPivot.centerFactorX = cast(centerFactorX2, Float);
                gbTopPivot.centerFactorY = cast(centerFactorY2, Float);
                gbTopPivot.usingFactor = true;
                gbTopPivot.isUndefined = false;
                if (zzSmooth1 != null) {
                    gbTop.smooth = zzSmooth1;
                }
                gbTop.fitToBox(wid - pixel(1.0), (pixel(56.0) : Float), true);
                gbTop.scaleX *= -1.0;
                gbTop.scaleY *= -1.0;
                gbTop.alpha = 0.15;
                {
                    var gbTopColor: h3d.Vector = gbTop.color;
                    var value3: Null<Float> = 1.0;
                    if (value3 == null) {
                        value3 = 1.0;
                    }
                    var value = Std.int(cast(value3, Float) * 255.0) << 24 | 2075850;
                    gbTopColor.x = (value >> 16 & 255) / 255.0;
                    gbTopColor.y = (value >> 8 & 255) / 255.0;
                    gbTopColor.z = (value & 255) / 255.0;
                    gbTopColor.w = (value >>> 24) / 255.0;
                }
                var pixel2: Float = pixel(1.0);
                var topY: Float = pixel(1.0);
                gbTop.x = pixel2;
                gbTop.y = topY;
            }
            {
                var n5: Null<Int> = 0;
                var centerFactorX3: Null<Float> = cast 1;
                var centerFactorY3: Null<Float> = cast 1;
                var zzSmooth2: Null<Bool> = null;
                if (centerFactorY3 == null) {
                    centerFactorY3 = 0.0;
                }
                if (centerFactorX3 == null) {
                    centerFactorX3 = 0.0;
                }
                if (n5 == null) {
                    n5 = 0;
                }
                var logo: HSprite = new HSprite(Assets.ui, "logoDeadCellsSmall", n5);
                super.addChild(logo);
                var logoPivot: SpritePivot = logo.pivot;
                logoPivot.centerFactorX = cast(centerFactorX3, Float);
                logoPivot.centerFactorY = cast(centerFactorY3, Float);
                logoPivot.usingFactor = true;
                logoPivot.isUndefined = false;
                if (zzSmooth2 != null) {
                    logo.smooth = zzSmooth2;
                }
                logo.scaleX = pixelScale;
                logo.scaleY = pixelScale;
                logo.x = wid;
                logo.y = hei;
            }
        }
        var inlineL113: String = (isCurSlot ? GetText.inlineL113(Lang.t, "0::index:: (actif)", { _index: si.index + 1 }) : GetText.inlineL113(Lang.t, "0::index::", { _index: si.index + 1 }));
        var tSlot: Text = Assets.makeText(inlineL113, null, true, this);
        var text: String;
        if (si != null && si.header != null && si.header.buildDate == tool.Save.DEBUG_MAGIC_BUILD_DATE) {
            var tSlotText: String = tSlot.text;
            var untranslated2: String = Lang.t.untranslated(" - ");
            var langT: GetText = Lang.t;
            tSlot.set_text(tSlotText + (untranslated2 : LocaleString).add(langT.untranslated("\n{Saved with debug build v." + si.versionNumber + " (" + si.header.version.substr(0, 8) + ")@TE}")));
        }
        if (si.versionNumber != null && si.versionNumber != (Main.GAME_VERSION : Float)) {
            var tSlotText2: String = tSlot.text;
            var untranslated3: String = Lang.t.untranslated(" - ");
            var langT2: GetText = Lang.t;
            tSlot.set_text(tSlotText2 + (untranslated3 : LocaleString).add(langT2.untranslated("{Update " + si.versionNumber + "@CC}")));
        }
        tSlot.maxWidthWanted = wid;
        tSlot.onResize();
        tSlot.set_textAlign(h2d.Text.Align.Center);
        var pixel3: Float = pixel(3.0);
        tSlot.y = pixel3;
        var zzSmooth3: Null<Bool> = null;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (zzSmooth3 != null) {
            line.smooth = zzSmooth3;
        }
        {
            var n6: Int = wid - pixel(6.0);
            var iPoint: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var lineFrameData: FrameData = line.frameData;
                line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
                line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
                var realX2: Float = lineFrameData.realX;
                var realY2: Float = lineFrameData.realY;
                var realWid2: Float = lineFrameData.realWid;
                var realHei2: Float = lineFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = line.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(line.pivot.coordX + realX2);
                    iPoint.y = -Std.int(line.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = line.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * line.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * line.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = line.rawTile.width;
                var rawTileHeight: Float = line.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = line.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(line.pivot.coordX);
                    iPoint.y = -Std.int(line.pivot.coordY);
                } else {
                    var rpPivot4 = line.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * line.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * line.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = iPoint.x;
            line.rawTile.dy = iPoint.y;
            line.scaleX = n6 / line.rawTile.width;
        }
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var pixel4: Float = pixel(3.0);
        var y: Float = tSlot.y + Std.int(tSlot.get_textHeight() * tSlot.scaleY) + pixel(3.0);
        line.x = pixel4;
        line.y = y;
        var tEmpty: Text;
        if (!si.exists) {
            tEmpty = Assets.makeText(GetText.inlineL113(Lang.t, "Vide", null), null, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Text.Align.Center);
            var y2: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.x = 0.0;
            tEmpty.y = y2;
            return;
        }
        if (si.loadError) {
            if (si.versionNumber == (cast 20)) {
                text = Lang.t.untranslated("This save was used in the private alpha of \"Fatal Falls\".\n" + "It is incompatible with the current version of the game but will unlock when \"Fatal Falls\" is released.\n" + "We sincerely apologise for the inconvenience.");
            } else {
                text = GetText.inlineL113(Lang.t, "Error while loading this save.", null);
            }
            var color: Int = (si.versionNumber == (cast 20) ? 16776960 : 16711680);
            tEmpty = Assets.makeText(text, color, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Text.Align.Center);
            var y3: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.x = 0.0;
            tEmpty.y = y3;
            return;
        }
        if (!si.usable || si.user == null) {
            tEmpty = Assets.makeText(GetText.inlineL113(Lang.t, "Sauvegarde incompatible avec la version actuelle du jeu", null), null, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Text.Align.Center);
            var y4: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.x = 0.0;
            tEmpty.y = y4;
            return;
        }
        var strDate = (si.lastChange == null ? Lang.t.untranslated("") : GetText.inlineL113(Lang.t, "::d::/::m::/::y:: ::hour::", { _d: DateTools.format(si.lastChange, "%d"), _m: DateTools.format(si.lastChange, "%m"), _y: DateTools.format(si.lastChange, "%y"), _hour: DateTools.format(si.lastChange, "%H:%M") }));
        var tTime: Text = Assets.makeText((GetText.inlineL113(Lang.t, "Dernière partie :", null) : LocaleString).add(Lang.t.untranslated("\n" + strDate)), null, true, this);
        tTime.maxWidthWanted = wid;
        tTime.onResize();
        tTime.set_textAlign(h2d.Text.Align.Center);
        var y5: Float = line.y + pixel(3.0);
        tTime.x = 0.0;
        tTime.y = y5;
        var tRun: Text = Assets.makeText((GetText.inlineL113(Lang.t, "Nombre de runs :", null) : LocaleString).add(Lang.t.untranslated("\n" + si.user.userStats.runs)), null, true, this);
        tRun.maxWidthWanted = wid;
        tRun.onResize();
        tRun.set_textAlign(h2d.Text.Align.Center);
        var y6: Float = tTime.y + Std.int(tTime.get_textHeight() * tTime.scaleY) + pixel(10.0);
        tRun.x = 0.0;
        tRun.y = y6;
        var fBossCell: h2d.Flow = new h2d.Flow(this);
        fBossCell.set_horizontalSpacing(pixel(5.0));
        fBossCell.set_minHeight(pixel(24.0));
        {
            var i1: Int = 0;
            var br_numGot: Int = si.user.br_numGot();
            while (i1 < br_numGot) {
                i1++;
                var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                var get2: Dynamic = dataTruelle.byId.get("BossCell");
                var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = get2;
                var bmp = new h2d.Bitmap(Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size), fBossCell);
                bmp.scaleX = pixelScale;
                bmp.scaleY = pixelScale;
            }
        }
        fBossCell.reflow();
        var x2: Float = wid - fBossCell.get_outerWidth() >> 1;
        var bossY:Float = hei - fBossCell.get_outerHeight() - pixel(3.0);
        fBossCell.x = x2;
        fBossCell.y = bossY;
        var zzSmooth4: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(hSprite);
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite.smooth = zzSmooth4;
        }
        line = hSprite;
        {
            var br_numGot = wid - pixel(6.0);
            var iPoint2: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var frameData: FrameData = hSprite.frameData;
                hSprite.rawTile.setPosition(frameData.x, frameData.y);
                hSprite.rawTile.setSize(frameData.wid, frameData.hei);
                var realX3: Float = frameData.realX;
                var realY3: Float = frameData.realY;
                var realWid3: Float = frameData.realWid;
                var realHei3: Float = frameData.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = hSprite.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(hSprite.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(hSprite.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = hSprite.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * hSprite.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * hSprite.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = hSprite.rawTile.width;
                var rawTileHeight2: Float = hSprite.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = hSprite.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(hSprite.pivot.coordX);
                    iPoint2.y = -Std.int(hSprite.pivot.coordY);
                } else {
                    var rpPivot8 = hSprite.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * hSprite.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * hSprite.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = iPoint2.x;
            line.rawTile.dy = iPoint2.y;
            line.scaleX = br_numGot / line.rawTile.width;
        }
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var pixel5: Float = pixel(3.0);
        var y7: Float = fBossCell.y - pixel(4.0);
        line.x = pixel5;
        line.y = y7;
        var fMetaKey: h2d.Flow = new h2d.Flow(this);
        fMetaKey.set_maxWidth(wid - pixel(5.0) * 2);
        fMetaKey.set_multiline(true);
        fMetaKey.set_horizontalSpacing(pixel(5.0));
        fMetaKey.set_minHeight(pixel(24.0));
        for (i in si.user.itemMeta.getAllMetaKeys()) {
            var bmp1: Icon = Icon.createItemIcon(i, fMetaKey);
            bmp1.scaleX = pixelScale;
            bmp1.scaleY = pixelScale;
        }
        fMetaKey.reflow();
        var x3: Float = wid - fMetaKey.get_outerWidth() >> 1;
        var y8: Float = line.y - fMetaKey.get_outerHeight() - pixel(3.0);
        fMetaKey.x = x3;
        fMetaKey.y = y8;
        var zzSmooth5: Null<Bool> = null;
        line = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(line);
        var linePivot2: SpritePivot = line.pivot;
        linePivot2.centerFactorX = 0.0;
        linePivot2.centerFactorY = 0.0;
        linePivot2.usingFactor = true;
        linePivot2.isUndefined = false;
        if (zzSmooth5 != null) {
            line.smooth = zzSmooth5;
        }
        var n7: Int = wid - pixel(6.0);
        var iPoint3: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData2: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData2.x, lineFrameData2.y);
            line.rawTile.setSize(lineFrameData2.wid, lineFrameData2.hei);
            var realX4: Float = lineFrameData2.realX;
            var realY4: Float = lineFrameData2.realY;
            var realWid4: Float = lineFrameData2.realWid;
            var realHei4: Float = lineFrameData2.realHei;
            iPoint3 = new h2d.col.IPoint();
            var rpPivot9 = line.pivot;
            if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                iPoint3.x = -Std.int(line.pivot.coordX + realX4);
                iPoint3.y = -Std.int(line.pivot.coordY + realY4);
            } else {
                var rpPivot10 = line.pivot;
                if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * line.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * line.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = line.rawTile.width;
            var rawTileHeight3: Float = line.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var rpPivot11 = line.pivot;
            if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                iPoint3.x = -Std.int(line.pivot.coordX);
                iPoint3.y = -Std.int(line.pivot.coordY);
            } else {
                var rpPivot12 = line.pivot;
                if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * line.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = iPoint3.x;
        line.rawTile.dy = iPoint3.y;
        line.scaleX = n7 / line.rawTile.width;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var pixel6: Float = pixel(3.0);
        var y9: Float = fMetaKey.y - pixel(4.0);
        line.x = pixel6;
        line.y = y9;
        var fMeta: h2d.Flow = new h2d.Flow(this);
        fMeta.set_maxWidth(wid - pixel(5.0) * 2);
        fMeta.set_multiline(true);
        fMeta.set_horizontalSpacing(fMeta.set_verticalSpacing(pixel(5.0)));
        if (si.user.itemMeta.getHealingsCount() > 0) {
            var healingsCount: Int = si.user.itemMeta.getHealingsCount();
            var itemIcon: String = switch (healingsCount) {
                case 1: "Flask1";
                case 2: "Flask2";
                case 3: "Flask3";
                default: "Flask4";
            }
            var createItemIcon2: Icon = Icon.createItemIcon(itemIcon, fMeta);
            createItemIcon2.scaleX = pixelScale;
            createItemIcon2.scaleY = pixelScale;
        }
        if (si.user.itemMeta.getMetaMoneyCount() > 0) {
            var metaMoneyCount: Int = si.user.itemMeta.getMetaMoneyCount();
            var itemIcon2: String = switch (metaMoneyCount) {
                case 1: "Money1";
                case 2: "Money2";
                case 3: "Money3";
                case 4: "Money4";
                default: "Money5";
            }
            var createItemIcon3: Icon = Icon.createItemIcon(itemIcon2, fMeta);
            createItemIcon3.scaleX = pixelScale;
            createItemIcon3.scaleY = pixelScale;
        }
        if (si.user.itemMeta.getRecycleCount() > 0) {
            var createItemIcon4: Icon = Icon.createItemIcon((si.user.itemMeta.getRecycleCount() == 1 ? "Recycling1" : "Recycling2"), fMeta);
            createItemIcon4.scaleX = pixelScale;
            createItemIcon4.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomCC")) {
            var createItemIcon5: Icon = Icon.createItemIcon("RandomCC", fMeta);
            createItemIcon5.scaleX = pixelScale;
            createItemIcon5.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomBow")) {
            var createItemIcon6: Icon = Icon.createItemIcon("RandomBow", fMeta);
            createItemIcon6.scaleX = pixelScale;
            createItemIcon6.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomShield")) {
            var createItemIcon7: Icon = Icon.createItemIcon("RandomShield", fMeta);
            createItemIcon7.scaleX = pixelScale;
            createItemIcon7.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("ShopRerolls")) {
            var createItemIcon8: Icon = Icon.createItemIcon("ShopRerolls", fMeta);
            createItemIcon8.scaleX = pixelScale;
            createItemIcon8.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("ShopCategories")) {
            var createItemIcon9: Icon = Icon.createItemIcon("ShopCategories", fMeta);
            createItemIcon9.scaleX = pixelScale;
            createItemIcon9.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("PokebombUnlock")) {
            var createItemIcon10: Icon = Icon.createItemIcon("PokebombUnlock", fMeta);
            createItemIcon10.scaleX = pixelScale;
            createItemIcon10.scaleY = pixelScale;
        }
        fMeta.reflow();
        var x4: Float = wid - fMeta.get_outerWidth() >> 1;
        var y10: Float = line.y - pixel(3.0) - fMeta.get_outerHeight();
        fMeta.x = x4;
        fMeta.y = y10;
    }
}
