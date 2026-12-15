// This file has been completely decompiled.
package ui;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.ImageVerticalAlign;

class Text extends h2d.HtmlText {
    public static var COLORS: haxe.ds.StringMap<Int>;

    public static function onCdbReload(): Void {
        if (Data.gui == null) {
            return;
        }
        if (Text.COLORS == null) {
            Text.COLORS = new haxe.ds.StringMap<Int>();
        }
        Text.COLORS.set("AF", Cdb.getGUIColor("tc_af"));
        Text.COLORS.set("BA", Cdb.getGUIColor("tc_ba"));
        Text.COLORS.set("BL", Cdb.getGUIColor("tc_bl"));
        Text.COLORS.set("CC", Cdb.getGUIColor("tc_cc"));
        Text.COLORS.set("CE", Cdb.getGUIColor("tc_ce"));
        Text.COLORS.set("CL", Cdb.getGUIColor("tc_cl"));
        Text.COLORS.set("CO", Cdb.getGUIColor("tc_co"));
        Text.COLORS.set("EL", Cdb.getGUIColor("tc_el"));
        Text.COLORS.set("FI", Cdb.getGUIColor("tc_fi"));
        Text.COLORS.set("GO", Cdb.getGUIColor("tc_go"));
        Text.COLORS.set("HT", Cdb.getGUIColor("tc_ht"));
        Text.COLORS.set("IC", Cdb.getGUIColor("tc_ic"));
        Text.COLORS.set("LE", Cdb.getGUIColor("tc_le"));
        Text.COLORS.set("LO", Cdb.getGUIColor("tc_lo"));
        Text.COLORS.set("MI", Cdb.getGUIColor("tc_mi"));
        Text.COLORS.set("MO", Cdb.getGUIColor("tc_mo"));
        Text.COLORS.set("PA", Cdb.getGUIColor("tc_pa"));
        Text.COLORS.set("PE", Cdb.getGUIColor("tc_pe"));
        Text.COLORS.set("RA", Cdb.getGUIColor("tc_ra"));
        Text.COLORS.set("RO", Cdb.getGUIColor("tc_ro"));
        Text.COLORS.set("SH", Cdb.getGUIColor("tc_sh"));
        Text.COLORS.set("ST", Cdb.getGUIColor("tc_st"));
        Text.COLORS.set("TE", Cdb.getGUIColor("tc_te"));
        Text.COLORS.set("TO", Cdb.getGUIColor("tc_to"));
        Text.COLORS.set("WE", Cdb.getGUIColor("tc_we"));
        Text.applyTierColors();
    }

    public static function applyTierColors(): Void {
        var var7: Int;
        var var29: Int;
        var var42: Int;
        if (Text.COLORS == null) {
            Text.onCdbReload();
        }
        if (Main.ME.options != null) {
            var var12: haxe.ds.StringMap<Int> = Text.COLORS;
            if (Main.ME.options.doOverrideBrutalityColor) {
                var7 = Main.ME.options.overrideBrutalityColor;
            } else {
                var7 = Cdb.getGUIColor("tc_br");
            }
            var12.set("BR", var7);
            var var20: haxe.ds.StringMap<Int> = Text.COLORS;
            if (Main.ME.options.doOverrideTacticColor) {
                var29 = Main.ME.options.overrideTacticColor;
            } else {
                var29 = Cdb.getGUIColor("tc_ta");
            }
            var20.set("TA", var29);
            var var33: haxe.ds.StringMap<Int> = Text.COLORS;
            if (Main.ME.options.doOverrideSurvivalColor) {
                var42 = Main.ME.options.overrideSurvivalColor;
            } else {
                var42 = Cdb.getGUIColor("tc_su");
            }
            var33.set("SU", var42);
        } else {
            Text.COLORS.set("BR", Cdb.getGUIColor("tc_br"));
            Text.COLORS.set("TA", Cdb.getGUIColor("tc_ta"));
            Text.COLORS.set("SU", Cdb.getGUIColor("tc_su"));
        }
    }

    public static function getTierColor(tier: String): Int {
        if (Text.COLORS == null) {
            Text.onCdbReload();
        }
        var var4: haxe.Constraints.IMap<Dynamic, Dynamic> = Text.COLORS;
        var var5: String = tier;
        switch (tier) {
            case "Brutality":
                var5 = "BR";
            case "Survival":
                var5 = "SU";
            case "Tactic":
                var5 = "TA";
        }
        return cast((cast var4 : haxe.ds.StringMap<Dynamic>).get(var5), Int);
    }
    public static var REG_TAG: EReg = new EReg("\\{(.*?)@([A-Z]{2}|img)\\}", "g");
    public static var REG_IMG: EReg = new EReg("^[A-Za-z0-9_-]+$", "");
    public static var HTML: EReg = new EReg("[<>&]", "");
    public static var LF: String = "\n";

    public var big: Bool;
    public var charset: String;
    public var maxWidthWanted: Float;
    public var isMedieval: Bool;
    public var customScale: Float;
    public var imageVerticalAlign: ImageVerticalAlign;
    public var customFont: { var chars: String; var font: String; };
    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
    public var rawText: String;
    public var highResFont: Bool;
    public var background: HSprite;
    public var canHaveBackground: Bool;

    public function new(p: h2d.Object<Dynamic>, big: Null<Bool> = false, isMedieval: Null<Bool> = false, customScale: Null<Float>, imageVerticalAlign: ImageVerticalAlign, customFont: { var chars: String; var font: String; }) {
        var customScale2: Float = (customScale == null ? 1.0 : customScale);
        if (imageVerticalAlign == null) {
            imageVerticalAlign = ImageVerticalAlign.Bottom;
        }
        this.canHaveBackground = true;
        this.highResFont = false;
        super(null, p);
        this.big = cast(big, Bool);
        this.maxWidthWanted = -1.0;
        this.onResize();
        this.isMedieval = cast(isMedieval, Bool);
        this.customScale = customScale2;
        this.imageVerticalAlign = imageVerticalAlign;
        this.customFont = customFont;
        if (Text.COLORS == null) {
            Text.onCdbReload();
        }
        this.onResize();
        this.loadImage = function(url: String): h2d.Tile {
        var size: Int;
        var var9: Int;
        var imageSizes: Array<Int> = [12, 18, 27];
        var curIndex: Int = imageSizes.length - 1;
        var imageSizesLength: Int = imageSizes.length;
        for (i in 0...imageSizesLength) {
            size = imageSizes[i];
            if (size >= this.font.size) {
                curIndex = i;
                break;
            }
        }
        var targetSize: Int = imageSizes[curIndex];
        var curSize: Int = targetSize;
        var k: String = url + targetSize;
        var shouldResize: Bool = false;
        while (true) {
            var assetsUi: SpriteLib = Assets.ui;
            if (k != null && 0 >= 0 && assetsUi.groups.exists(k) && (assetsUi.groups.get(k) : LibGroup).frames.length > 0 || curIndex < 0) {
                break;
            }
            curIndex--;
            var9 = imageSizes[curIndex];
            curSize = var9;
            var var65: hl.Ref<Int> = new hl.Ref(var9);
            var var66: hl.Bytes = Native.n6267_itos(var9, var65);
            var var67: String = url + (@:privateAccess String.__alloc__(var66, var9));
            k = var67;
            shouldResize = true;
        }
        var assetsUi2: SpriteLib = Assets.ui;
        if (k == null || 0 < 0 || !assetsUi2.groups.exists(k) || (assetsUi2.groups.get(k) : LibGroup).frames.length <= 0) {
            return null;
        }
        var tile: h2d.Tile = Assets.ui.getTile(k, 0, (null : libs.heaps.slib.TileFlipMode));
        if (shouldResize) {
            var ratio: Float = targetSize / curSize;
            var9 = tile.width;
            var var80: Float = var9;
            var newWidth: Int = Std.int(var80 * ratio);
            var newHeight: Int = Std.int(tile.height * ratio);
            tile.scaleToSize(newWidth, newHeight);
        }
        return tile;
    };
        this.rawText = null;
        this.initBackground();
    }


    public function initBackground(): Void {
        if (Assets.ui == null) {
            return;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.background = hSprite;
        var backgroundColor: h3d.Vector = this.background.color;
        var var16: Null<Float> = 1.0;
        if (var16 == null) {
            var16 = 1.0;
        }
        var var32: Int = Std.int(cast(var16, Float) * 255.0) << 24 | 0;
        backgroundColor.x = (var32 >> 16 & 255) / 255.0;
        backgroundColor.y = (var32 >> 8 & 255) / 255.0;
        backgroundColor.z = (var32 & 255) / 255.0;
        backgroundColor.w = (var32 >>> 24) / 255.0;
        this.background.set_visible(false);
        super.addChildAt(this.background, 0);
    }

    public function autoCharset(altText: String): Void {
        var var2: String;
        if (altText == null) {
            var2 = this.text;
        } else {
            var2 = altText;
        }
        this.charset = Lang.detectUnknownStringCharset(var2);
        this.onResize();
    }

    public function setLangCharset(altCharset: String): Void {
        var useLangs: Bool = this.text.length > 0;
        var textLength: Int = this.text.length;
        for (i in 0...textLength) {
            if (Assets.FONT_LANGS_CHARS.indexOf(this.text.charAt(i), null) < 0) {
                useLangs = false;
                break;
            }
        }
        if (useLangs) {
            this.charset = "langs";
            this.onResize();
        } else {
            if (altCharset != null && Assets.AVAILABLE_FONTS.indexOf(altCharset, null) >= 0) {
                this.charset = altCharset;
                this.onResize();
            } else {
                this.autoCharset(null);
            }
        }
    }

    public function getColorFrom(id: String = ""): String {
        var color: Null<Int>;
        if (Text.COLORS.exists(id)) {
            color = Text.COLORS.get(id);
        } else {
            color = this.textColor;
        }
        var var16: String = StringTools.hex(cast(color, Int), null);
        while (var16.length < 6) {
            var16 = "0" + var16;
        }
        return "<font color=\"" + "#" + var16 + "\">";
    }

    public override function set_text(t: String): String {
        var isImg: Bool;
        var var29: String;
        var matched2: String;
        var var46: String;
        var var60: String;
        var var71: String;
        var html: String;
        var var83: String;
        this.rawText = t;
        if (t == null) {
            return super.set_text("");
        }
        var sb: StringBuf = null;
        while (t.length > 0) {
            var match2: Bool = Text.REG_TAG.match(t);
            if (!match2) {
                break;
            }
            if (sb == null) {
                sb = new StringBuf();
            }
            isImg = Text.REG_TAG.matched(2) == "img";
            var matchedLeft2: String = Text.REG_TAG.matchedLeft();
            if (Text.HTML.match(matchedLeft2)) {
                var29 = StringTools.htmlEscape(matchedLeft2, null);
            } else {
                var29 = matchedLeft2;
            }
            sb.add(var29);
            if (isImg) {
                var img: String = Text.REG_TAG.matched(1);
                if (Text.REG_IMG.match(img)) {
                    sb.add("<img src=\"" + img + "\"/>");
                } else {
                    matched2 = Text.REG_TAG.matched(0);
                    if (Text.HTML.match(matched2)) {
                        var46 = StringTools.htmlEscape(matched2, null);
                    } else {
                        var46 = matched2;
                    }
                    sb.add(var46);
                }
            } else {
                sb.add(this.getColorFrom(Text.REG_TAG.matched(2)));
                var matched3: String = Text.REG_TAG.matched(1);
                if (Text.HTML.match(matched3)) {
                    var60 = StringTools.htmlEscape(matched3, null);
                } else {
                    var60 = matched3;
                }
                sb.add(var60);
                sb.add("</font>");
            }
            t = Text.REG_TAG.matchedRight();
        }
        if (t.length > 0 && sb != null) {
            if (Text.HTML.match(t)) {
                var71 = StringTools.htmlEscape(t, null);
            } else {
                var71 = t;
            }
            sb.add(var71);
        }
        if (sb == null) {
            if (Text.HTML.match(t)) {
                html = StringTools.htmlEscape(t, null);
            } else {
                html = t;
            }
        } else {
            html = sb.toString();
        }
        if (this.customFont != null && this.charset == null && t != "") {
            this.charset = Lang.detectStringCharset(t);
        }
        if (html != null && html.indexOf(Text.LF, null) >= 0) {
            var83 = html.split(Text.LF).join("<br/>");
        } else {
            var83 = html;
        }
        return super.set_text(var83);
    }

    public override function initGlyphs(text: String, rebuild: Bool = true, handleAlign: Bool = true, lines: Array<Int>): Void {
        var b: h2d.Bitmap;
        var var12: Int;
        super.initGlyphs(text, rebuild, handleAlign, lines);
        for (e in this.elements) {
            b = Std.downcast(e, h2d.Bitmap);
            if (b != null) {
                var12 = Type.enumIndex(this.imageVerticalAlign);
                switch (var12) {
                    case 0:
                    case 1:
                        b.posChanged = true;
                        b.y -= this.font.baseLine - b.tile.height;
                        b.posChanged = true;
                        b.y += this.font.lineHeight / 2.0 - b.tile.height / 2.0;
                    case 2:
                        b.posChanged = true;
                        b.y -= this.font.baseLine - b.tile.height;
                }
            }
        }
    }

    public function onResize(): Void {
        var conf: { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset<h2d.Font.FontChar>; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; };
        var var23: String;
        var realPixelScale: Float;
        if (this.customFont == null) {
            if (this.charset == null) {
                conf = Assets.fontConf;
            } else {
                conf = Assets.getFont(this.charset, Main.ME.options.font);
            }
        } else {
            if (this.charset == null) {
                var23 = this.customFont.chars;
            } else {
                var23 = this.charset;
            }
            conf = Assets.getFont(var23, this.customFont.font);
        }
        var f: hxd.res.BitmapFont = conf.font12;
        var s: Float = 2.0;
        if (Main.ME != null) {
            realPixelScale = this.get_pixelScale();
        } else {
            realPixelScale = 1.0;
        }
        if (this.highResFont && this.big && this.isMedieval && conf.medievalFont100 != null) {
            f = conf.medievalFont100;
            s = (realPixelScale < 4.0 ? 1.0 : 2.0);
        } else {
            if (this.isMedieval && conf.medievalFont48 != null && this.big) {
                f = conf.medievalFont48;
                s = (realPixelScale < 4.0 ? 1.0 : 2.0);
            } else {
                if (realPixelScale < 3.0) {
                    if (!this.big && !this.isMedieval) {
                        f = conf.font12;
                        s = 1.0;
                    } else {
                        if (this.isMedieval && conf.medievalFont18 != null) {
                            f = conf.medievalFont18;
                        } else {
                            f = conf.font18;
                        }
                        s = 1.0;
                    }
                } else {
                    if (realPixelScale < 4.0) {
                        if (!this.big && !this.isMedieval) {
                            f = conf.font18;
                            s = 1.0;
                        } else {
                            if (this.isMedieval && conf.medievalFont27 != null) {
                                f = conf.medievalFont27;
                            } else {
                                f = conf.font27;
                            }
                            s = 1.0;
                        }
                    } else {
                        if (realPixelScale < 6.0) {
                            if (!this.big && !this.isMedieval) {
                                f = conf.font12;
                                s = 2.0;
                            } else {
                                if (this.isMedieval && conf.medievalFont18 != null) {
                                    f = conf.medievalFont18;
                                } else {
                                    f = conf.font18;
                                }
                                s = 2.0;
                            }
                        } else {
                            if (!this.big && !this.isMedieval) {
                                f = conf.font18;
                                s = 2.0;
                            } else {
                                if (this.isMedieval && conf.medievalFont27 != null) {
                                    f = conf.medievalFont27;
                                } else {
                                    f = conf.font27;
                                }
                                s = 2.0;
                            }
                        }
                    }
                }
                if (conf.useLegacyFont && this.charset != "langs") {
                    if (realPixelScale < 3.0) {
                        if (!this.big && !this.isMedieval) {
                            f = conf.font12;
                            s = 1.0;
                        } else {
                            f = conf.font8;
                            s = 2.0;
                        }
                    } else {
                        if (realPixelScale < 4.0) {
                            if (!this.big && !this.isMedieval) {
                                f = conf.font8;
                                s = 2.0;
                            } else {
                                f = conf.font8;
                                s = 3.0;
                            }
                        } else {
                            if (realPixelScale < 6.0) {
                                if (!this.big && !this.isMedieval) {
                                    f = conf.font8;
                                    s = 3.0;
                                } else {
                                    f = conf.font8;
                                    s = 4.0;
                                }
                            } else {
                                if (!this.big && !this.isMedieval) {
                                    f = conf.font8;
                                    s = 5.0;
                                } else {
                                    f = conf.font8;
                                    s = 6.0;
                                }
                            }
                        }
                    }
                }
            }
        }
        super.set_font(f.toFont());
        s *= this.customScale;
        this.posChanged = true;
        this.scaleX = s;
        this.posChanged = true;
        this.scaleY = s;
        if (this.maxWidthWanted >= 0.0) {
            super.set_maxWidth(this.maxWidthWanted / this.scaleX);
        }
        this.refresh();
    }

    public function refresh(): Void {
        this.set_text(this.rawText);
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (this.canHaveBackground && this.background != null && Main.ME.options != null && Main.ME.options.textBackground && this.alpha > 0.0 && this.visible) {
            var background2: HSprite = this.background;
            var textWidth: Int = super.get_textWidth();
            background2.posChanged = true;
            background2.scaleX = textWidth;
            var background3: HSprite = this.background;
            var textHeight: Int = super.get_textHeight();
            background3.posChanged = true;
            background3.scaleY = textHeight;
            var optionsTextBackgroundColor: Int = Main.ME.options.textBackgroundColor;
            var backgroundColor: h3d.Vector = this.background.color;
            var var13: Null<Float> = 1.0;
            if (var13 == null) {
                var13 = 1.0;
            }
            var var43: Int = Std.int(cast(var13, Float) * 255.0) << 24 | optionsTextBackgroundColor;
            backgroundColor.x = (var43 >> 16 & 255) / 255.0;
            backgroundColor.y = (var43 >> 8 & 255) / 255.0;
            backgroundColor.z = (var43 & 255) / 255.0;
            backgroundColor.w = (var43 >>> 24) / 255.0;
            this.background.alpha = Main.ME.options.textBackgroundAlpha;
            var background4: HSprite = this.background;
            var xMax2: Int = this.xMax;
            var textWidth2: Int = super.get_textWidth();
            background4.posChanged = true;
            background4.x = xMax2 - textWidth2;
            var background5: HSprite = this.background;
            background5.posChanged = true;
            background5.y = 0.0;
            var parentContainer: h2d.Object<Dynamic> = this.background.parentContainer;
            this.background.parentContainer = null;
            this.background.set_visible(true);
            this.background.drawRec(ctx);
            this.background.set_visible(false);
        }
        super.draw(ctx);
    }
}
