// This file has been completely decompiled.
import libs.heaps.AnyExtender;
import libs.heaps.GamePad;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.assets.Atlas;
import shader.DirLighted;
import shader.GlowKey;
import shader.NormalMap;
import ui.Text;
import ui.hud.LevelLogos;

class Assets {
    public static var font12: h2d.Font;
    public static var font18: h2d.Font;
    public static var font27: h2d.Font;
    public static var fontOnlyNum16: h2d.Font;
    public static var buttonFont: h2d.Font;
    public static var fx: SpriteLib;
    public static var fxTile: tool.FxTileCache;
    public static var fxEnemy: SpriteLib;
    public static var fxWeapon: SpriteLib;
    public static var fxDisplace: SpriteLib;
    public static var gameElements: SpriteLib;
    public static var ui: SpriteLib;
    public static var loading: SpriteLib;
    public static var achievements: SpriteLib;
    public static var common: SpriteLib;
    public static var currentLevelCommonLoaded: Null<Int> = null;
    public static var dynamicAtlasByAtlasId: haxe.ds.EnumValueMap<Dynamic,SpriteLib>;
    public static var lib: AssetsLibManager;
    public static var truelleIcons: h2d.Tile;
    public static var itemIcons: h2d.Tile;
    public static var passiveIcons: h2d.Tile;
    public static var mobIcons: h2d.Tile;
    public static var skillIcons: h2d.Tile;
    public static var infectionIcons: h2d.Tile;
    public static var levelLogos: LevelLogos;
    public static var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>>;
    public static var shaderQueue: Array<hxsl.RuntimeShader>;
    public static var initDone: Bool = false;
    public static var AVAILABLE_FONTS: Array<String> = ["latin", "schinese", "tchinese", "greek", "cyrillic", "korean", "japanese", "thai"];
    public static var FONT_LANGS_CHARS: String = "nsraeucovmскиทยългаνικньñüiçtpâêEgFDIРTБΕSУїRăčšPlhkйλурη日ά한국体中本어简文語繁體ไ";
    public static var PRELOAD_SUB_MUSICS: Array<String> = ["shop_loop_food", "shop_loop_forge", "shop_loop1", "dc_eliteloops"];

    public static function preInit(): Void {
        Assets.loading = Atlas.load("atlas/loading.atlas", null, null, null);
        Lang.init();
        Main.ME.options.applyLang();
        new ui.Console();
    }

    public static function init(): Bool {
        if (Assets.initDone) {
            return true;
        }
        Assets.initDone = true;
        Assets.animationTracks = new haxe.ds.StringMap<haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>>();
        Boot.tryRender();
        Data.loadFrom(Const.CDB_PATH, false);
        Boot.tryRender();
        Boot.tryRender();
        Boot.tryRender();
        Assets.lib = new AssetsLibManager();
        Assets.initDynamicAtlasByAtlasId();
        Assets.ui = Atlas.load("atlas/ui.atlas", null, null, null);
        Assets.achievements = Atlas.load("atlas/achievements.atlas", null, null, null);
        Assets.fx = Atlas.load("atlas/fxCommon.atlas", null, null, null);
        Assets.fxEnemy = Atlas.load("atlas/fxEnemy.atlas", null, null, null);
        Assets.fxWeapon = Atlas.load("atlas/fxWeapon.atlas", null, null, null);
        Assets.fxDisplace = Atlas.load("atlas/fxDisplace.atlas", null, null, null);
        Assets.gameElements = Atlas.load("atlas/gameElements.atlas", null, null, null);
        Assets.fxTile = new tool.FxTileCache(Assets.fx);
        Assets.truelleIcons = hxd.Res.cardIcons.toTile();
        Boot.tryRender();
        Assets.itemIcons = hxd.Res.cardIcons.toTile();
        Boot.tryRender();
        Assets.passiveIcons = hxd.Res.cardIcons.toTile();
        Boot.tryRender();
        Assets.skillIcons = hxd.Res.cardIcons.toTile();
        Boot.tryRender();
        Assets.mobIcons = hxd.Res.mobIcons.toTile();
        Boot.tryRender();
        Assets.infectionIcons = hxd.Res.cardIcons.toTile();
        Boot.tryRender();
        Assets.levelLogos = new LevelLogos();
        Boot.tryRender();
        Assets.preloadSfx();
        Assets.preloadSubMusics();
        while (Assets.shaderQueue != null) {
            if (Assets.shaderQueue.length <= 0) {
                break;
            }
            var shader: hxsl.RuntimeShader = Assets.shaderQueue.shift();
            h3d.Engine.CURRENT.driver.selectShader(shader);
            Boot.tryRender();
        }
        tool.File.dailyBackup();
        tool.File.purgeOldBackups();
        Boot.tryRender();
        return true;
    }

    public static function initDynamicAtlasByAtlasId(): Void {
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,SpriteLib> = new haxe.ds.EnumValueMap<Dynamic,SpriteLib>();
        enumValueMap.set(DynamicLoadAtlas.Lore, null);
        enumValueMap.set(DynamicLoadAtlas.Friends, null);
        enumValueMap.set(DynamicLoadAtlas.CustomHead, null);
        enumValueMap.set(DynamicLoadAtlas.LevelFire, null);
        enumValueMap.set(DynamicLoadAtlas.LevelWind, null);
        enumValueMap.set(DynamicLoadAtlas.LevelCandle, null);
        enumValueMap.set(DynamicLoadAtlas.LevelGodRay, null);
        enumValueMap.set(DynamicLoadAtlas.FxMamaTick, null);
        enumValueMap.set(DynamicLoadAtlas.FxQueen, null);
        enumValueMap.set(DynamicLoadAtlas.FxDooku, null);
        enumValueMap.set(DynamicLoadAtlas.FxDeath, null);
        enumValueMap.set(DynamicLoadAtlas.FxBeholder, null);
        enumValueMap.set(DynamicLoadAtlas.FxBuer, null);
        enumValueMap.set(DynamicLoadAtlas.FxCollector, null);
        enumValueMap.set(DynamicLoadAtlas.FxGoldGorger, null);
        enumValueMap.set(DynamicLoadAtlas.FxHandOfTheKing, null);
        enumValueMap.set(DynamicLoadAtlas.FxMedusa, null);
        enumValueMap.set(DynamicLoadAtlas.FxServante, null);
        enumValueMap.set(DynamicLoadAtlas.FxShopMimic, null);
        enumValueMap.set(DynamicLoadAtlas.FxTick, null);
        enumValueMap.set(DynamicLoadAtlas.FxTimeKeeper, null);
        enumValueMap.set(DynamicLoadAtlas.FxLibrarian, null);
        Assets.dynamicAtlasByAtlasId = enumValueMap;
    }

    public static function getAtlasPath(atlas: DynamicLoadAtlas): String {
        switch (atlas) {
            case Lore:
                return "atlas/lore.atlas";
            case Friends:
                return "atlas/friends.atlas";
            case CustomHead:
                return "atlas/customHead.atlas";
            case LevelFire:
                return "atlas/fxLevelFire.atlas";
            case LevelWind:
                return "atlas/fxLevelWind.atlas";
            case LevelCandle:
                return "atlas/fxLevelCandle.atlas";
            case LevelGodRay:
                return "atlas/fxLevelGodRay.atlas";
            case FxMamaTick:
                return "atlas/fxMamaTick.atlas";
            case FxQueen:
                return "atlas/fxQueen.atlas";
            case FxDooku:
                return "atlas/fxDooku.atlas";
            case FxDeath:
                return "atlas/fxAdele.atlas";
            case FxBeholder:
                return "atlas/fxBeholder.atlas";
            case FxBuer:
                return "atlas/fxBuer.atlas";
            case FxCollector:
                return "atlas/fxCollector.atlas";
            case FxGoldGorger:
                return "atlas/fxGoldGorger.atlas";
            case FxHandOfTheKing:
                return "atlas/fxHandOfTheKing.atlas";
            case FxMedusa:
                return "atlas/fxMedusa.atlas";
            case FxServante:
                return "atlas/fxServante.atlas";
            case FxShopMimic:
                return "atlas/fxShopMimic.atlas";
            case FxTick:
                return "atlas/fxTick.atlas";
            case FxTimeKeeper:
                return "atlas/fxTimeKeeper.atlas";
            case FxLibrarian:
                return "atlas/fxLibrarian.atlas";
            default:
                return null;
        }
    }

    public static function getDynamicLoadAtlasEnumFromString(atlasName: String): DynamicLoadAtlas {
        if (atlasName == null || atlasName == "") {
            return DynamicLoadAtlas.Unknow;
        }
        switch (atlasName) {
            case "customHead":
                return DynamicLoadAtlas.CustomHead;
            case "friends":
                return DynamicLoadAtlas.Friends;
            case "fxAdele":
                return DynamicLoadAtlas.FxDeath;
            case "fxBeholder":
                return DynamicLoadAtlas.FxBeholder;
            case "fxBuer":
                return DynamicLoadAtlas.FxBuer;
            case "fxCollector":
                return DynamicLoadAtlas.FxCollector;
            case "fxDooku":
                return DynamicLoadAtlas.FxDooku;
            case "fxGoldGorger":
                return DynamicLoadAtlas.FxGoldGorger;
            case "fxHandOfTheKing":
                return DynamicLoadAtlas.FxHandOfTheKing;
            case "fxLevelCandle":
                return DynamicLoadAtlas.LevelCandle;
            case "fxLevelFire":
                return DynamicLoadAtlas.LevelFire;
            case "fxLevelGodRay":
                return DynamicLoadAtlas.LevelGodRay;
            case "fxLevelWind":
                return DynamicLoadAtlas.LevelWind;
            case "fxLibrarian":
                return DynamicLoadAtlas.FxLibrarian;
            case "fxMamaTick":
                return DynamicLoadAtlas.FxMamaTick;
            case "fxMedusa":
                return DynamicLoadAtlas.FxMedusa;
            case "fxQueen":
                return DynamicLoadAtlas.FxQueen;
            case "fxServante":
                return DynamicLoadAtlas.FxServante;
            case "fxShopMimic":
                return DynamicLoadAtlas.FxShopMimic;
            case "fxTick":
                return DynamicLoadAtlas.FxTick;
            case "fxTimeKeeper":
                return DynamicLoadAtlas.FxTimeKeeper;
            case "lore":
                return DynamicLoadAtlas.Lore;
            default:
                tool.log.LogUtils.logError("No DynamicLoadAtlas enum with the name " + atlasName, cast { fileName: "src/Assets.hx", lineNumber: 336, className: "Assets", methodName: "getDynamicLoadAtlasEnumFromString" });
                return DynamicLoadAtlas.Unknow;
        }
    }

    public static function getLevelCommonAtlasPath(atlas: Int): String {
        switch (atlas) {
            case 0:
                return "atlas/common.atlas";
            case 1:
                return "atlas/common_L2.atlas";
            case 2:
                return "atlas/common_Purple.atlas";
            default:
                return null;
        }
    }

    public static function loadAtlas(atlas: DynamicLoadAtlas): Void {
        if (Assets.dynamicAtlasByAtlasId.get(atlas) != null && !(Assets.dynamicAtlasByAtlasId.get(atlas) : SpriteLib).isDestroyed()) {
            return;
        }
        if (!Assets.dynamicAtlasByAtlasId.exists(atlas)) {
            tool.log.LogUtils.logError("Could not find atlas " + Std.string(atlas), cast { fileName: "src/Assets.hx", lineNumber: 358, className: "Assets", methodName: "loadAtlas" });
            return;
        }
        tool.log.LogUtils.logTrace("Load atlas " + Std.string(atlas), cast { fileName: "src/Assets.hx", lineNumber: 362, className: "Assets", methodName: "loadAtlas" });
        var assetsDynamicAtlasByAtlasId: haxe.Constraints.IMap<Dynamic, Dynamic> = Assets.dynamicAtlasByAtlasId;
        var load: SpriteLib = Atlas.load(Assets.getAtlasPath(atlas), null, null, null);
        (cast assetsDynamicAtlasByAtlasId : haxe.ds.EnumValueMap<Dynamic,Dynamic>).set(atlas, load);
    }

    public static function disposeAtlas(atlas: DynamicLoadAtlas): Void {
        if (!Assets.dynamicAtlasByAtlasId.exists(atlas)) {
            tool.log.LogUtils.logError("Could not find atlas " + Std.string(atlas), cast { fileName: "src/Assets.hx", lineNumber: 368, className: "Assets", methodName: "disposeAtlas" });
            return;
        }
        var atlasLoaded: SpriteLib = Assets.dynamicAtlasByAtlasId.get(atlas);
        if (atlasLoaded != null && !atlasLoaded.isDestroyed()) {
            tool.log.LogUtils.logTrace("Dispose atlas " + Std.string(atlas), cast { fileName: "src/Assets.hx", lineNumber: 374, className: "Assets", methodName: "disposeAtlas" });
            atlasLoaded.destroy();
        }
    }

    public static function tryGetAtlas(atlas: DynamicLoadAtlas): SpriteLib {
        if (!Assets.dynamicAtlasByAtlasId.exists(atlas)) {
            tool.log.LogUtils.logError("Could not find atlas " + Std.string(atlas), cast { fileName: "src/Assets.hx", lineNumber: 381, className: "Assets", methodName: "tryGetAtlas" });
            return null;
        }
        Assets.loadAtlas(atlas);
        return Assets.dynamicAtlasByAtlasId.get(atlas);
    }

    public static function replaceLevelCommonAtlas(atlas: Int): Void {
        if (Assets.currentLevelCommonLoaded == null || Assets.currentLevelCommonLoaded != atlas) {
            if (Assets.common != null) {
                Assets.common.destroy();
            }
            Assets.common = Atlas.load(Assets.getLevelCommonAtlasPath(atlas), null, null, null);
            Assets.currentLevelCommonLoaded = atlas;
        }
    }

    public static function getNoiseTexture(noise: NoiseTexture): h3d.mat.Texture {
        switch (noise) {
            case PerlinNoise:
                return hxd.Res.perlinNoise.toTexture();
            case RgbCloud:
                return hxd.Res.rgbCloud.toTexture();
            case RgbNoise:
                return hxd.Res.rgbNoise.toTexture();
            case DarknessCloud:
                return hxd.Res.darknessCloud.toTexture();
            case DarknessScreenEffect:
                return hxd.Res.darknessScreenEffect.toTexture();
            default:
                return null;
        }
    }

    public static function getHeroLib(skin: Rows.SkinRow): SpriteLib {
        return Assets.lib.get("atlas/" + skin.model + ".atlas");
    }

    public static function getHeroColorMap(skin: Rows.SkinRow): h3d.mat.Texture {
        return Assets.getColorMap(skin.model, skin.colorMap);
    }

    public static function getColorMap(model: String, colorMap: String): h3d.mat.Texture {
        var path: String = 'atlas/${model}_${colorMap}_s.png';
        if (!hxd.Res.get_loader().exists(path)) {
            return null;
        }
        var t: h3d.mat.Texture = hxd.Res.load(path).toTexture();
        t.set_filter(h3d.mat.Data.Filter.Nearest);
        return t;
    }

    public static function update(): Void {
        if (Assets.lib == null) {
            return;
        }
        if ((hxd.Timer.frameCount : Int) % 3000 == 0) {
            var loadedAtlas: { function hasNext(): Bool; function next(): SpriteLib; } = Assets.dynamicAtlasByAtlasId.iterator();
            while (loadedAtlas.hasNext()) {
                var loadedAtlas2: SpriteLib;
                loadedAtlas2 = loadedAtlas.next();
                if (loadedAtlas2 != null) {
                    loadedAtlas2.preventAutoDispose();
                }
            }
            if (Assets.common != null) {
                Assets.common.preventAutoDispose();
            }
            Assets.ui.preventAutoDispose();
            Assets.fx.preventAutoDispose();
            Assets.fxEnemy.preventAutoDispose();
            Assets.fxWeapon.preventAutoDispose();
            Assets.fxDisplace.preventAutoDispose();
            Assets.gameElements.preventAutoDispose();
            Assets.skillIcons.innerTex.preventAutoDispose();
            Assets.truelleIcons.innerTex.preventAutoDispose();
            Assets.itemIcons.innerTex.preventAutoDispose();
            Assets.passiveIcons.innerTex.preventAutoDispose();
            Assets.mobIcons.innerTex.preventAutoDispose();
            Assets.infectionIcons.innerTex.preventAutoDispose();
            Assets.levelLogos.preventAutoDispose();
            Assets.lib.preventAutoDispose();
        }
    }

    public static function preloadSfx(): Void {
        function loadSfxIn(path: String): Void {
        var e: hxd.fs.FileEntry;
        var entryIterator: hxd.impl.ArrayIterator<hxd.fs.FileEntry> = hxd.Res.load(path).entry.iterator();
        while (entryIterator.i < entryIterator.l) {
            e = entryIterator.a[entryIterator.i++];
            if (e.get_isDirectory()) {
                loadSfxIn(e.get_path());
            } else {
                if (e.name.charCodeAt(0) == 46) {
                    continue;
                }
                hxd.Res.load(e.get_path()).toSound().getData();
                Boot.tryRender();
            }
        }
        }
        loadSfxIn("sfx");
    }

    public static function preloadSubMusics(): Void {
        for (e in Assets.PRELOAD_SUB_MUSICS) {
            tool.MusicManager.preload(e);
            Boot.tryRender();
        }
    }

    public static function onShaderCacheError(str: String): Void {
        tool.log.LogUtils.logError(str, cast { fileName: "src/Assets.hx", lineNumber: 493, className: "Assets", methodName: "onShaderCacheError" });
        tool.ErrorHandler.reportError(str, false, false);
    }

    public static function preloadShaders(): Void {
        var allowCompile: Bool = false;
        var recompileRT: Bool = false;
        if (Std.is(hxd.Res.get_loader().fs, hxd.fmt.pak.FileSystem)) {
            hxsl.CacheFile.FILENAME = "shaders.cache";
            hxsl.CacheFile.USE_RESOURCE = true;
        }
        var c: hxsl.CacheFile = new hxsl.CacheFile(allowCompile, recompileRT);
        c.onNewShader = function(r: hxsl.RuntimeShader): Void {
            var errorData: { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } = tool.ShaderTool.getErrorDataFromRuntimeShader(r);
            Assets.onShaderCacheError('Shader compiled at runtime: ${errorData.shaderLinker} - ${errorData.missingCombinationLiteral}');
        };
        c.onMissingShader = function(shaders: hxsl.ShaderList): hxsl.RuntimeShader {
        var errorData: { var missingCombinationLiteral: String; var shaderLinker: String; var timestamp: Float; } = tool.ShaderTool.getErrorDataFromShaderList(shaders);
        Assets.onShaderCacheError('Shader missing from cache: ${errorData.shaderLinker} - ${errorData.missingCombinationLiteral}');
        var shaderLinker: hxsl.Shader = c.getLinkShader(([hxsl.Output.Value("output.color", null)] : Array<hxsl.Output>));
        return c.link(tool.ShaderTool.createFallbackShaderList(shaderLinker));
    };
        hxsl.Cache.set(c);
        Assets.shaderQueue = c.runtimeShaders.copy();
    }

    public static var fontConf: { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; };
    public static var schineseCharset: hxd.Charset.SimplifiedChineseCharset = new hxd.Charset.SimplifiedChineseCharset();
    public static var tchineseCharset: hxd.Charset.TraditionalChineseCharset = new hxd.Charset.TraditionalChineseCharset();
    public static var japaneseCharset: hxd.Charset.JapaneseCharset = new hxd.Charset.JapaneseCharset();
    public static var koreanCharset: hxd.Charset.KoreanCharset = new hxd.Charset.KoreanCharset();

    public static function initFont(chars: String, font: String): Void {
        Assets.fontConf = Assets.getFont(chars, font);
        Assets.font12 = Assets.fontConf.font12.toFont();
        var assetsFont12: h2d.Font = Assets.font12;
        var glyph: h2d.Font.FontChar = assetsFont12.glyphs.get(65533);
        if (glyph == null) {
            var resolveChar2: h2d.Font.FontChar = assetsFont12.charset.resolveChar(65533, assetsFont12.glyphs);
            glyph = resolveChar2;
            if (resolveChar2 == null) {
                glyph = assetsFont12.defaultChar;
            }
        }
        Assets.font12.defaultChar = glyph;
        Assets.font12.charset = Assets.fontConf.charset;
        Assets.font18 = Assets.fontConf.font18.toFont();
        var assetsFont18: h2d.Font = Assets.font18;
        var glyph2: h2d.Font.FontChar = assetsFont18.glyphs.get(65533);
        if (glyph2 == null) {
            var resolveChar3: h2d.Font.FontChar = assetsFont18.charset.resolveChar(65533, assetsFont18.glyphs);
            glyph2 = resolveChar3;
            if (resolveChar3 == null) {
                glyph2 = assetsFont18.defaultChar;
            }
        }
        Assets.font18.defaultChar = glyph2;
        Assets.font18.charset = Assets.fontConf.charset;
        Assets.font27 = Assets.fontConf.font27.toFont();
        var assetsFont27: h2d.Font = Assets.font27;
        var glyph3: h2d.Font.FontChar = assetsFont27.glyphs.get(65533);
        if (glyph3 == null) {
            var resolveChar4: h2d.Font.FontChar = assetsFont27.charset.resolveChar(65533, assetsFont27.glyphs);
            glyph3 = resolveChar4;
            if (resolveChar4 == null) {
                glyph3 = assetsFont27.defaultChar;
            }
        }
        Assets.font27.defaultChar = glyph3;
        Assets.font27.charset = Assets.fontConf.charset;
        Assets.fontOnlyNum16 = hxd.Res.fonts.nova_flat_book_16.toFont();
        Assets.buttonFont = Assets.fontConf.buttonFont.toFont();
    }

    public static function setFontConfFonts(fConf: { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; }, chars: String, font: String): Void {
        var latin: hxd.res.BitmapFont;
        switch (font) {
            case "adys":
                switch (chars) {
                    case "cyrillic", "greek":
                        fConf.font12 = hxd.Res.fonts.exported.cyrillic_adys_12;
                        fConf.font18 = hxd.Res.fonts.exported.cyrillic_adys_18;
                        fConf.font27 = hxd.Res.fonts.exported.cyrillic_adys_27;
                        fConf.buttonFont = hxd.Res.fonts.franklin_gothic_medium_regular_7_pixel;
                    case "latin":
                        fConf.font12 = hxd.Res.fonts.exported.latin_adys_12;
                        fConf.font18 = hxd.Res.fonts.exported.latin_adys_18;
                        fConf.font27 = hxd.Res.fonts.exported.latin_adys_27;
                        fConf.buttonFont = hxd.Res.fonts.victor_pixel_8;
                }
            case "arial":
                switch (chars) {
                    case "cyrillic", "greek":
                        fConf.font12 = hxd.Res.fonts.exported.cyrillic_arial_12;
                        fConf.font18 = hxd.Res.fonts.exported.cyrillic_arial_18;
                        fConf.font27 = hxd.Res.fonts.exported.cyrillic_arial_27;
                        fConf.buttonFont = hxd.Res.fonts.franklin_gothic_medium_regular_7_pixel;
                    case "latin":
                        fConf.font12 = hxd.Res.fonts.exported.latin_arial_12;
                        fConf.font18 = hxd.Res.fonts.exported.latin_arial_18;
                        fConf.font27 = hxd.Res.fonts.exported.latin_arial_27;
                        fConf.buttonFont = hxd.Res.fonts.victor_pixel_8;
                }
            case "avril":
                if (chars == "latin") {
                    fConf.font12 = hxd.Res.fonts.exported.avril_18;
                    fConf.font18 = hxd.Res.fonts.exported.avril_27;
                    fConf.font27 = hxd.Res.fonts.exported.avril_48;
                    fConf.medievalFont18 = hxd.Res.fonts.exported.avril_18;
                    fConf.medievalFont27 = hxd.Res.fonts.exported.avril_27;
                    fConf.medievalFont48 = hxd.Res.fonts.exported.avril_48;
                    fConf.medievalFont100 = hxd.Res.fonts.exported.avril_48;
                    fConf.buttonFont = hxd.Res.fonts.franklin_gothic_medium_regular_7_pixel;
                }
            case "classic", "legacy":
                switch (chars) {
                    case "cyrillic", "greek":
                        fConf.font12 = hxd.Res.fonts.exported.cyrillic_12;
                        fConf.font18 = hxd.Res.fonts.exported.cyrillic_18;
                        fConf.font27 = hxd.Res.fonts.exported.cyrillic_27;
                        fConf.buttonFont = hxd.Res.fonts.franklin_gothic_medium_regular_7_pixel;
                    case "japanese":
                        fConf.font12 = hxd.Res.fonts.exported.japanese_12;
                        fConf.font18 = hxd.Res.fonts.exported.japanese_18;
                        fConf.font27 = hxd.Res.fonts.exported.japanese_26;
                        fConf.buttonFont = hxd.Res.fonts.victor_pixel_8;
                    case "korean":
                        fConf.font12 = hxd.Res.fonts.exported.korean_12;
                        fConf.font18 = hxd.Res.fonts.exported.korean_18;
                        fConf.font27 = hxd.Res.fonts.exported.korean_27;
                        fConf.buttonFont = hxd.Res.fonts.noto_sans_cjk_kr_regular_pixel;
                    case "langs":
                        fConf.font12 = hxd.Res.fonts.exported.langs_12;
                        fConf.font18 = hxd.Res.fonts.exported.langs_18;
                        fConf.font27 = hxd.Res.fonts.exported.langs_27;
                    case "latin":
                        fConf.font8 = hxd.Res.fonts.nova_flat_book_8;
                        if (font == "classic") {
                            latin = hxd.Res.fonts.exported.latin_12;
                        } else {
                            latin = hxd.Res.fonts.nova_flat_book_12;
                        }
                        fConf.font12 = latin;
                        fConf.font18 = hxd.Res.fonts.exported.latin_18;
                        fConf.font27 = hxd.Res.fonts.exported.latin_27;
                        fConf.medievalFont18 = hxd.Res.fonts.exported.latin_medieval_18;
                        fConf.medievalFont27 = hxd.Res.fonts.exported.latin_medieval_27;
                        fConf.medievalFont48 = hxd.Res.fonts.exported.latin_medieval_48;
                        fConf.medievalFont100 = hxd.Res.fonts.exported.latin_medieval_100;
                        fConf.buttonFont = hxd.Res.fonts.victor_pixel_8;
                    case "schinese":
                        fConf.font12 = hxd.Res.fonts.exported.schinese_12;
                        fConf.font18 = hxd.Res.fonts.exported.schinese_18;
                        fConf.font27 = hxd.Res.fonts.exported.schinese_26;
                        fConf.buttonFont = hxd.Res.fonts.ar_pl_pixel;
                    case "tchinese":
                        fConf.font12 = hxd.Res.fonts.exported.tchinese_12;
                        fConf.font18 = hxd.Res.fonts.exported.tchinese_18;
                        fConf.font27 = hxd.Res.fonts.exported.tchinese_26;
                        fConf.buttonFont = hxd.Res.fonts.ar_pl_pixel;
                    case "thai":
                        fConf.font12 = hxd.Res.fonts.exported.thai_12;
                        fConf.font18 = hxd.Res.fonts.exported.thai_18;
                        fConf.font27 = hxd.Res.fonts.exported.thai_27;
                        fConf.buttonFont = hxd.Res.fonts.victor_pixel_8;
                }
            case "hotline":
                if (chars == "numbers") {
                    fConf.font12 = hxd.Res.fonts.exported.hotline_20;
                    fConf.font18 = hxd.Res.fonts.exported.hotline_30;
                    fConf.font27 = hxd.Res.fonts.exported.hotline_45;
                }
            case "monoUbuntu":
                if (chars == "latin") {
                    fConf.font12 = hxd.Res.fonts.exported.monoUbuntu_12;
                    fConf.font18 = hxd.Res.fonts.exported.monoUbuntu_18;
                    fConf.font27 = hxd.Res.fonts.exported.monoUbuntu_27;
                    fConf.medievalFont18 = hxd.Res.fonts.exported.monoUbuntu_12;
                    fConf.medievalFont27 = hxd.Res.fonts.exported.monoUbuntu_18;
                    fConf.medievalFont48 = hxd.Res.fonts.exported.monoUbuntu_27;
                    fConf.buttonFont = hxd.Res.fonts.franklin_gothic_medium_regular_7_pixel;
                }
            case "sts":
                if (chars == "numbers") {
                    fConf.font12 = hxd.Res.fonts.exported.sts_25;
                    fConf.font18 = hxd.Res.fonts.exported.sts_38;
                    fConf.font27 = hxd.Res.fonts.exported.sts_48;
                }
        }
    }

    public static function defaultFontConf(): { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; } {
        return { legacyFontCompatible: false, useLegacyFont: false, font8: null, font12: null, font18: null, font27: null, medievalFont18: null, medievalFont27: null, medievalFont48: null, medievalFont100: null, buttonFont: null, charset: null };
    }

    public static function getFont(chars: String, font: String): { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; } {
        var available_fonts: Array<String> = Lang.getCompatibleFonts(chars);
        var has: Bool = Lambda.has(available_fonts, font);
        if (!has) {
            font = "classic";
        }
        var fConf: { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; } = Assets.defaultFontConf();
        switch (chars) {
            case "cyrillic", "greek":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = hxd.Charset.getDefault();
            case "japanese":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = Assets.japaneseCharset;
            case "korean":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = Assets.koreanCharset;
            case "langs":
                fConf.legacyFontCompatible = false;
                fConf.useLegacyFont = false;
                fConf.charset = hxd.Charset.getDefault();
            case "latin":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = hxd.Charset.getDefault();
            case "numbers":
                fConf.legacyFontCompatible = false;
                fConf.useLegacyFont = false;
                fConf.charset = hxd.Charset.getDefault();
            case "schinese":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = Assets.schineseCharset;
            case "tchinese":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = Assets.tchineseCharset;
            case "thai":
                fConf.legacyFontCompatible = true;
                fConf.useLegacyFont = font == "legacy";
                fConf.charset = hxd.Charset.getDefault();
            default:
                throw "Unknown font category: " + chars;
        }
        Assets.setFontConfFonts(fConf, chars, font);
        return fConf;
    }

    public static function makeText(str: String, col: Null<Int> = 16777215, big: Null<Bool> = false, p: h2d.Object): Text {
        var t: Text = new Text(p, big, null, (null : Null<Float>), null, null);
        t.set_textColor(cast(col, Int));
        t.set_text((str != null ? str : Lang.t.untranslated("")));
        return t;
    }

    public static function makeMedievalText(str: String, big: Null<Bool> = false, parent: h2d.Object, customFont: { var chars: String; var font: String; }): Text {
        var t: Text = new Text(parent, big, true, (null : Null<Float>), null, customFont);
        t.setLangCharset(Lang.getCurrentCharset());
        if (str != null) {
            t.set_text(str);
        }
        return t;
    }

    public static function getAnimationTracks(res: hxd.res.Resource): haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>> {
        if (Assets.animationTracks.exists(res.entry.get_path())) {
            return Assets.animationTracks.get(res.entry.get_path());
        }
        var animTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>> = new haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>();
        var dat: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(res.entry.getBytes().toString())).doParse());
        for (anim in Reflect.fields(dat)) {
            var adat: Dynamic;
            adat = Reflect.field(dat, anim);
            var tmap: haxe.ds.StringMap<Array<Int>>;
            tmap = new haxe.ds.StringMap<Array<Int>>();
            for (track in Reflect.fields(adat)) {
                var pdat: Array<Int>;
                pdat = Reflect.field(adat, track);
                tmap.set(track, new tool.AnimationTrack.AnimationTrack(pdat));
            }
            animTracks.set(anim, tmap);
        }
        Assets.animationTracks.set(res.entry.get_path(), animTracks);
        return animTracks;
    }

    public static function getDifficulty(d: Int): h2d.Tile {
        switch (d) {
            case 0:
                var truelleData: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff");
                return Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
            case 1:
                var truelleData2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff1");
                return Assets.truelleIcons.sub(truelleData2.tile.x * truelleData2.tile.size, truelleData2.tile.y * truelleData2.tile.size, truelleData2.tile.size, truelleData2.tile.size);
            case 2:
                var truelleData3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff2");
                return Assets.truelleIcons.sub(truelleData3.tile.x * truelleData3.tile.size, truelleData3.tile.y * truelleData3.tile.size, truelleData3.tile.size, truelleData3.tile.size);
            case 3:
                var truelleData4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff3");
                return Assets.truelleIcons.sub(truelleData4.tile.x * truelleData4.tile.size, truelleData4.tile.y * truelleData4.tile.size, truelleData4.tile.size, truelleData4.tile.size);
            case 4:
                var truelleData5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff4");
                return Assets.truelleIcons.sub(truelleData5.tile.x * truelleData5.tile.size, truelleData5.tile.y * truelleData5.tile.size, truelleData5.tile.size, truelleData5.tile.size);
            case 5:
                var truelleData6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff5");
                return Assets.truelleIcons.sub(truelleData6.tile.x * truelleData6.tile.size, truelleData6.tile.y * truelleData6.tile.size, truelleData6.tile.size, truelleData6.tile.size);
            default:
                var truelleData7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff");
                return Assets.truelleIcons.sub(truelleData7.tile.x * truelleData7.tile.size, truelleData7.tile.y * truelleData7.tile.size, truelleData7.tile.size, truelleData7.tile.size);
        }
    }

    public static function getItem(i: String): h2d.Tile {
        if (Assets.itemIcons == null) {
            return null;
        }
        var inf: Rows.ItemRow2 = Data.item.byId.get(i);
        if (inf == null) {
            return Assets.itemIcons.sub(0, 0, 0, 0);
        }
        return Assets.itemIcons.sub(inf.icon.x * inf.icon.size, inf.icon.y * inf.icon.size, inf.icon.size, inf.icon.size);
    }

    public static function getMob(k: String): h2d.Tile {
        if (Assets.mobIcons == null) {
            return null;
        }
        var inf: Rows.MobRow = Data.mob.byId.get(k);
        if (inf == null) {
            throw "unknown mob " + k;
        }
        return Assets.mobIcons.sub(inf.icon.x * inf.icon.size, inf.icon.y * inf.icon.size, inf.icon.size, inf.icon.size);
    }

    public static function getInfectionRule(k: String): h2d.Tile {
        if (Assets.infectionIcons == null) {
            return null;
        }
        var inf: { @:optional var description: String; var group: Int; @:optional var icon: Rows.ItemRowIcon; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; } = Data.infectionRule.byId.get(k);
        if (inf == null) {
            throw "unknown mob " + k;
        }
        return Assets.infectionIcons.sub(inf.icon.x * inf.icon.size, inf.icon.y * inf.icon.size, inf.icon.size, inf.icon.size);
    }

    public static function getLevelBanner(level: Rows.LevelRow2): h2d.Tile {
        var k: String = "textures/loadingScreens/" + level.id + ".png";
        var kNoBlood: String = "textures/loadingScreens/" + level.id + "_noblood.png";
        var res: h2d.Tile;
        if ((Main.ME == null || Main.ME.options.noBlood != false) && hxd.Res.get_loader().exists(kNoBlood)) {
            res = hxd.Res.load(kNoBlood).toTile();
            return res.sub(0, 0, 640, 180);
        }
        if (hxd.Res.get_loader().exists(k)) {
            res = hxd.Res.load(k).toTile();
            return res.sub(0, 0, 640, 180);
        }
        return null;
    }

    public static function getControlId(id: tool.MainKey): String {
        var name2: String;
        var gc3: GamePad;
        var gc4: GamePad;
        var isNX2: Bool;
        var autoDetect: Bool = true;
        if (Main.ME.options.overrideControlIconsController != 0) {
            autoDetect = false;
        }
        var isPS4: Bool = false;
        var isPS5: Bool = false;
        var isNX: Bool = false;
        var isNXPro: Bool = false;
        if (autoDetect) {
            var controller2: tool.Controller = Boot.ME.controller;
            if (controller2.gc != null && controller2.gc.device != null) {
                var gc2: GamePad;
                gc2 = controller2.gc;
                if (gc2.device == null) {
                    name2 = null;
                } else {
                    name2 = gc2.device.get_name();
                }
                isPS4 = name2.indexOf("PS4", null) >= 0;
            } else {
                isPS4 = false;
            }
            var controller3: tool.Controller = Boot.ME.controller;
            if (controller3.gc != null && controller3.gc.device != null) {
                gc3 = controller3.gc;
                if (gc3.device == null) {
                    name2 = null;
                } else {
                    name2 = gc3.device.get_name();
                }
                isPS5 = name2.indexOf("PS5", null) >= 0;
            } else {
                isPS5 = false;
            }
            var controller4: tool.Controller = Boot.ME.controller;
            if (controller4.gc != null && controller4.gc.device != null) {
                gc4 = controller4.gc;
                if (gc4.device == null) {
                    name2 = null;
                } else {
                    name2 = gc4.device.get_name();
                }
                isNX2 = (isNX = name2.indexOf("Nintendo Switch", null) >= 0);
            } else {
                isNX2 = (isNX = false);
            }
            isNXPro = isNX2;
        } else {
            var optionsOverrideControlIconsController: Int = Main.ME.options.overrideControlIconsController;
            switch (optionsOverrideControlIconsController) {
                case 2:
                    isPS4 = true;
                case 3:
                    isPS5 = true;
                case 4:
                    isNX = true;
                case 5:
                    isNX = isNXPro = true;
            }
        }
        var k: String;
        switch (id) {
            case MK_Gamepad(btn):
                k = isNX ? (btn == null ? "btnNone" : switch (cast(btn, Int)) {
                            case 0: "switchB";
                            case 1: "switchA";
                            case 2: "switchY";
                            case 3: "switchX";
                            case 4: "switchMinus";
                            case 5: "switchPlus";
                            case 6: "switchZl";
                            case 7: "switchZr";
                            case 8: "switchL";
                            case 9: "switchR";
                            case 10: "switchStickL";
                            case 11: "switchStickR";
                            case 12: (isNXPro ? "switchProDirUp" : "switchDirUpB");
                            case 13: (isNXPro ? "switchProDirDown" : "switchDirDownB");
                            case 14: (isNXPro ? "switchProDirLeft" : "switchDirLeftB");
                            case 15: (isNXPro ? "switchProDirRight" : "switchDirRightB");
                            case 16, 19, 22, 25: null;
                            case 17: "switchStickArrowLeft";
                            case 18: "switchStickArrowRight";
                            case 20: "switchStickArrowDown";
                            case 21: "switchStickArrowUp";
                            case 23: "switchStickRArrowLeft";
                            case 24: "switchStickRArrowRight";
                            case 26: "switchStickRArrowDown";
                            case 27: "switchStickRArrowUp";
                            default: "btnNone";
                        }) : (isPS4 ? (btn == null ? "btnNone" : switch (cast(btn, Int)) {
                                case 0: "ps4Cross";
                                case 1: "ps4Circle";
                                case 2: "ps4Square";
                                case 3: "ps4Triangle";
                                case 4: "ps4Share";
                                case 5: "ps4Options";
                                case 6: "ps4Lb";
                                case 7: "ps4Rb";
                                case 8: "ps4La";
                                case 9: "ps4Ra";
                                case 10: "ps4L3";
                                case 11: "ps4R3";
                                case 12: "ps4DpadUp";
                                case 13: "ps4DpadDown";
                                case 14: "ps4DpadLeft";
                                case 15: "ps4DpadRight";
                                case 16, 19, 22, 25: null;
                                case 17: "ps4StickLLeft";
                                case 18: "ps4StickLRight";
                                case 20: "ps4StickLDown";
                                case 21: "ps4StickLUp";
                                case 23: "ps4StickRLeft";
                                case 24: "ps4StickRRight";
                                case 26: "ps4StickRDown";
                                case 27: "ps4StickRUp";
                                default: "btnNone";
                            }) : (isPS5 ? (btn == null ? "btnNone" : switch (cast(btn, Int)) {
                                    case 0: "ps4Cross";
                                    case 1: "ps4Circle";
                                    case 2: "ps4Square";
                                    case 3: "ps4Triangle";
                                    case 4: "ps4Share";
                                    case 5: "ps5Options";
                                    case 6: "ps4Lb";
                                    case 7: "ps4Rb";
                                    case 8: "ps4La";
                                    case 9: "ps4Ra";
                                    case 10: "ps4L3";
                                    case 11: "ps4R3";
                                    case 12: "ps4DpadUp";
                                    case 13: "ps4DpadDown";
                                    case 14: "ps4DpadLeft";
                                    case 15: "ps4DpadRight";
                                    case 16, 19, 22, 25: null;
                                    case 17: "ps4StickLLeft";
                                    case 18: "ps4StickLRight";
                                    case 20: "ps4StickLDown";
                                    case 21: "ps4StickLUp";
                                    case 23: "ps4StickRLeft";
                                    case 24: "ps4StickRRight";
                                    case 26: "ps4StickRDown";
                                    case 27: "ps4StickRUp";
                                    default: "btnNone";
                                }) : (btn == null ? "btnNone" : switch (cast(btn, Int)) {
                                    case 0: "btnA";
                                    case 1: "btnB";
                                    case 2: "btnX";
                                    case 3: "btnY";
                                    case 4: "btnSelect";
                                    case 5: "btnStart";
                                    case 6: "btnLt";
                                    case 7: "btnRt";
                                    case 8: "btnLb";
                                    case 9: "btnRb";
                                    case 10: "stickLS";
                                    case 11: "stickRS";
                                    case 12: "xboxDpadUp";
                                    case 13: "xboxDpadDown";
                                    case 14: "xboxDpadLeft";
                                    case 15: "xboxDpadRight";
                                    case 16, 19, 22, 25: null;
                                    case 17: "StickLLeft";
                                    case 18: "StickLRight";
                                    case 20: "StickLDown";
                                    case 21: "StickLUp";
                                    case 23: "StickRLeft";
                                    case 24: "StickRRight";
                                    case 26: "StickRDown";
                                    case 27: "StickRUp";
                                    default: "btnNone";
                                })));
            case MK_Keyboard(key):
                k = (key == null ? "btnNone" : switch (cast(key, Int)) {
                        case 0: "mouseLeftClic";
                        case 1: "mouseRightClic";
                        case 2: "mouseMiddleClic";
                        case 3: "mousePrevious";
                        case 4: "mouseNext";
                        case 9: "keyboardTab";
                        case 16: "keyboardShift";
                        case 37: "keyboardArrowLeft";
                        case 38: "keyboardArrowUp";
                        case 39: "keyboardArrowRight";
                        case 40: "keyboardArrowDown";
                        default: null;
                    });
        }
        if (k != null && k != "btnNone") {
            switch (Main.ME.options.controlIconsType) {
                case 1:
                    k = "new_" + k;
                case 2:
                    k = "big_" + k;
                default:
            }
        }
        return k;
    }

    public static function getSprMob(id: String, glow: Bool = true): HSprite {
        var spr: HSprite = null;
        var nrmTex: h3d.mat.Texture = null;
        var infos: Rows.MobRow = Data.mob.byId.get(id);
        switch (id) {
            case "AggressiveZombie":
                var lib: SpriteLib = Assets.lib.get("atlas/AgressiveZombi.atlas");
                var hSprite: HSprite = lib.h_get("idle", 0.5, 0);
                spr = hSprite;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.AgressiveZombi0_n);
            case "AmazonBrutal":
                var lib2: SpriteLib = Assets.lib.get("atlas/ServanteC.atlas");
                var hSprite2: HSprite = lib2.h_get("idle", 0.5, 0);
                spr = hSprite2;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.ServanteC0_n);
            case "AmazonSurvival":
                var lib3: SpriteLib = Assets.lib.get("atlas/Servante.atlas");
                var hSprite3: HSprite = lib3.h_get("idle", 0.5, 0.5);
                spr = hSprite3;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Servante0_n);
            case "AmazonTactic":
                var lib4: SpriteLib = Assets.lib.get("atlas/ServanteB.atlas");
                var hSprite4: HSprite = lib4.h_get("idle", 0.5, 0);
                spr = hSprite4;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.ServanteB0_n);
            case "AnchorGuy":
                var lib5: SpriteLib = Assets.lib.get("atlas/AnchorBoy.atlas");
                var hSprite5: HSprite = lib5.h_get("idle", 0.5, 0.5);
                spr = hSprite5;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.AnchorBoy0_n);
            case "Arbiter":
                var lib6: SpriteLib = Assets.lib.get("atlas/arbiter.atlas");
                var hSprite6: HSprite = lib6.h_get("idle", 0.5, 0);
                spr = hSprite6;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.arbiter0_n);
            case "Archer":
                var lib7: SpriteLib = Assets.lib.get("atlas/skeletonArcher.atlas");
                var hSprite7: HSprite = lib7.h_get("idle", 0.5, 0);
                spr = hSprite7;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.skeletonArcher_n);
            case "AxeStatue":
                var lib8: SpriteLib = Assets.lib.get("atlas/Statue4.atlas");
                var hSprite8: HSprite = lib8.h_get("inactive", 0.5, 0.5);
                spr = hSprite8;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Statue40_n);
            case "AxeThrower":
                var lib9: SpriteLib = Assets.lib.get("atlas/axeKnight.atlas");
                var hSprite9: HSprite = lib9.h_get("idle", 0.5, 0);
                spr = hSprite9;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.axeKnight_n);
            case "BatDasher":
                var centerFactorX10: Null<Float> = 0.5;
                var centerFactorY10: Null<Float> = cast 0;
                var rpSmooth96: Null<Bool> = null;
                var rpParent96: h2d.Object = null;
                if (centerFactorY10 == null) {
                    centerFactorY10 = 0.0;
                }
                if (centerFactorX10 == null) {
                    centerFactorX10 = 0.0;
                }
                var hSprite10: HSprite = new HSprite(Assets.gameElements, "brigitte", 0, null);
                if (rpParent96 != null) {
                    rpParent96.addChild(hSprite10);
                }
                var pivot11: SpritePivot = hSprite10.pivot;
                pivot11.centerFactorX = cast(centerFactorX10, Float);
                pivot11.centerFactorY = cast(centerFactorY10, Float);
                pivot11.usingFactor = true;
                pivot11.isUndefined = false;
                if (rpSmooth96 != null) {
                    hSprite10.smooth = rpSmooth96;
                }
                spr = hSprite10;
            case "BatDasherPurple":
                var centerFactorX11: Null<Float> = 0.5;
                var centerFactorY11: Null<Float> = cast 0;
                var rpSmooth95: Null<Bool> = null;
                var rpParent95: h2d.Object = null;
                if (centerFactorY11 == null) {
                    centerFactorY11 = 0.0;
                }
                if (centerFactorX11 == null) {
                    centerFactorX11 = 0.0;
                }
                var hSprite11: HSprite = new HSprite(Assets.gameElements, "brigittePurple", 0, null);
                if (rpParent95 != null) {
                    rpParent95.addChild(hSprite11);
                }
                var pivot12: SpritePivot = hSprite11.pivot;
                pivot12.centerFactorX = cast(centerFactorX11, Float);
                pivot12.centerFactorY = cast(centerFactorY11, Float);
                pivot12.usingFactor = true;
                pivot12.isUndefined = false;
                if (rpSmooth95 != null) {
                    hSprite11.smooth = rpSmooth95;
                }
                spr = hSprite11;
            case "BatKamikaze":
                var centerFactorX12: Null<Float> = 0.5;
                var centerFactorY12: Null<Float> = cast 0;
                var rpSmooth94: Null<Bool> = null;
                var rpParent94: h2d.Object = null;
                if (centerFactorY12 == null) {
                    centerFactorY12 = 0.0;
                }
                if (centerFactorX12 == null) {
                    centerFactorX12 = 0.0;
                }
                var hSprite12: HSprite = new HSprite(Assets.gameElements, "doorBreaker", 0, null);
                if (rpParent94 != null) {
                    rpParent94.addChild(hSprite12);
                }
                var pivot13: SpritePivot = hSprite12.pivot;
                pivot13.centerFactorX = cast(centerFactorX12, Float);
                pivot13.centerFactorY = cast(centerFactorY12, Float);
                pivot13.usingFactor = true;
                pivot13.isUndefined = false;
                if (rpSmooth94 != null) {
                    hSprite12.smooth = rpSmooth94;
                }
                spr = hSprite12;
            case "Behemoth":
                var lib10: SpriteLib = Assets.lib.get("atlas/behemoth.atlas");
                var hSprite13: HSprite = lib10.h_get("behemothWalkIdleA", 0.5, 0);
                spr = hSprite13;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.behemoth0_n);
            case "Blobby":
                var lib11: SpriteLib = Assets.lib.get("atlas/blobby.atlas");
                var hSprite14: HSprite = lib11.h_get("idle", 0.5, 0);
                spr = hSprite14;
            case "Blowgunner":
                var lib12: SpriteLib = Assets.lib.get("atlas/Blowgunner.atlas");
                var hSprite15: HSprite = lib12.h_get("idle", 0.5, 0);
                spr = hSprite15;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Blowgunner0_n);
            case "BoilerRoom":
                var lib13: SpriteLib = Assets.lib.get("atlas/boilerroom.atlas");
                var hSprite16: HSprite = lib13.h_get("idle", 0.5, 0.5);
                spr = hSprite16;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.boilerroom_n);
            case "Bomber":
                var lib14: SpriteLib = Assets.lib.get("atlas/Bomber.atlas");
                var hSprite17: HSprite = lib14.h_get("idle", 0.5, 0);
                spr = hSprite17;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Bomber0_n);
            case "BoneThrower":
                var lib15: SpriteLib = Assets.lib.get("atlas/BoneThrower.atlas");
                var hSprite18: HSprite = lib15.h_get("idle", 0.5, 0);
                spr = hSprite18;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.BoneThrower0_n);
            case "BootlegBowman":
                var lib16: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedBow.atlas");
                var hSprite19: HSprite = lib16.h_get("idle", 0.5, 0);
                spr = hSprite19;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.BootlegBeheadedBow0_n);
            case "BootlegHomunculus", "BootlegRandom":
                var lib17: SpriteLib = Assets.lib.get("atlas/BootlegBeheaded.atlas");
                var hSprite20: HSprite = lib17.h_get("idle", 0.5, 0);
                spr = hSprite20;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.BootlegBeheaded0_n);
            case "BootlegShovelman":
                var lib18: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedShovel.atlas");
                var hSprite21: HSprite = lib18.h_get("idle", 0.5, 0);
                spr = hSprite21;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.BootlegBeheadedShovel0_n);
            case "BootlegSwordsman":
                var lib19: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedSword.atlas");
                var hSprite22: HSprite = lib19.h_get("idle", 0.5, 0);
                spr = hSprite22;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.BootlegBeheadedSword0_n);
            case "Buer":
                var lib20: SpriteLib = Assets.lib.get("atlas/buer.atlas");
                var hSprite23: HSprite = lib20.h_get("Walk", 0.5, 0);
                spr = hSprite23;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.buer0_n);
            case "CastleKnight":
                var lib21: SpriteLib = Assets.lib.get("atlas/basher.atlas");
                var hSprite24: HSprite = lib21.h_get("idle", 0.5, 0);
                spr = hSprite24;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.basher_n);
            case "ClusterGrenader":
                var lib22: SpriteLib = Assets.lib.get("atlas/grenadierCluster.atlas");
                var hSprite25: HSprite = lib22.h_get("idle", 0.5, 0);
                spr = hSprite25;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.grenadierCluster_n);
            case "Comboter":
                var lib23: SpriteLib = Assets.lib.get("atlas/comboter.atlas");
                var hSprite26: HSprite = lib23.h_get("idle", 0.5, 0);
                spr = hSprite26;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.comboter_n);
            case "CrossbowMan":
                var lib24: SpriteLib = Assets.lib.get("atlas/CrossbowMan.atlas");
                var hSprite27: HSprite = lib24.h_get("idle", 0.5, 0);
                spr = hSprite27;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.CrossbowMan0_n);
            case "Curser":
                var lib25: SpriteLib = Assets.lib.get("atlas/Curser.atlas");
                var hSprite28: HSprite = lib25.h_get("idle", 0.5, 0);
                spr = hSprite28;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Curser0_n);
            case "Death":
                var lib26: SpriteLib = Assets.lib.get("atlas/Gardener.atlas");
                var hSprite29: HSprite = lib26.h_get("idle", 0.5, 0);
                spr = hSprite29;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Gardener0_n);
            case "DeathMage":
                var lib27: SpriteLib = Assets.lib.get("atlas/deathMage.atlas");
                var hSprite30: HSprite = lib27.h_get("idle", 0.5, 0);
                spr = hSprite30;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.deathMage0_n);
            case "Defender":
                var lib28: SpriteLib = Assets.lib.get("atlas/defender.atlas");
                var hSprite31: HSprite = lib28.h_get("idle", 0.5, 0);
                spr = hSprite31;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.defender0_n);
            case "Demon":
                var lib29: SpriteLib = Assets.lib.get("atlas/Demon.atlas");
                var hSprite32: HSprite = lib29.h_get("idle", 0.5, 0);
                spr = hSprite32;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Demon0_n);
            case "Dooku":
                var lib30: SpriteLib = Assets.lib.get("atlas/DookuHumanoid.atlas");
                var hSprite33: HSprite = lib30.h_get("idle", 0.5, 0);
                spr = hSprite33;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.DookuHumanoid0_n);
            case "DookuBeast":
                var lib31: SpriteLib = Assets.lib.get("atlas/behemoth.atlas");
                var hSprite34: HSprite = lib31.h_get("behemothWalkIdleA", 0.5, 0);
                spr = hSprite34;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.behemoth0_n);
            case "DoomBringer":
                var lib32: SpriteLib = Assets.lib.get("atlas/DoomBringer.atlas");
                var hSprite35: HSprite = lib32.h_get("idle", 0.5, 0);
                spr = hSprite35;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.DoomBringer0_n);
            case "Duelist":
                var lib33: SpriteLib = Assets.lib.get("atlas/Duelist.atlas");
                var hSprite36: HSprite = lib33.h_get("idle", 0.5, 0);
                spr = hSprite36;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Duelist0_n);
            case "Earthquaker":
                var lib34: SpriteLib = Assets.lib.get("atlas/earthquaker.atlas");
                var hSprite37: HSprite = lib34.h_get("idle", 0.5, 0);
                spr = hSprite37;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.earthquaker0_n);
            case "EliteSideKick":
                var lib35: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
                var hSprite38: HSprite = lib35.h_get("idle", 0.5, 0);
                spr = hSprite38;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.zombie0_n);
            case "Enforcer":
                var lib36: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
                var hSprite39: HSprite = lib36.h_get("idle", 0.5, 0);
                spr = hSprite39;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Enforcer0_n);
            case "FatZombie":
                var lib37: SpriteLib = Assets.lib.get("atlas/FatZombie.atlas");
                var hSprite40: HSprite = lib37.h_get("idle", 0.5, 0);
                spr = hSprite40;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.FatZombie0_n);
            case "Fly":
                var lib38: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
                var hSprite41: HSprite = lib38.h_get("fly", 0.5, 0);
                spr = hSprite41;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.macFly_n);
            case "FlyZombie":
                var lib39: SpriteLib = Assets.lib.get("atlas/immortalZombie.atlas");
                var hSprite42: HSprite = lib39.h_get("idle", 0.5, 0);
                spr = hSprite42;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.immortalZombie_n);
            case "Fogger":
                var lib40: SpriteLib = Assets.lib.get("atlas/fogger.atlas");
                var hSprite43: HSprite = lib40.h_get("idle", 0.5, 0);
                spr = hSprite43;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.fogger_n);
            case "Fugitive":
                var lib41: SpriteLib = Assets.lib.get("atlas/Fugitive.atlas");
                var hSprite44: HSprite = lib41.h_get("idle", 0.5, 0);
                spr = hSprite44;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Fugitive0_n);
            case "GardenerBoss":
                var lib42: SpriteLib = Assets.lib.get("atlas/Gardener.atlas");
                var hSprite45: HSprite = lib42.h_get("idle", 0.5, 0);
                spr = hSprite45;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Gardener0_n);
            case "Beholder", "BeholderTtcl", "GenericEliteInfos", "SewerTtcl":
            case "Giant":
            case "GoldenBatKamikaze":
                var centerFactorX46: Null<Float> = 0.5;
                var centerFactorY46: Null<Float> = cast 0;
                var rpSmooth60: Null<Bool> = null;
                var rpParent60: h2d.Object = null;
                if (centerFactorY46 == null) {
                    centerFactorY46 = 0.0;
                }
                if (centerFactorX46 == null) {
                    centerFactorX46 = 0.0;
                }
                var hSprite46: HSprite = new HSprite(Assets.gameElements, "doorBreakerGolden", 0, null);
                if (rpParent60 != null) {
                    rpParent60.addChild(hSprite46);
                }
                var pivot47: SpritePivot = hSprite46.pivot;
                pivot47.centerFactorX = cast(centerFactorX46, Float);
                pivot47.centerFactorY = cast(centerFactorY46, Float);
                pivot47.usingFactor = true;
                pivot47.isUndefined = false;
                if (rpSmooth60 != null) {
                    hSprite46.smooth = rpSmooth60;
                }
                spr = hSprite46;
            case "Golem":
                var lib43: SpriteLib = Assets.lib.get("atlas/golem.atlas");
                var hSprite47: HSprite = lib43.h_get("Idle", 0.5, 0);
                spr = hSprite47;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.golem_n);
            case "Grenader":
                var lib44: SpriteLib = Assets.lib.get("atlas/grenadier.atlas");
                var hSprite48: HSprite = lib44.h_get("idle", 0.5, 0);
                spr = hSprite48;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.grenadier_n);
            case "Hammer":
                var lib45: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
                var hSprite49: HSprite = lib45.h_get("idle", 0.5, 0);
                spr = hSprite49;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.hammer_n);
            case "Harpy":
                var lib46: SpriteLib = Assets.lib.get("atlas/Harpy.atlas");
                var hSprite50: HSprite = lib46.h_get("idle", 0.5, 0);
                spr = hSprite50;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Harpy0_n);
            case "HauntedArmor":
                var lib47: SpriteLib = Assets.lib.get("atlas/HauntedArmor.atlas");
                var hSprite51: HSprite = lib47.h_get("idle", 0.5, 0);
                spr = hSprite51;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.HauntedArmor0_n);
            case "Hooker":
                var lib48: SpriteLib = Assets.lib.get("atlas/hooker.atlas");
                var hSprite52: HSprite = lib48.h_get("idle", 0.5, 0);
                spr = hSprite52;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.hooker_n);
            case "Hurler":
                var lib49: SpriteLib = Assets.lib.get("atlas/Hurler.atlas");
                var hSprite53: HSprite = lib49.h_get("idle", 0.5, 0);
                spr = hSprite53;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Hurler0_n);
            case "Imp":
                var lib50: SpriteLib = Assets.lib.get("atlas/Imp.atlas");
                var hSprite54: HSprite = lib50.h_get("idle", 0.5, 0.5);
                spr = hSprite54;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Imp0_n);
            case "JavelinSnake":
                var lib51: SpriteLib = Assets.lib.get("atlas/Serpent.atlas");
                var hSprite55: HSprite = lib51.h_get("idle", 0.5, 0);
                spr = hSprite55;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Serpent0_n);
            case "KingsFinger":
                var lib52: SpriteLib = Assets.lib.get("atlas/fingerOfTheKing.atlas");
                var hSprite56: HSprite = lib52.h_get("idle", 0.5, 0);
                spr = hSprite56;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.fingerOfTheKing0_n);
            case "KunaiMaster":
                var lib53: SpriteLib = Assets.lib.get("atlas/kunai.atlas");
                var hSprite57: HSprite = lib53.h_get("idle", 0.5, 0);
                spr = hSprite57;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.kunai0_n);
            case "Lancer":
                var lib54: SpriteLib = Assets.lib.get("atlas/lancer.atlas");
                var hSprite58: HSprite = lib54.h_get("idle", 0.5, 0);
                spr = hSprite58;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.lancer_n);
            case "LancerPurple":
                var lib55: SpriteLib = Assets.lib.get("atlas/lancerPurple.atlas");
                var hSprite59: HSprite = lib55.h_get("idle", 0.5, 0);
                spr = hSprite59;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.lancerPurple0_n);
            case "LeapingDuelyst":
                var lib56: SpriteLib = Assets.lib.get("atlas/leapingDuelyst.atlas");
                var hSprite60: HSprite = lib56.h_get("idle", 0.5, 0);
                spr = hSprite60;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.leapingDuelyst_n);
            case "Librarian":
                var lib57: SpriteLib = Assets.lib.get("atlas/Librarian.atlas");
                var hSprite61: HSprite = lib57.h_get("idle", 0.5, 0);
                spr = hSprite61;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Librarian0_n);
            case "Mage360":
                var lib58: SpriteLib = Assets.lib.get("atlas/mago360.atlas");
                var hSprite62: HSprite = lib58.h_get("idle", 0.5, 0);
                spr = hSprite62;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.mago360_n);
            case "Medusa":
                var lib59: SpriteLib = Assets.lib.get("atlas/Medusa.atlas");
                var hSprite63: HSprite = lib59.h_get("Idle", 0.5, 0);
                spr = hSprite63;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Medusa0_n);
            case "Merman":
                var lib60: SpriteLib = Assets.lib.get("atlas/Merman.atlas");
                var hSprite64: HSprite = lib60.h_get("idle", 0.5, 0);
                spr = hSprite64;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Merman0_n);
            case "Mimic":
                var lib61: SpriteLib = Assets.lib.get("atlas/Mimic.atlas");
                var hSprite65: HSprite = lib61.h_get("idle", 0.5, 0);
                spr = hSprite65;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Mimic0_n);
            case "MiniWerewolf":
                var lib62: SpriteLib = Assets.lib.get("atlas/werewolf.atlas");
                var hSprite66: HSprite = lib62.h_get("idle", 0.5, 0);
                spr = hSprite66;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.werewolf0_n);
            case "Minimoth":
                var lib63: SpriteLib = Assets.lib.get("atlas/Minimoth.atlas");
                var hSprite67: HSprite = lib63.h_get("idle", 0.5, 0);
                spr = hSprite67;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Minimoth0_n);
            case "Necromant":
                var lib64: SpriteLib = Assets.lib.get("atlas/Necromant.atlas");
                var hSprite68: HSprite = lib64.h_get("idle", 0.5, 0);
                spr = hSprite68;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Necromant0_n);
            case "Ninja":
                var lib65: SpriteLib = Assets.lib.get("atlas/ninja.atlas");
                var hSprite69: HSprite = lib65.h_get("idle", 0.5, 0);
                spr = hSprite69;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.ninja_n);
            case "OrbLauncher":
                var lib66: SpriteLib = Assets.lib.get("atlas/rockLauncher.atlas");
                var hSprite70: HSprite = lib66.h_get("idle", 0.5, 0);
                spr = hSprite70;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.rockLauncher_n);
            case "PirateChief":
                var lib67: SpriteLib = Assets.lib.get("atlas/pirate.atlas");
                var hSprite71: HSprite = lib67.h_get("idle", 0.5, 0);
                spr = hSprite71;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.pirate_n);
            case "Pitcher":
                var lib68: SpriteLib = Assets.lib.get("atlas/Laurel.atlas");
                var hSprite72: HSprite = lib68.h_get("idle", 0.5, 0);
                spr = hSprite72;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Laurel0_n);
            case "Rampager":
                var lib69: SpriteLib = Assets.lib.get("atlas/Rampager.atlas");
                var hSprite73: HSprite = lib69.h_get("idle", 0.5, 0);
                spr = hSprite73;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Rampager0_n);
            case "Rat":
                var lib70: SpriteLib = Assets.lib.get("atlas/Rat.atlas");
                var hSprite74: HSprite = lib70.h_get("idle", 0.5, 0);
                spr = hSprite74;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Rat0_n);
            case "Runner":
                var lib71: SpriteLib = Assets.lib.get("atlas/heroTracker.atlas");
                var hSprite75: HSprite = lib71.h_get("idle", 0.5, 0);
                spr = hSprite75;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.heroTracker_n);
            case "S_Fly":
                var lib72: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
                var hSprite76: HSprite = lib72.h_get("fly", 0.5, 0);
                spr = hSprite76;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.macFly_n);
                var value: Null<Float> = 0.7;
                if (value == null) {
                    value = 1.0;
                }
                var sprColor: h3d.Vector = spr.color;
                var value2: Null<Float> = value;
                if (value == null) {
                    value2 = 1.0;
                }
                var color: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 3509645;
                sprColor.x = (color >> 16 & 255) / 255.0;
                sprColor.y = (color >> 8 & 255) / 255.0;
                sprColor.z = (color & 255) / 255.0;
                sprColor.w = (color >>> 24) / 255.0;
                var value3: Null<Float> = 0.7;
                var value4: Null<Float> = null;
                if (value3 == null) {
                    value3 = 1.0;
                }
                if (value4 == null) {
                    value4 = 1.0 - cast(value3, Float);
                }
                var red = 53;
                var green = 141;
                var blue = 141;
                var value5: Float = cast(value3, Float) * red / 255.0;
                var value6: Float = cast(value3, Float) * green / 255.0;
                var value7: Float = cast(value3, Float) * blue / 255.0;
                spr.set_colorMatrix(h3d.Matrix.L([cast(value4, Float) + value5, value6, value7, 0.0, value5, cast(value4, Float) + value6, value7, 0.0, value5, value6, cast(value4, Float) + value7, 0.0, 0.0, 0.0, 0.0, 1.0]));
            case "S_ProtectorMushroom":
                var lib73: SpriteLib = Assets.lib.get("atlas/Hardypet.atlas");
                var hSprite77: HSprite = lib73.h_get("idle", 0.5, 0);
                spr = hSprite77;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Hardypet0_n);
            case "S_WallEggWorm":
                var centerFactorX78: Null<Float> = 0.5;
                var centerFactorY78: Null<Float> = cast 0;
                var rpSmooth28: Null<Bool> = null;
                var rpParent28: h2d.Object = null;
                if (centerFactorY78 == null) {
                    centerFactorY78 = 0.0;
                }
                if (centerFactorX78 == null) {
                    centerFactorX78 = 0.0;
                }
                var hSprite78: HSprite = new HSprite(Assets.gameElements, "redWorm", 0, null);
                if (rpParent28 != null) {
                    rpParent28.addChild(hSprite78);
                }
                var pivot79: SpritePivot = hSprite78.pivot;
                pivot79.centerFactorX = cast(centerFactorX78, Float);
                pivot79.centerFactorY = cast(centerFactorY78, Float);
                pivot79.usingFactor = true;
                pivot79.isUndefined = false;
                if (rpSmooth28 != null) {
                    hSprite78.smooth = rpSmooth28;
                }
                spr = hSprite78;
            case "S_Worm":
                var centerFactorX79: Null<Float> = 0.5;
                var centerFactorY79: Null<Float> = cast 0;
                var rpSmooth27: Null<Bool> = null;
                var rpParent27: h2d.Object = null;
                if (centerFactorY79 == null) {
                    centerFactorY79 = 0.0;
                }
                if (centerFactorX79 == null) {
                    centerFactorX79 = 0.0;
                }
                var hSprite79: HSprite = new HSprite(Assets.gameElements, "worm", 0, null);
                if (rpParent27 != null) {
                    rpParent27.addChild(hSprite79);
                }
                var pivot80: SpritePivot = hSprite79.pivot;
                pivot80.centerFactorX = cast(centerFactorX79, Float);
                pivot80.centerFactorY = cast(centerFactorY79, Float);
                pivot80.usingFactor = true;
                pivot80.isUndefined = false;
                if (rpSmooth27 != null) {
                    hSprite79.smooth = rpSmooth27;
                }
                spr = hSprite79;
            case "S_ZombieFly":
                var lib74: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
                var hSprite80: HSprite = lib74.h_get("fly", 0.5, 0);
                spr = hSprite80;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.macFly_n);
                var value8: Null<Float> = 0.7;
                if (value8 == null) {
                    value8 = 1.0;
                }
                var sprColor2: h3d.Vector = spr.color;
                var value9: Null<Float> = value8;
                if (value8 == null) {
                    value9 = 1.0;
                }
                var color2: Int = Std.int(cast(value9, Float) * 255.0) << 24 | 11577190;
                sprColor2.x = (color2 >> 16 & 255) / 255.0;
                sprColor2.y = (color2 >> 8 & 255) / 255.0;
                sprColor2.z = (color2 & 255) / 255.0;
                sprColor2.w = (color2 >>> 24) / 255.0;
                var value10: Null<Float> = 0.7;
                var value11: Null<Float> = null;
                if (value10 == null) {
                    value10 = 1.0;
                }
                if (value11 == null) {
                    value11 = 1.0 - cast(value10, Float);
                }
                var red = 176;
                var green = 167;
                var blue = 102;
                var value12: Float = cast(value10, Float) * red / 255.0;
                var value13: Float = cast(value10, Float) * green / 255.0;
                var value14: Float = cast(value10, Float) * blue / 255.0;
                spr.set_colorMatrix(h3d.Matrix.L([cast(value11, Float) + value12, value13, value14, 0.0, value12, cast(value11, Float) + value13, value14, 0.0, value12, value13, cast(value11, Float) + value14, 0.0, 0.0, 0.0, 0.0, 1.0]));
            case "Samurai":
                var lib75: SpriteLib = Assets.lib.get("atlas/Samurai.atlas");
                var hSprite81: HSprite = lib75.h_get("idle", 0.5, 0);
                spr = hSprite81;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Samurai0_n);
            case "Scarecrow":
                var centerFactorX82: Null<Float> = 0.5;
                var centerFactorY82: Null<Float> = cast 0;
                var rpSmooth24: Null<Bool> = null;
                var rpParent24: h2d.Object = null;
                if (centerFactorY82 == null) {
                    centerFactorY82 = 0.0;
                }
                if (centerFactorX82 == null) {
                    centerFactorX82 = 0.0;
                }
                var hSprite82: HSprite = new HSprite(Assets.gameElements, "scareCrow", 0, null);
                if (rpParent24 != null) {
                    rpParent24.addChild(hSprite82);
                }
                var pivot83: SpritePivot = hSprite82.pivot;
                pivot83.centerFactorX = cast(centerFactorX82, Float);
                pivot83.centerFactorY = cast(centerFactorY82, Float);
                pivot83.usingFactor = true;
                pivot83.isUndefined = false;
                if (rpSmooth24 != null) {
                    hSprite82.smooth = rpSmooth24;
                }
                spr = hSprite82;
            case "Scorpio":
                var lib76: SpriteLib = Assets.lib.get("atlas/spitter.atlas");
                var hSprite83: HSprite = lib76.h_get("idle", 0.5, 0);
                spr = hSprite83;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.spitter_n);
            case "Shield":
                var lib77: SpriteLib = Assets.lib.get("atlas/zombieShield.atlas");
                var hSprite84: HSprite = lib77.h_get("idle", 0.5, 0);
                spr = hSprite84;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.zombieShield_n);
            case "Shielder":
                var centerFactorX85: Null<Float> = 0.5;
                var centerFactorY85: Null<Float> = cast 0;
                var rpSmooth21: Null<Bool> = null;
                var rpParent21: h2d.Object = null;
                if (centerFactorY85 == null) {
                    centerFactorY85 = 0.0;
                }
                if (centerFactorX85 == null) {
                    centerFactorX85 = 0.0;
                }
                var hSprite85: HSprite = new HSprite(Assets.gameElements, "shielder", 0, null);
                if (rpParent21 != null) {
                    rpParent21.addChild(hSprite85);
                }
                var pivot86: SpritePivot = hSprite85.pivot;
                pivot86.centerFactorX = cast(centerFactorX85, Float);
                pivot86.centerFactorY = cast(centerFactorY85, Float);
                pivot86.usingFactor = true;
                pivot86.isUndefined = false;
                if (rpSmooth21 != null) {
                    hSprite85.smooth = rpSmooth21;
                }
                spr = hSprite85;
            case "Shocker":
                var lib78: SpriteLib = Assets.lib.get("atlas/shocker.atlas");
                var hSprite86: HSprite = lib78.h_get("idle", 0.5, 0);
                spr = hSprite86;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.shocker_n);
            case "ShopMimic":
                var lib79: SpriteLib = Assets.lib.get("atlas/ShopMimic.atlas");
                var hSprite87: HSprite = lib79.h_get("idle", 0.5, 0);
                spr = hSprite87;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.ShopMimic0_n);
            case "SoreLooser":
                var lib80: SpriteLib = Assets.lib.get("atlas/soreLooser.atlas");
                var hSprite88: HSprite = lib80.h_get("idle", 0.5, 0);
                spr = hSprite88;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.soreLooser0_n);
            case "Spawner":
                var centerFactorX89: Null<Float> = 0.5;
                var centerFactorY89: Null<Float> = cast 0;
                var rpSmooth17: Null<Bool> = null;
                var rpParent17: h2d.Object = null;
                if (centerFactorY89 == null) {
                    centerFactorY89 = 0.0;
                }
                if (centerFactorX89 == null) {
                    centerFactorX89 = 0.0;
                }
                var hSprite89: HSprite = new HSprite(Assets.gameElements, "spawnerCenter", 0, null);
                if (rpParent17 != null) {
                    rpParent17.addChild(hSprite89);
                }
                var pivot90: SpritePivot = hSprite89.pivot;
                pivot90.centerFactorX = cast(centerFactorX89, Float);
                pivot90.centerFactorY = cast(centerFactorY89, Float);
                pivot90.usingFactor = true;
                pivot90.isUndefined = false;
                if (rpSmooth17 != null) {
                    hSprite89.smooth = rpSmooth17;
                }
                spr = hSprite89;
            case "Spawnling":
                var lib81: SpriteLib = Assets.lib.get("atlas/limon.atlas");
                var hSprite90: HSprite = lib81.h_get("idle", 0.5, 0);
                spr = hSprite90;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.limon_n);
            case "SpikedSatyr":
                var lib82: SpriteLib = Assets.lib.get("atlas/satyrSpike.atlas");
                var hSprite91: HSprite = lib82.h_get("idle", 0.5, 0);
                spr = hSprite91;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.satyrSpike_n);
            case "Spiker":
                var lib83: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");
                var hSprite92: HSprite = lib83.h_get("idle", 0.5, 0);
                spr = hSprite92;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.mushroom_n);
            case "Spinner":
                var lib84: SpriteLib = Assets.lib.get("atlas/spinner.atlas");
                var hSprite93: HSprite = lib84.h_get("idle", 0.5, 0);
                spr = hSprite93;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.spinner_n);
            case "StompSkeleton":
                var lib85: SpriteLib = Assets.lib.get("atlas/StompSkeleton.atlas");
                var hSprite94: HSprite = lib85.h_get("idle", 0.5, 0);
                spr = hSprite94;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.StompSkeleton0_n);
            case "Stomper":
                var lib86: SpriteLib = Assets.lib.get("atlas/stomper.atlas");
                var hSprite95: HSprite = lib86.h_get("idle", 0.5, 0);
                spr = hSprite95;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.stomper0_n);
            case "ThrowableMushroom":
                var lib87: SpriteLib = Assets.lib.get("atlas/Hardy.atlas");
                var hSprite96: HSprite = lib87.h_get("idle", 0.5, 0);
                spr = hSprite96;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Hardy0_n);
            case "Tick":
                var lib88: SpriteLib = Assets.lib.get("atlas/Tick.atlas");
                var hSprite97: HSprite = lib88.h_get("idle", 0.5, 0);
                spr = hSprite97;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.Tick0_n);
            case "TimeKeeper":
                var lib89: SpriteLib = Assets.lib.get("atlas/timeKeeper.atlas");
                var hSprite98: HSprite = lib89.h_get("idle", 0.5, 0);
                spr = hSprite98;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.timeKeeper0_n);
            case "TimeKeeperBot":
                var lib90: SpriteLib = Assets.lib.get("atlas/TimeKeeperBot.atlas");
                var hSprite99: HSprite = lib90.h_get("idle", 0.5, 0);
                spr = hSprite99;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.TimeKeeperBot0_n);
            case "U28_Steal":
                var lib91: SpriteLib = Assets.lib.get("atlas/guillainThief.atlas");
                var hSprite100: HSprite = lib91.h_get("idle", 0.5, 0);
                spr = hSprite100;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.zombie0_n);
            case "U28_VacuumCleaner":
                var lib92: SpriteLib = Assets.lib.get("atlas/GoldGorgerSmall.atlas");
                var hSprite101: HSprite = lib92.h_get("Idle", 0.5, 0);
                spr = hSprite101;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.golem_n);
            case "Werewolf":
                var lib93: SpriteLib = Assets.lib.get("atlas/werewolf.atlas");
                var hSprite102: HSprite = lib93.h_get("idle", 0.5, 0);
                spr = hSprite102;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.werewolf0_n);
            case "Worm":
                var lib94: SpriteLib = Assets.lib.get("atlas/unstableWorm.atlas");
                var hSprite103: HSprite = lib94.h_get("idle", 0.5, 0);
                spr = hSprite103;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.unstableWorm_n);
            case "WormZombie":
                var lib95: SpriteLib = Assets.lib.get("atlas/zombieWorm.atlas");
                var hSprite104: HSprite = lib95.h_get("idle", 0.5, 0);
                spr = hSprite104;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.zombieWorm_n);
            case "Zombie":
                var lib96: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
                var hSprite105: HSprite = lib96.h_get("idle", 0.5, 0);
                spr = hSprite105;
                nrmTex = ImageExtender.toNormalMap(hxd.Res.atlas.zombie0_n);
            default:
                spr = new HSprite(null, null);
                nrmTex = null;
                spr.rawTile = h2d.Tile.fromColor(16711935, 48, 48, null, null);
                tool.log.LogUtils.logError("" + id + " is not handle in this case because you forgot it or it's still in WIP section", cast { fileName: "src/Assets.hx", lineNumber: 1447, className: "Assets", methodName: "getSprMob" });
        }
        if (spr != null && spr.lib != null) {
            var rpLib2776 = spr.lib;
            var rpFrame2776 = 0;
            if (rpFrame2776 >= 0 && rpLib2776.groups.exists("idle") && (rpLib2776.groups.get("idle") : LibGroup).frames.length > rpFrame2776) {
                spr.get_anim().play("idle", null, null).loop(null);
            } else {
                var rpLib2779 = spr.lib;
                var rpFrame2779 = 0;
                if (rpFrame2779 >= 0 && rpLib2779.groups.exists("Idle") && (rpLib2779.groups.get("Idle") : LibGroup).frames.length > rpFrame2779) {
                    spr.get_anim().play("Idle", null, null).loop(null);
                } else {
                    var rpLib2782 = spr.lib;
                    var rpFrame2782 = 0;
                    if (rpFrame2782 >= 0 && rpLib2782.groups.exists("fly") && (rpLib2782.groups.get("fly") : LibGroup).frames.length > rpFrame2782) {
                        spr.get_anim().play("fly", null, null).loop(null);
                    } else {
                        var rpLib2785 = spr.lib;
                        var rpFrame2785 = 0;
                        if (rpFrame2785 >= 0 && rpLib2785.groups.exists("heroTrackerIdleA") && (rpLib2785.groups.get("heroTrackerIdleA") : LibGroup).frames.length > rpFrame2785) {
                            spr.get_anim().play("heroTrackerIdleA", null, null).loop(null);
                        } else {
                            var rpLib2788 = spr.lib;
                            var rpFrame2788 = 0;
                            if (rpFrame2788 >= 0 && rpLib2788.groups.exists("behemothWalkIdleA") && (rpLib2788.groups.get("behemothWalkIdleA") : LibGroup).frames.length > rpFrame2788) {
                                spr.get_anim().play("behemothWalkIdleA", null, null).loop(null);
                            }
                        }
                    }
                }
            }
            (cast spr.addShader(new DirLighted()) : DirLighted);
            if (nrmTex != null) {
                (cast spr.addShader(new NormalMap(nrmTex)) : NormalMap);
            }
            if (glow && infos.glowInnerColor != null) {
                var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [cast { inner: cast(infos.glowInnerColor, Int), outer: infos.glowOuterColor }];
                var glowShader: GlowKey = (cast spr.getShader(GlowKey) : GlowKey);
                if (glowShader == null) {
                    glowShader = new GlowKey(null);
                    (cast spr.addShader(glowShader) : GlowKey);
                }
                glowShader.setGlowDatas(colorsData);
            }
        }
        return spr;
    }

    public static var backFramesCache: haxe.ds.StringMap<Dynamic>;

    public static function initBackFramesCache(): Void {
        Assets.backFramesCache = new haxe.ds.StringMap<Dynamic>();
        var all:Array<{ var animId: String; var modes: Array<{ var endFrame: Int; var mode: Int; var startFrame: Int; }>; }> = cast Data.backFrames.all;
        var i = 0;
        while (i < all.length) {
            var e = all[i++];
            var modesList: haxe.Constraints.IMap<Dynamic, Array<{ var end: Int; var start: Int; }>> = new haxe.ds.IntMap<Array<{ var end: Int; var start: Int; }>>();
            var modes = e.modes;
            var j = 0;
            while (j < modes.length) {
                var mode = modes[j++];
                if (modesList.get(mode.mode) == null) {
                    modesList.set(mode.mode, [{ start: mode.startFrame, end: mode.endFrame == 0 ? 999 : mode.endFrame }]);
                } else {
                    var windows = modesList.get(mode.mode);
                    windows.push({ start: mode.startFrame, end: mode.endFrame == 0 ? 999 : mode.endFrame });
                    modesList.set(mode.mode, windows);
                }
            }
            Assets.backFramesCache.set(e.animId, modesList);
        }
    }

    public static function checkBackFrames(spr: HSprite, mode: Int): Bool {
        if (Assets.backFramesCache == null) {
            Assets.initBackFramesCache();
        }
        var windowsInfoByModeId: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; } = Assets.backFramesCache.get(spr.groupName);
        if (windowsInfoByModeId == null) {
            return false;
        }
        var modeInfo: Array<{ var end: Int; var start: Int; }> = windowsInfoByModeId.get(mode);
        if (modeInfo == null) {
            return false;
        }
        for (window in modeInfo) {
            var anim: AnimManager;
            anim = spr.get_anim();
            var animCursor: Int;
            if (!anim.destroyed && anim.stack.length > 0 || anim.spr.frame != anim.spr.totalFrames() - 1) {
                if (!anim.destroyed && anim.stack.length > 0) {
                    animCursor = anim.stack[0].animCursor;
                } else {
                    animCursor = 0;
                }
            } else {
                animCursor = anim.spr.totalFrames() - 1;
            }
            var flag: Bool;
            if (animCursor >= window.start) {
                var anim2: AnimManager;
                anim2 = spr.get_anim();
                var animCursor2: Int;
                if (!anim2.destroyed && anim2.stack.length > 0 || anim2.spr.frame != anim2.spr.totalFrames() - 1) {
                    if (!anim2.destroyed && anim2.stack.length > 0) {
                        animCursor2 = anim2.stack[0].animCursor;
                    } else {
                        animCursor2 = 0;
                    }
                } else {
                    animCursor2 = anim2.spr.totalFrames() - 1;
                }
                flag = animCursor2 <= window.end;
            } else {
                flag = false;
            }
            if (flag) {
                return true;
            }
        }
        return false;
    }
}

class AssetsLibManager {
    public var cache: haxe.ds.StringMap<Dynamic>;
    public var levelCache: haxe.ds.StringMap<Dynamic>;
    public var acache: Array<SpriteLib>;
    public var shouldLoad: Bool;

    public function new() {
        this.shouldLoad = true;
        this.cache = new haxe.ds.StringMap<Dynamic>();
        this.levelCache = new haxe.ds.StringMap<Dynamic>();
        this.acache = ([] : Array<SpriteLib>);
    }

    public function preventAutoDispose(): Void {
        for (lib in this.acache) {
            lib.preventAutoDispose();
        }
    }

    public function resetUsed(): Void {
        var o: { function hasNext(): Bool; function next(): { var lib: SpriteLib; var used: Bool; }; } = this.cache.iterator();
        while (o.hasNext()) {
            var o: { var lib: SpriteLib; var used: Bool; } = o.next();
            o.used = false;
        }
        var o2: { function hasNext(): Bool; function next(): { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; }; } = this.levelCache.iterator();
        while (o2.hasNext()) {
            var o: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; } = o2.next();
            o.used = false;
        }
        this.shouldLoad = true;
    }

    public function reloadCache(exceptions: Array<String>): Void {
        var usedGnlAssets = new hl.types.ArrayObj();
        var key = this.cache.keys();
        var key2: String;
        while (key.hasNext()) {
            key2 = key.next();
            if (exceptions != null && exceptions.indexOf(key2, null) != -1) {
                continue;
            }
            (cast this.cache.get(key2) : { var lib: SpriteLib; var used: Bool; }).used = false;
        }
        var usedLevelAssets = new hl.types.ArrayObj();
        key = this.levelCache.keys();
        while (key.hasNext()) {
            key2 = key.next();
            if (exceptions != null && exceptions.indexOf(key2, null) != -1) {
                continue;
            }
            (cast this.levelCache.get(key2) : { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; }).used = false;
        }
        this.flushCache();
    }

    public function flushCache(): Void {
        var k: { function hasNext(): Bool; function next(): String; } = this.cache.keys();
        var k2: String;
        while (k.hasNext()) {
            k2 = k.next();
            var o: { var lib: SpriteLib; var used: Bool; };
            o = this.cache.get(k2);
            if (!o.used) {
                o.lib.destroy();
                this.cache.remove(k2);
                this.acache.remove(o.lib);
            } else {
                o.lib.ensureTexturesAllocated();
            }
        }
        k = this.levelCache.keys();
        while (k.hasNext()) {
            k2 = k.next();
            var o: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; };
            o = this.levelCache.get(k2);
            if (!o.used) {
                o.slib.destroy();
                o.norm.dispose();
                this.levelCache.remove(k2);
                this.acache.remove(o.slib);
            } else {
                o.slib.ensureTexturesAllocated();
            }
        }
        this.shouldLoad = false;
    }

    public function get(path: String): SpriteLib {
        var o: { var lib: SpriteLib; var used: Bool; };
        if (this.cache.exists(path)) {
            o = this.cache.get(path);
            if (!o.lib.isDestroyed()) {
                o.used = true;
                return o.lib;
            }
            this.cache.remove(path);
        }
        var onAtlasReloaded: (Void -> Void) = () -> {
        var r: { var lib: SpriteLib; var used: Bool; } = this.cache.get(path);
        if (r == null) {
            return;
        }
        this.cache.remove(path);
        this.acache.remove(r.lib);
        var newLib: SpriteLib = Atlas.load(path, null, null, null);
        r.lib.reloadUsing(newLib);
        return;
    };
        o = { used: true, lib: Atlas.load(path, onAtlasReloaded, null, null) };
        this.cache.set(path, o);
        this.acache.push(o.lib);
        return o.lib;
    }

    public function getLevel(name: String, onLevelAssetsReload: (Void -> Void)): { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; } {
        var toLowerCase: String = name.charAt(0).toLowerCase();
        var substr: String = name.substr(1, null);
        name = toLowerCase + substr;
        var r: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; } = this.levelCache.get(name);
        var onLevelReload: (Void -> Void) = () -> {
        var r: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; } = this.levelCache.get(name);
        this.levelCache.remove(name);
        if (r != null) {
            this.acache.remove(r.slib);
        }
        if (onLevelAssetsReload != null) {
            onLevelAssetsReload();
        }
        return;
    };
        if (r == null) {
            r = { slib: Atlas.load("atlas/" + name + ".atlas", onLevelReload, null, null), norm: AnyExtender.toNormalMap(hxd.Res.load("atlas/" + name + "_n.png")), used: true };
            this.levelCache.set(name, r);
            this.acache.push(r.slib);
        } else {
            r.used = true;
        }
        return r;
    }
}
