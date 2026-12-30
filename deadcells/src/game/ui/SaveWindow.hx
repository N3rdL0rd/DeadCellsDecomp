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
            var var7: Int = 281018368 | (si.index & 4194303);
            var duration = 1.0;
            var var15: Void -> Void = function():Void {
                inter.onMove = (this_) -> {
                    var indexOf2: Int = save.saves.indexOf(this, null);
                    save.select(indexOf2);
                    return;
                };
                inter.onClick = (this_) -> {
                    var indexOf2: Int = save.saves.indexOf(this, null);
                    save.select(indexOf2);
                    save.onValidate();
                    return;
                };
            };
            duration = Math.ffloor(duration * 1000.0) / 1000.0;
            var var18: CdInst = saveCd._getCdObject(var7);
            if (var18 == null || !(duration < var18.frames) || !(false:Bool)) {
                if (duration <= 0.0) {
                    if (var18 != null) {
                        saveCd.cdList.remove(var18);
                        var18.frames = 0.0;
                        var18.cb = null;
                        saveCd.fastCheck.remove(var18.k);
                    }
                } else {
                    saveCd.fastCheck.set(var7, true);
                    if (var18 != null) {
                        var18.frames = duration;
                    } else {
                        saveCd.cdList.push(new CdInst(var7, duration));
                    }
                }
                if (var15 != null) {
                    if (duration <= 0.0) {
                        inter.onMove = (this_) -> {
                            var indexOf2: Int = save.saves.indexOf(this, null);
                            save.select(indexOf2);
                            return;
                        };
                        inter.onClick = (this_) -> {
                            var indexOf2: Int = save.saves.indexOf(this, null);
                            save.select(indexOf2);
                            save.onValidate();
                            return;
                        };
                    } else {
                        var var125: CdInst = saveCd._getCdObject(var7);
                        if (var125 == null) {
                            throw 'cannot bind onComplete($var7): cooldown $var7 isn\'t running';
                        }
                        var125.cb = var15;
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
                var var146: Null<Int> = 0;
                var var43: Null<Float> = cast 1;
                var var44: Null<Float> = cast 1;
                var zzSmooth0: Null<Bool> = null;
                if (var44 == null) {
                    var44 = 0.0;
                }
                if (var43 == null) {
                    var43 = 0.0;
                }
                if (var146 == null) {
                    var146 = 0;
                }
                var gbBot: HSprite = new HSprite(Assets.ui, "gradientBot", var146);
                super.addChild(gbBot);
                var gbBotPivot: SpritePivot = gbBot.pivot;
                gbBotPivot.centerFactorX = cast(var43, Float);
                gbBotPivot.centerFactorY = cast(var44, Float);
                gbBotPivot.usingFactor = true;
                gbBotPivot.isUndefined = false;
                if (zzSmooth0 != null) {
                    gbBot.smooth = zzSmooth0;
                }
                gbBot.fitToBox(wid - pixel(1.0), (pixel(56.0) : Float), true);
                gbBot.alpha = 0.15;
                {
                    var gbBotColor: h3d.Vector = gbBot.color;
                    var var168: Null<Float> = 1.0;
                    if (var168 == null) {
                        var168 = 1.0;
                    }
                    var var13: Int = Std.int(cast(var168, Float) * 255.0) << 24 | 2075850;
                    gbBotColor.x = (var13 >> 16 & 255) / 255.0;
                    gbBotColor.y = (var13 >> 8 & 255) / 255.0;
                    gbBotColor.z = (var13 & 255) / 255.0;
                    gbBotColor.w = (var13 >>> 24) / 255.0;
                }
                var var186: Float = wid - pixel(1.0);
                var botY:Float = hei - pixel(1.0);
                gbBot.posChanged = true;
                gbBot.x = var186;
                gbBot.posChanged = true;
                gbBot.y = botY;
            }
            {
                var var191: Null<Int> = 0;
                var var193: Null<Float> = cast 1;
                var var195: Null<Float> = cast 1;
                var zzSmooth1: Null<Bool> = null;
                if (var195 == null) {
                    var195 = 0.0;
                }
                if (var193 == null) {
                    var193 = 0.0;
                }
                if (var191 == null) {
                    var191 = 0;
                }
                var gbTop: HSprite = new HSprite(Assets.ui, "gradientBot", var191);
                super.addChild(gbTop);
                var gbTopPivot: SpritePivot = gbTop.pivot;
                gbTopPivot.centerFactorX = cast(var193, Float);
                gbTopPivot.centerFactorY = cast(var195, Float);
                gbTopPivot.usingFactor = true;
                gbTopPivot.isUndefined = false;
                if (zzSmooth1 != null) {
                    gbTop.smooth = zzSmooth1;
                }
                gbTop.fitToBox(wid - pixel(1.0), (pixel(56.0) : Float), true);
                gbTop.posChanged = true;
                gbTop.scaleX *= -1.0;
                gbTop.posChanged = true;
                gbTop.scaleY *= -1.0;
                gbTop.alpha = 0.15;
                {
                    var gbTopColor: h3d.Vector = gbTop.color;
                    var var228: Null<Float> = 1.0;
                    if (var228 == null) {
                        var228 = 1.0;
                    }
                    var var14 = Std.int(cast(var228, Float) * 255.0) << 24 | 2075850;
                    gbTopColor.x = (var14 >> 16 & 255) / 255.0;
                    gbTopColor.y = (var14 >> 8 & 255) / 255.0;
                    gbTopColor.z = (var14 & 255) / 255.0;
                    gbTopColor.w = (var14 >>> 24) / 255.0;
                }
                var var246: Float = pixel(1.0);
                var topY: Float = pixel(1.0);
                gbTop.posChanged = true;
                gbTop.x = var246;
                gbTop.posChanged = true;
                gbTop.y = topY;
            }
            {
                var var251: Null<Int> = 0;
                var var253: Null<Float> = cast 1;
                var var255: Null<Float> = cast 1;
                var zzSmooth2: Null<Bool> = null;
                if (var255 == null) {
                    var255 = 0.0;
                }
                if (var253 == null) {
                    var253 = 0.0;
                }
                if (var251 == null) {
                    var251 = 0;
                }
                var logo: HSprite = new HSprite(Assets.ui, "logoDeadCellsSmall", var251);
                super.addChild(logo);
                var logoPivot: SpritePivot = logo.pivot;
                logoPivot.centerFactorX = cast(var253, Float);
                logoPivot.centerFactorY = cast(var255, Float);
                logoPivot.usingFactor = true;
                logoPivot.isUndefined = false;
                if (zzSmooth2 != null) {
                    logo.smooth = zzSmooth2;
                }
                logo.posChanged = true;
                logo.scaleX = pixelScale;
                logo.posChanged = true;
                logo.scaleY = pixelScale;
                logo.posChanged = true;
                logo.x = wid;
                logo.posChanged = true;
                logo.y = hei;
            }
        }
        var var277: String = (isCurSlot ? GetText.inlineL113(Lang.t, "0::index:: (actif)", { _index: si.index + 1 }) : GetText.inlineL113(Lang.t, "0::index::", { _index: si.index + 1 }));
        var tSlot: Text = Assets.makeText(var277, null, true, this);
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
        tSlot.set_textAlign(h2d.Align.Center);
        var var55: Float = pixel(3.0);
        tSlot.posChanged = true;
        tSlot.y = var55;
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
            var var62: Int = wid - pixel(6.0);
            var var81: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var lineFrameData: FrameData = line.frameData;
                line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
                line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
                var realX2: Float = lineFrameData.realX;
                var realY2: Float = lineFrameData.realY;
                var realWid2: Float = lineFrameData.realWid;
                var realHei2: Float = lineFrameData.realHei;
                var81 = new h2d.col.IPoint();
                var rpPivot = line.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    var81.x = -Std.int(line.pivot.coordX + realX2);
                    var81.y = -Std.int(line.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = line.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        var81.x = -Std.int(realWid2 * line.pivot.centerFactorX + realX2);
                        var81.y = -Std.int(realHei2 * line.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = line.rawTile.width;
                var rawTileHeight: Float = line.rawTile.height;
                var81 = new h2d.col.IPoint();
                var rpPivot3 = line.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    var81.x = -Std.int(line.pivot.coordX);
                    var81.y = -Std.int(line.pivot.coordY);
                } else {
                    var rpPivot4 = line.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        var81.x = -Std.int(rawTileWidth * line.pivot.centerFactorX);
                        var81.y = -Std.int(rawTileHeight * line.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = var81.x;
            line.rawTile.dy = var81.y;
            line.posChanged = true;
            line.scaleX = var62 / line.rawTile.width;
        }
        line.posChanged = true;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var var405: Float = pixel(3.0);
        var var414: Float = tSlot.y + Std.int(tSlot.get_textHeight() * tSlot.scaleY) + pixel(3.0);
        line.posChanged = true;
        line.x = var405;
        line.posChanged = true;
        line.y = var414;
        var tEmpty: Text;
        if (!si.exists) {
            tEmpty = Assets.makeText(GetText.inlineL113(Lang.t, "Vide", null), null, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Align.Center);
            var var434: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.posChanged = true;
            tEmpty.x = 0.0;
            tEmpty.posChanged = true;
            tEmpty.y = var434;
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
            tEmpty.set_textAlign(h2d.Align.Center);
            var var468: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.posChanged = true;
            tEmpty.x = 0.0;
            tEmpty.posChanged = true;
            tEmpty.y = var468;
            return;
        }
        if (!si.usable || si.user == null) {
            tEmpty = Assets.makeText(GetText.inlineL113(Lang.t, "Sauvegarde incompatible avec la version actuelle du jeu", null), null, true, this);
            tEmpty.maxWidthWanted = wid;
            tEmpty.onResize();
            tEmpty.set_textAlign(h2d.Align.Center);
            var var489: Float = (hei - Std.int(tEmpty.get_textHeight() * tEmpty.scaleY)) * 0.5;
            tEmpty.posChanged = true;
            tEmpty.x = 0.0;
            tEmpty.posChanged = true;
            tEmpty.y = var489;
            return;
        }
        var strDate = (si.lastChange == null ? Lang.t.untranslated("") : GetText.inlineL113(Lang.t, "::d::/::m::/::y:: ::hour::", { _d: DateTools.format(si.lastChange, "%d"), _m: DateTools.format(si.lastChange, "%m"), _y: DateTools.format(si.lastChange, "%y"), _hour: DateTools.format(si.lastChange, "%H:%M") }));
        var tTime: Text = Assets.makeText((GetText.inlineL113(Lang.t, "Dernière partie :", null) : LocaleString).add(Lang.t.untranslated("\n" + strDate)), null, true, this);
        tTime.maxWidthWanted = wid;
        tTime.onResize();
        tTime.set_textAlign(h2d.Align.Center);
        var var531: Float = line.y + pixel(3.0);
        tTime.posChanged = true;
        tTime.x = 0.0;
        tTime.posChanged = true;
        tTime.y = var531;
        var tRun: Text = Assets.makeText((GetText.inlineL113(Lang.t, "Nombre de runs :", null) : LocaleString).add(Lang.t.untranslated("\n" + si.user.userStats.runs)), null, true, this);
        tRun.maxWidthWanted = wid;
        tRun.onResize();
        tRun.set_textAlign(h2d.Align.Center);
        var var564: Float = tTime.y + Std.int(tTime.get_textHeight() * tTime.scaleY) + pixel(10.0);
        tRun.posChanged = true;
        tRun.x = 0.0;
        tRun.posChanged = true;
        tRun.y = var564;
        var fBossCell: h2d.Flow = new h2d.Flow(this);
        fBossCell.set_horizontalSpacing(pixel(5.0));
        fBossCell.set_minHeight(pixel(24.0));
        {
            var i1: Int = 0;
            var var76: Int = si.user.br_numGot();
            while (i1 < var76) {
                i1++;
                var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                var get2: Dynamic = dataTruelle.byId.get("BossCell");
                var var97: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = get2;
                var bmp = new h2d.Bitmap(Assets.truelleIcons.sub(var97.tile.x * var97.tile.size, var97.tile.y * var97.tile.size, var97.tile.size, var97.tile.size), fBossCell);
                bmp.posChanged = true;
                bmp.scaleX = pixelScale;
                bmp.posChanged = true;
                bmp.scaleY = pixelScale;
            }
        }
        fBossCell.reflow();
        var var591: Float = wid - fBossCell.get_outerWidth() >> 1;
        var bossY:Float = hei - fBossCell.get_outerHeight() - pixel(3.0);
        fBossCell.posChanged = true;
        fBossCell.x = var591;
        fBossCell.posChanged = true;
        fBossCell.y = bossY;
        var zzSmooth4: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        super.addChild(hSprite);
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite.smooth = zzSmooth4;
        }
        line = hSprite;
        {
            var var76 = wid - pixel(6.0);
            var var628: h2d.col.IPoint;
            if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
                var frameData2: FrameData = hSprite.frameData;
                hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
                hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX3: Float = frameData2.realX;
                var realY3: Float = frameData2.realY;
                var realWid3: Float = frameData2.realWid;
                var realHei3: Float = frameData2.realHei;
                var628 = new h2d.col.IPoint();
                var rpPivot5 = hSprite.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    var628.x = -Std.int(hSprite.pivot.coordX + realX3);
                    var628.y = -Std.int(hSprite.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = hSprite.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        var628.x = -Std.int(realWid3 * hSprite.pivot.centerFactorX + realX3);
                        var628.y = -Std.int(realHei3 * hSprite.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = hSprite.rawTile.width;
                var rawTileHeight2: Float = hSprite.rawTile.height;
                var628 = new h2d.col.IPoint();
                var rpPivot7 = hSprite.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    var628.x = -Std.int(hSprite.pivot.coordX);
                    var628.y = -Std.int(hSprite.pivot.coordY);
                } else {
                    var rpPivot8 = hSprite.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        var628.x = -Std.int(rawTileWidth2 * hSprite.pivot.centerFactorX);
                        var628.y = -Std.int(rawTileHeight2 * hSprite.pivot.centerFactorY);
                    }
                }
            }
            line.rawTile.dx = var628.x;
            line.rawTile.dy = var628.y;
            line.posChanged = true;
            line.scaleX = var76 / line.rawTile.width;
        }
        line.posChanged = true;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var var704: Float = pixel(3.0);
        var var708: Float = fBossCell.y - pixel(4.0);
        line.posChanged = true;
        line.x = var704;
        line.posChanged = true;
        line.y = var708;
        var fMetaKey: h2d.Flow = new h2d.Flow(this);
        fMetaKey.set_maxWidth(wid - pixel(5.0) * 2);
        fMetaKey.set_multiline(true);
        fMetaKey.set_horizontalSpacing(pixel(5.0));
        fMetaKey.set_minHeight(pixel(24.0));
        for (i in si.user.itemMeta.getAllMetaKeys()) {
            var bmp1: Icon = Icon.createItemIcon(i, fMetaKey);
            bmp1.posChanged = true;
            bmp1.scaleX = pixelScale;
            bmp1.posChanged = true;
            bmp1.scaleY = pixelScale;
        }
        fMetaKey.reflow();
        var var732: Float = wid - fMetaKey.get_outerWidth() >> 1;
        var var738: Float = line.y - fMetaKey.get_outerHeight() - pixel(3.0);
        fMetaKey.posChanged = true;
        fMetaKey.x = var732;
        fMetaKey.posChanged = true;
        fMetaKey.y = var738;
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
        var var754: Int = wid - pixel(6.0);
        var var774: h2d.col.IPoint;
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData2: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData2.x, lineFrameData2.y);
            line.rawTile.setSize(lineFrameData2.wid, lineFrameData2.hei);
            var realX4: Float = lineFrameData2.realX;
            var realY4: Float = lineFrameData2.realY;
            var realWid4: Float = lineFrameData2.realWid;
            var realHei4: Float = lineFrameData2.realHei;
            var774 = new h2d.col.IPoint();
            var rpPivot9 = line.pivot;
            if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                var774.x = -Std.int(line.pivot.coordX + realX4);
                var774.y = -Std.int(line.pivot.coordY + realY4);
            } else {
                var rpPivot10 = line.pivot;
                if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                    var774.x = -Std.int(realWid4 * line.pivot.centerFactorX + realX4);
                    var774.y = -Std.int(realHei4 * line.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = line.rawTile.width;
            var rawTileHeight3: Float = line.rawTile.height;
            var774 = new h2d.col.IPoint();
            var rpPivot11 = line.pivot;
            if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                var774.x = -Std.int(line.pivot.coordX);
                var774.y = -Std.int(line.pivot.coordY);
            } else {
                var rpPivot12 = line.pivot;
                if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                    var774.x = -Std.int(rawTileWidth3 * line.pivot.centerFactorX);
                    var774.y = -Std.int(rawTileHeight3 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = var774.x;
        line.rawTile.dy = var774.y;
        line.posChanged = true;
        line.scaleX = var754 / line.rawTile.width;
        line.posChanged = true;
        line.scaleY = pixelScale;
        line.alpha = 0.2;
        var var851: Float = pixel(3.0);
        var var856: Float = fMetaKey.y - pixel(4.0);
        line.posChanged = true;
        line.x = var851;
        line.posChanged = true;
        line.y = var856;
        var fMeta: h2d.Flow = new h2d.Flow(this);
        fMeta.set_maxWidth(wid - pixel(5.0) * 2);
        fMeta.set_multiline(true);
        fMeta.set_horizontalSpacing(fMeta.set_verticalSpacing(pixel(5.0)));
        if (si.user.itemMeta.getHealingsCount() > 0) {
            var healingsCount: Int = si.user.itemMeta.getHealingsCount();
            var var879: String = switch (healingsCount) {
                case 1: "Flask1";
                case 2: "Flask2";
                case 3: "Flask3";
                default: "Flask4";
            }
            var createItemIcon2: Icon = Icon.createItemIcon(var879, fMeta);
            createItemIcon2.posChanged = true;
            createItemIcon2.scaleX = pixelScale;
            createItemIcon2.posChanged = true;
            createItemIcon2.scaleY = pixelScale;
        }
        if (si.user.itemMeta.getMetaMoneyCount() > 0) {
            var metaMoneyCount: Int = si.user.itemMeta.getMetaMoneyCount();
            var var889: String = switch (metaMoneyCount) {
                case 1: "Money1";
                case 2: "Money2";
                case 3: "Money3";
                case 4: "Money4";
                default: "Money5";
            }
            var createItemIcon3: Icon = Icon.createItemIcon(var889, fMeta);
            createItemIcon3.posChanged = true;
            createItemIcon3.scaleX = pixelScale;
            createItemIcon3.posChanged = true;
            createItemIcon3.scaleY = pixelScale;
        }
        if (si.user.itemMeta.getRecycleCount() > 0) {
            var createItemIcon4: Icon = Icon.createItemIcon((si.user.itemMeta.getRecycleCount() == 1 ? "Recycling1" : "Recycling2"), fMeta);
            createItemIcon4.posChanged = true;
            createItemIcon4.scaleX = pixelScale;
            createItemIcon4.posChanged = true;
            createItemIcon4.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomCC")) {
            var createItemIcon5: Icon = Icon.createItemIcon("RandomCC", fMeta);
            createItemIcon5.posChanged = true;
            createItemIcon5.scaleX = pixelScale;
            createItemIcon5.posChanged = true;
            createItemIcon5.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomBow")) {
            var createItemIcon6: Icon = Icon.createItemIcon("RandomBow", fMeta);
            createItemIcon6.posChanged = true;
            createItemIcon6.scaleX = pixelScale;
            createItemIcon6.posChanged = true;
            createItemIcon6.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("RandomShield")) {
            var createItemIcon7: Icon = Icon.createItemIcon("RandomShield", fMeta);
            createItemIcon7.posChanged = true;
            createItemIcon7.scaleX = pixelScale;
            createItemIcon7.posChanged = true;
            createItemIcon7.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("ShopRerolls")) {
            var createItemIcon8: Icon = Icon.createItemIcon("ShopRerolls", fMeta);
            createItemIcon8.posChanged = true;
            createItemIcon8.scaleX = pixelScale;
            createItemIcon8.posChanged = true;
            createItemIcon8.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("ShopCategories")) {
            var createItemIcon9: Icon = Icon.createItemIcon("ShopCategories", fMeta);
            createItemIcon9.posChanged = true;
            createItemIcon9.scaleX = pixelScale;
            createItemIcon9.posChanged = true;
            createItemIcon9.scaleY = pixelScale;
        }
        if (si.user.itemMeta.hasUnlockedItem("PokebombUnlock")) {
            var createItemIcon10: Icon = Icon.createItemIcon("PokebombUnlock", fMeta);
            createItemIcon10.posChanged = true;
            createItemIcon10.scaleX = pixelScale;
            createItemIcon10.posChanged = true;
            createItemIcon10.scaleY = pixelScale;
        }
        fMeta.reflow();
        var var957: Float = wid - fMeta.get_outerWidth() >> 1;
        var var965: Float = line.y - pixel(3.0) - fMeta.get_outerHeight();
        fMeta.posChanged = true;
        fMeta.x = var957;
        fMeta.posChanged = true;
        fMeta.y = var965;
    }

    public static function __anon_37516(save: __ClosureCtx_24281): Void {
        (switch (save) { case __ClosureCtx_24281.Ctx(_, __param, _): __param; }).onMove = function(inter: hxd.Event) {
        var indexOf2: Int = (switch (save) { case __ClosureCtx_24281.Ctx(__param, _, _): __param; }).saves.indexOf((switch (save) { case __ClosureCtx_24281.Ctx(_, _, __param): __param; }), null);
        (switch (save) { case __ClosureCtx_24281.Ctx(__param, _, _): __param; }).select(indexOf2);
    };
        (switch (save) { case __ClosureCtx_24281.Ctx(_, __param, _): __param; }).onClick = function(inter: hxd.Event) {
        var indexOf2: Int = (switch (save) { case __ClosureCtx_24281.Ctx(__param, _, _): __param; }).saves.indexOf((switch (save) { case __ClosureCtx_24281.Ctx(_, _, __param): __param; }), null);
        (switch (save) { case __ClosureCtx_24281.Ctx(__param, _, _): __param; }).select(indexOf2);
        (switch (save) { case __ClosureCtx_24281.Ctx(__param, _, _): __param; }).onValidate();
    };
    }
}
