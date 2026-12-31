// This file has been completely decompiled.
import libs.heaps.AnyExtender;
import libs.heaps.GamePad;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        Assets.truelleIcons = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("cardIcons.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        Boot.tryRender();
        Assets.itemIcons = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("cardIcons.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        Boot.tryRender();
        Assets.passiveIcons = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("cardIcons.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        Boot.tryRender();
        Assets.skillIcons = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("cardIcons.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        Boot.tryRender();
        Assets.mobIcons = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("mobIcons.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        Boot.tryRender();
        Assets.infectionIcons = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("cardIcons.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        Boot.tryRender();
        Assets.levelLogos = new LevelLogos();
        Boot.tryRender();
        Assets.preloadSfx();
        Assets.preloadSubMusics();
        while (Assets.shaderQueue != null) {
            if (Assets.shaderQueue.length <= 0) {
                break;
            }
            var shader_: hxsl.RuntimeShader = Assets.shaderQueue.shift();
            h3d.Engine.CURRENT.driver.selectShader(shader_);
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
                return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("perlinNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            case RgbCloud:
                return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            case RgbNoise:
                return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            case DarknessCloud:
                return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("darknessCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            case DarknessScreenEffect:
                return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("darknessScreenEffect.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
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
                var loadedAtlas1: SpriteLib;
                loadedAtlas1 = loadedAtlas.next();
                if (loadedAtlas1 != null) {
                    loadedAtlas1.preventAutoDispose();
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
        Assets.fontOnlyNum16 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/nova_flat_book_16.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont).toFont();
        Assets.buttonFont = Assets.fontConf.buttonFont.toFont();
    }

    public static function setFontConfFonts(fConf: { var buttonFont: hxd.res.BitmapFont; var charset: hxd.Charset; var font12: hxd.res.BitmapFont; var font18: hxd.res.BitmapFont; var font27: hxd.res.BitmapFont; var font8: hxd.res.BitmapFont; var legacyFontCompatible: Bool; var medievalFont100: hxd.res.BitmapFont; var medievalFont18: hxd.res.BitmapFont; var medievalFont27: hxd.res.BitmapFont; var medievalFont48: hxd.res.BitmapFont; var useLegacyFont: Bool; }, chars: String, font: String): Void {
        var latin: hxd.res.BitmapFont;
        switch (font) {
            case "adys":
                switch (chars) {
                    case "cyrillic", "greek":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_adys_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_adys_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_adys_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/franklin_gothic_medium_regular_7_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "latin":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_adys_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_adys_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_adys_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/victor_pixel_8.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                }
            case "arial":
                switch (chars) {
                    case "cyrillic", "greek":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_arial_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_arial_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_arial_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/franklin_gothic_medium_regular_7_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "latin":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_arial_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_arial_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_arial_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/victor_pixel_8.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                }
            case "avril":
                if (chars == "latin") {
                    fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_48.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont48 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_48.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont100 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/avril_48.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/franklin_gothic_medium_regular_7_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                }
            case "classic", "legacy":
                switch (chars) {
                    case "cyrillic", "greek":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/cyrillic_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/franklin_gothic_medium_regular_7_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "japanese":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/japanese_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/japanese_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/japanese_26.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/victor_pixel_8.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "korean":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/korean_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/korean_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/korean_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/noto_sans_cjk_kr_regular_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "langs":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/langs_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/langs_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/langs_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "latin":
                        fConf.font8 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/nova_flat_book_8.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        if (font == "classic") {
                            latin = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        } else {
                            latin = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/nova_flat_book_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        }
                        fConf.font12 = latin;
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.medievalFont18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_medieval_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.medievalFont27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_medieval_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.medievalFont48 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_medieval_48.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.medievalFont100 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/latin_medieval_100.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/victor_pixel_8.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "schinese":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/schinese_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/schinese_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/schinese_26.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/ar_pl_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "tchinese":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/tchinese_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/tchinese_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/tchinese_26.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/ar_pl_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    case "thai":
                        fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/thai_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/thai_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/thai_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                        fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/victor_pixel_8.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                }
            case "hotline":
                if (chars == "numbers") {
                    fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/hotline_20.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/hotline_30.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/hotline_45.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                }
            case "monoUbuntu":
                if (chars == "latin") {
                    fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/monoUbuntu_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/monoUbuntu_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/monoUbuntu_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/monoUbuntu_12.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/monoUbuntu_18.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.medievalFont48 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/monoUbuntu_27.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.buttonFont = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/franklin_gothic_medium_regular_7_pixel.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                }
            case "sts":
                if (chars == "numbers") {
                    fConf.font12 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/sts_25.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font18 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/sts_38.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
                    fConf.font27 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("fonts/exported/sts_48.fnt", hxd.res.BitmapFont); }) : hxd.res.BitmapFont);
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
                var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff");
                return Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
            case 1:
                var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff1");
                return Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
            case 2:
                var get5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff2");
                return Assets.truelleIcons.sub(get5.tile.x * get5.tile.size, get5.tile.y * get5.tile.size, get5.tile.size, get5.tile.size);
            case 3:
                var get6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff3");
                return Assets.truelleIcons.sub(get6.tile.x * get6.tile.size, get6.tile.y * get6.tile.size, get6.tile.size, get6.tile.size);
            case 4:
                var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff4");
                return Assets.truelleIcons.sub(get7.tile.x * get7.tile.size, get7.tile.y * get7.tile.size, get7.tile.size, get7.tile.size);
            case 5:
                var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff5");
                return Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size);
            default:
                var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Diff");
                return Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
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

    public static function getLevelBanner(level_: Rows.LevelRow2): h2d.Tile {
        var k: String = "textures/loadingScreens/" + level_.id + ".png";
        var kNoBlood: String = "textures/loadingScreens/" + level_.id + "_noblood.png";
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
        var flag: Bool;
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
                flag = (isNX = name2.indexOf("Nintendo Switch", null) >= 0);
            } else {
                flag = (isNX = false);
            }
            isNXPro = flag;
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
        var name: String;
        switch (id) {
            case MK_Gamepad(btn):
                name = isNX ? (btn == null ? "btnNone" : switch (cast(btn, Int)) {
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
                name = (key == null ? "btnNone" : switch (cast(key, Int)) {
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
        if (name != null && name != "btnNone") {
            switch (Main.ME.options.controlIconsType) {
                case 1:
                    name = "new_" + name;
                case 2:
                    name = "big_" + name;
                default:
            }
        }
        return name;
    }

    public static function getSprMob(id: String, glow: Bool = true): HSprite {
        var spr: HSprite = null;
        var nrmTex: h3d.mat.Texture = null;
        var infos: Rows.MobRow = Data.mob.byId.get(id);
        switch (id) {
            case "AggressiveZombie":
                var get2: SpriteLib = Assets.lib.get("atlas/AgressiveZombi.atlas");
                var centerFactorX: Null<Float> = 0.5;
                var centerFactorY: Null<Float> = cast 0;
                var rpSmooth105: Null<Bool> = null;
                var rpParent105: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                var hSprite: HSprite = new HSprite(get2, "idle", 0, null);
                if (rpParent105 != null) {
                    rpParent105.addChild(hSprite);
                }
                var pivot2: SpritePivot = hSprite.pivot;
                pivot2.centerFactorX = cast(centerFactorX, Float);
                pivot2.centerFactorY = cast(centerFactorY, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (rpSmooth105 != null) {
                    hSprite.smooth = rpSmooth105;
                }
                spr = hSprite;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/AgressiveZombi0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "AmazonBrutal":
                var get3: SpriteLib = Assets.lib.get("atlas/ServanteC.atlas");
                var centerFactorX2: Null<Float> = 0.5;
                var centerFactorY2: Null<Float> = cast 0;
                var rpSmooth104: Null<Bool> = null;
                var rpParent104: h2d.Object = null;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                var hSprite2: HSprite = new HSprite(get3, "idle", 0, null);
                if (rpParent104 != null) {
                    rpParent104.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = cast(centerFactorX2, Float);
                pivot3.centerFactorY = cast(centerFactorY2, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (rpSmooth104 != null) {
                    hSprite2.smooth = rpSmooth104;
                }
                spr = hSprite2;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/ServanteC0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "AmazonSurvival":
                var get4: SpriteLib = Assets.lib.get("atlas/Servante.atlas");
                var centerFactorX3: Null<Float> = 0.5;
                var centerFactorY3: Null<Float> = 0.5;
                var rpSmooth103: Null<Bool> = null;
                var rpParent103: h2d.Object = null;
                if (centerFactorY3 == null) {
                    centerFactorY3 = 0.0;
                }
                if (centerFactorX3 == null) {
                    centerFactorX3 = 0.0;
                }
                var hSprite3: HSprite = new HSprite(get4, "idle", 0, null);
                if (rpParent103 != null) {
                    rpParent103.addChild(hSprite3);
                }
                var pivot4: SpritePivot = hSprite3.pivot;
                pivot4.centerFactorX = cast(centerFactorX3, Float);
                pivot4.centerFactorY = cast(centerFactorY3, Float);
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                if (rpSmooth103 != null) {
                    hSprite3.smooth = rpSmooth103;
                }
                spr = hSprite3;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Servante0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "AmazonTactic":
                var get5: SpriteLib = Assets.lib.get("atlas/ServanteB.atlas");
                var centerFactorX4: Null<Float> = 0.5;
                var centerFactorY4: Null<Float> = cast 0;
                var rpSmooth102: Null<Bool> = null;
                var rpParent102: h2d.Object = null;
                if (centerFactorY4 == null) {
                    centerFactorY4 = 0.0;
                }
                if (centerFactorX4 == null) {
                    centerFactorX4 = 0.0;
                }
                var hSprite4: HSprite = new HSprite(get5, "idle", 0, null);
                if (rpParent102 != null) {
                    rpParent102.addChild(hSprite4);
                }
                var pivot5: SpritePivot = hSprite4.pivot;
                pivot5.centerFactorX = cast(centerFactorX4, Float);
                pivot5.centerFactorY = cast(centerFactorY4, Float);
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (rpSmooth102 != null) {
                    hSprite4.smooth = rpSmooth102;
                }
                spr = hSprite4;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/ServanteB0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "AnchorGuy":
                var get6: SpriteLib = Assets.lib.get("atlas/AnchorBoy.atlas");
                var centerFactorX5: Null<Float> = 0.5;
                var centerFactorY5: Null<Float> = 0.5;
                var rpSmooth101: Null<Bool> = null;
                var rpParent101: h2d.Object = null;
                if (centerFactorY5 == null) {
                    centerFactorY5 = 0.0;
                }
                if (centerFactorX5 == null) {
                    centerFactorX5 = 0.0;
                }
                var hSprite5: HSprite = new HSprite(get6, "idle", 0, null);
                if (rpParent101 != null) {
                    rpParent101.addChild(hSprite5);
                }
                var pivot6: SpritePivot = hSprite5.pivot;
                pivot6.centerFactorX = cast(centerFactorX5, Float);
                pivot6.centerFactorY = cast(centerFactorY5, Float);
                pivot6.usingFactor = true;
                pivot6.isUndefined = false;
                if (rpSmooth101 != null) {
                    hSprite5.smooth = rpSmooth101;
                }
                spr = hSprite5;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/AnchorBoy0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Arbiter":
                var get7: SpriteLib = Assets.lib.get("atlas/arbiter.atlas");
                var centerFactorX6: Null<Float> = 0.5;
                var centerFactorY6: Null<Float> = cast 0;
                var rpSmooth100: Null<Bool> = null;
                var rpParent100: h2d.Object = null;
                if (centerFactorY6 == null) {
                    centerFactorY6 = 0.0;
                }
                if (centerFactorX6 == null) {
                    centerFactorX6 = 0.0;
                }
                var hSprite6: HSprite = new HSprite(get7, "idle", 0, null);
                if (rpParent100 != null) {
                    rpParent100.addChild(hSprite6);
                }
                var pivot7: SpritePivot = hSprite6.pivot;
                pivot7.centerFactorX = cast(centerFactorX6, Float);
                pivot7.centerFactorY = cast(centerFactorY6, Float);
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
                if (rpSmooth100 != null) {
                    hSprite6.smooth = rpSmooth100;
                }
                spr = hSprite6;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/arbiter0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Archer":
                var get8: SpriteLib = Assets.lib.get("atlas/skeletonArcher.atlas");
                var centerFactorX7: Null<Float> = 0.5;
                var centerFactorY7: Null<Float> = cast 0;
                var rpSmooth99: Null<Bool> = null;
                var rpParent99: h2d.Object = null;
                if (centerFactorY7 == null) {
                    centerFactorY7 = 0.0;
                }
                if (centerFactorX7 == null) {
                    centerFactorX7 = 0.0;
                }
                var hSprite7: HSprite = new HSprite(get8, "idle", 0, null);
                if (rpParent99 != null) {
                    rpParent99.addChild(hSprite7);
                }
                var pivot8: SpritePivot = hSprite7.pivot;
                pivot8.centerFactorX = cast(centerFactorX7, Float);
                pivot8.centerFactorY = cast(centerFactorY7, Float);
                pivot8.usingFactor = true;
                pivot8.isUndefined = false;
                if (rpSmooth99 != null) {
                    hSprite7.smooth = rpSmooth99;
                }
                spr = hSprite7;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/skeletonArcher_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "AxeStatue":
                var get9: SpriteLib = Assets.lib.get("atlas/Statue4.atlas");
                var centerFactorX8: Null<Float> = 0.5;
                var centerFactorY8: Null<Float> = 0.5;
                var rpSmooth98: Null<Bool> = null;
                var rpParent98: h2d.Object = null;
                if (centerFactorY8 == null) {
                    centerFactorY8 = 0.0;
                }
                if (centerFactorX8 == null) {
                    centerFactorX8 = 0.0;
                }
                var hSprite8: HSprite = new HSprite(get9, "inactive", 0, null);
                if (rpParent98 != null) {
                    rpParent98.addChild(hSprite8);
                }
                var pivot9: SpritePivot = hSprite8.pivot;
                pivot9.centerFactorX = cast(centerFactorX8, Float);
                pivot9.centerFactorY = cast(centerFactorY8, Float);
                pivot9.usingFactor = true;
                pivot9.isUndefined = false;
                if (rpSmooth98 != null) {
                    hSprite8.smooth = rpSmooth98;
                }
                spr = hSprite8;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Statue40_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "AxeThrower":
                var get10: SpriteLib = Assets.lib.get("atlas/axeKnight.atlas");
                var centerFactorX9: Null<Float> = 0.5;
                var centerFactorY9: Null<Float> = cast 0;
                var rpSmooth97: Null<Bool> = null;
                var rpParent97: h2d.Object = null;
                if (centerFactorY9 == null) {
                    centerFactorY9 = 0.0;
                }
                if (centerFactorX9 == null) {
                    centerFactorX9 = 0.0;
                }
                var hSprite9: HSprite = new HSprite(get10, "idle", 0, null);
                if (rpParent97 != null) {
                    rpParent97.addChild(hSprite9);
                }
                var pivot10: SpritePivot = hSprite9.pivot;
                pivot10.centerFactorX = cast(centerFactorX9, Float);
                pivot10.centerFactorY = cast(centerFactorY9, Float);
                pivot10.usingFactor = true;
                pivot10.isUndefined = false;
                if (rpSmooth97 != null) {
                    hSprite9.smooth = rpSmooth97;
                }
                spr = hSprite9;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/axeKnight_n.png", hxd.res.Image); }) : hxd.res.Image));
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
                var get11: SpriteLib = Assets.lib.get("atlas/behemoth.atlas");
                var centerFactorX13: Null<Float> = 0.5;
                var centerFactorY13: Null<Float> = cast 0;
                var rpSmooth93: Null<Bool> = null;
                var rpParent93: h2d.Object = null;
                if (centerFactorY13 == null) {
                    centerFactorY13 = 0.0;
                }
                if (centerFactorX13 == null) {
                    centerFactorX13 = 0.0;
                }
                var hSprite13: HSprite = new HSprite(get11, "behemothWalkIdleA", 0, null);
                if (rpParent93 != null) {
                    rpParent93.addChild(hSprite13);
                }
                var pivot14: SpritePivot = hSprite13.pivot;
                pivot14.centerFactorX = cast(centerFactorX13, Float);
                pivot14.centerFactorY = cast(centerFactorY13, Float);
                pivot14.usingFactor = true;
                pivot14.isUndefined = false;
                if (rpSmooth93 != null) {
                    hSprite13.smooth = rpSmooth93;
                }
                spr = hSprite13;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/behemoth0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Blobby":
                var get12: SpriteLib = Assets.lib.get("atlas/blobby.atlas");
                var centerFactorX14: Null<Float> = 0.5;
                var centerFactorY14: Null<Float> = cast 0;
                var rpSmooth92: Null<Bool> = null;
                var rpParent92: h2d.Object = null;
                if (centerFactorY14 == null) {
                    centerFactorY14 = 0.0;
                }
                if (centerFactorX14 == null) {
                    centerFactorX14 = 0.0;
                }
                var hSprite14: HSprite = new HSprite(get12, "idle", 0, null);
                if (rpParent92 != null) {
                    rpParent92.addChild(hSprite14);
                }
                var pivot15: SpritePivot = hSprite14.pivot;
                pivot15.centerFactorX = cast(centerFactorX14, Float);
                pivot15.centerFactorY = cast(centerFactorY14, Float);
                pivot15.usingFactor = true;
                pivot15.isUndefined = false;
                if (rpSmooth92 != null) {
                    hSprite14.smooth = rpSmooth92;
                }
                spr = hSprite14;
            case "Blowgunner":
                var get13: SpriteLib = Assets.lib.get("atlas/Blowgunner.atlas");
                var centerFactorX15: Null<Float> = 0.5;
                var centerFactorY15: Null<Float> = cast 0;
                var rpSmooth91: Null<Bool> = null;
                var rpParent91: h2d.Object = null;
                if (centerFactorY15 == null) {
                    centerFactorY15 = 0.0;
                }
                if (centerFactorX15 == null) {
                    centerFactorX15 = 0.0;
                }
                var hSprite15: HSprite = new HSprite(get13, "idle", 0, null);
                if (rpParent91 != null) {
                    rpParent91.addChild(hSprite15);
                }
                var pivot16: SpritePivot = hSprite15.pivot;
                pivot16.centerFactorX = cast(centerFactorX15, Float);
                pivot16.centerFactorY = cast(centerFactorY15, Float);
                pivot16.usingFactor = true;
                pivot16.isUndefined = false;
                if (rpSmooth91 != null) {
                    hSprite15.smooth = rpSmooth91;
                }
                spr = hSprite15;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Blowgunner0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "BoilerRoom":
                var get14: SpriteLib = Assets.lib.get("atlas/boilerroom.atlas");
                var centerFactorX16: Null<Float> = 0.5;
                var centerFactorY16: Null<Float> = 0.5;
                var rpSmooth90: Null<Bool> = null;
                var rpParent90: h2d.Object = null;
                if (centerFactorY16 == null) {
                    centerFactorY16 = 0.0;
                }
                if (centerFactorX16 == null) {
                    centerFactorX16 = 0.0;
                }
                var hSprite16: HSprite = new HSprite(get14, "idle", 0, null);
                if (rpParent90 != null) {
                    rpParent90.addChild(hSprite16);
                }
                var pivot17: SpritePivot = hSprite16.pivot;
                pivot17.centerFactorX = cast(centerFactorX16, Float);
                pivot17.centerFactorY = cast(centerFactorY16, Float);
                pivot17.usingFactor = true;
                pivot17.isUndefined = false;
                if (rpSmooth90 != null) {
                    hSprite16.smooth = rpSmooth90;
                }
                spr = hSprite16;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/boilerroom_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Bomber":
                var get15: SpriteLib = Assets.lib.get("atlas/Bomber.atlas");
                var centerFactorX17: Null<Float> = 0.5;
                var centerFactorY17: Null<Float> = cast 0;
                var rpSmooth89: Null<Bool> = null;
                var rpParent89: h2d.Object = null;
                if (centerFactorY17 == null) {
                    centerFactorY17 = 0.0;
                }
                if (centerFactorX17 == null) {
                    centerFactorX17 = 0.0;
                }
                var hSprite17: HSprite = new HSprite(get15, "idle", 0, null);
                if (rpParent89 != null) {
                    rpParent89.addChild(hSprite17);
                }
                var pivot18: SpritePivot = hSprite17.pivot;
                pivot18.centerFactorX = cast(centerFactorX17, Float);
                pivot18.centerFactorY = cast(centerFactorY17, Float);
                pivot18.usingFactor = true;
                pivot18.isUndefined = false;
                if (rpSmooth89 != null) {
                    hSprite17.smooth = rpSmooth89;
                }
                spr = hSprite17;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Bomber0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "BoneThrower":
                var get16: SpriteLib = Assets.lib.get("atlas/BoneThrower.atlas");
                var centerFactorX18: Null<Float> = 0.5;
                var centerFactorY18: Null<Float> = cast 0;
                var rpSmooth88: Null<Bool> = null;
                var rpParent88: h2d.Object = null;
                if (centerFactorY18 == null) {
                    centerFactorY18 = 0.0;
                }
                if (centerFactorX18 == null) {
                    centerFactorX18 = 0.0;
                }
                var hSprite18: HSprite = new HSprite(get16, "idle", 0, null);
                if (rpParent88 != null) {
                    rpParent88.addChild(hSprite18);
                }
                var pivot19: SpritePivot = hSprite18.pivot;
                pivot19.centerFactorX = cast(centerFactorX18, Float);
                pivot19.centerFactorY = cast(centerFactorY18, Float);
                pivot19.usingFactor = true;
                pivot19.isUndefined = false;
                if (rpSmooth88 != null) {
                    hSprite18.smooth = rpSmooth88;
                }
                spr = hSprite18;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/BoneThrower0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "BootlegBowman":
                var get17: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedBow.atlas");
                var centerFactorX19: Null<Float> = 0.5;
                var centerFactorY19: Null<Float> = cast 0;
                var rpSmooth87: Null<Bool> = null;
                var rpParent87: h2d.Object = null;
                if (centerFactorY19 == null) {
                    centerFactorY19 = 0.0;
                }
                if (centerFactorX19 == null) {
                    centerFactorX19 = 0.0;
                }
                var hSprite19: HSprite = new HSprite(get17, "idle", 0, null);
                if (rpParent87 != null) {
                    rpParent87.addChild(hSprite19);
                }
                var pivot20: SpritePivot = hSprite19.pivot;
                pivot20.centerFactorX = cast(centerFactorX19, Float);
                pivot20.centerFactorY = cast(centerFactorY19, Float);
                pivot20.usingFactor = true;
                pivot20.isUndefined = false;
                if (rpSmooth87 != null) {
                    hSprite19.smooth = rpSmooth87;
                }
                spr = hSprite19;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/BootlegBeheadedBow0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "BootlegHomunculus", "BootlegRandom":
                var get18: SpriteLib = Assets.lib.get("atlas/BootlegBeheaded.atlas");
                var centerFactorX20: Null<Float> = 0.5;
                var centerFactorY20: Null<Float> = cast 0;
                var rpSmooth86: Null<Bool> = null;
                var rpParent86: h2d.Object = null;
                if (centerFactorY20 == null) {
                    centerFactorY20 = 0.0;
                }
                if (centerFactorX20 == null) {
                    centerFactorX20 = 0.0;
                }
                var hSprite20: HSprite = new HSprite(get18, "idle", 0, null);
                if (rpParent86 != null) {
                    rpParent86.addChild(hSprite20);
                }
                var pivot21: SpritePivot = hSprite20.pivot;
                pivot21.centerFactorX = cast(centerFactorX20, Float);
                pivot21.centerFactorY = cast(centerFactorY20, Float);
                pivot21.usingFactor = true;
                pivot21.isUndefined = false;
                if (rpSmooth86 != null) {
                    hSprite20.smooth = rpSmooth86;
                }
                spr = hSprite20;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/BootlegBeheaded0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "BootlegShovelman":
                var get19: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedShovel.atlas");
                var centerFactorX21: Null<Float> = 0.5;
                var centerFactorY21: Null<Float> = cast 0;
                var rpSmooth85: Null<Bool> = null;
                var rpParent85: h2d.Object = null;
                if (centerFactorY21 == null) {
                    centerFactorY21 = 0.0;
                }
                if (centerFactorX21 == null) {
                    centerFactorX21 = 0.0;
                }
                var hSprite21: HSprite = new HSprite(get19, "idle", 0, null);
                if (rpParent85 != null) {
                    rpParent85.addChild(hSprite21);
                }
                var pivot22: SpritePivot = hSprite21.pivot;
                pivot22.centerFactorX = cast(centerFactorX21, Float);
                pivot22.centerFactorY = cast(centerFactorY21, Float);
                pivot22.usingFactor = true;
                pivot22.isUndefined = false;
                if (rpSmooth85 != null) {
                    hSprite21.smooth = rpSmooth85;
                }
                spr = hSprite21;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/BootlegBeheadedShovel0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "BootlegSwordsman":
                var get20: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedSword.atlas");
                var centerFactorX22: Null<Float> = 0.5;
                var centerFactorY22: Null<Float> = cast 0;
                var rpSmooth84: Null<Bool> = null;
                var rpParent84: h2d.Object = null;
                if (centerFactorY22 == null) {
                    centerFactorY22 = 0.0;
                }
                if (centerFactorX22 == null) {
                    centerFactorX22 = 0.0;
                }
                var hSprite22: HSprite = new HSprite(get20, "idle", 0, null);
                if (rpParent84 != null) {
                    rpParent84.addChild(hSprite22);
                }
                var pivot23: SpritePivot = hSprite22.pivot;
                pivot23.centerFactorX = cast(centerFactorX22, Float);
                pivot23.centerFactorY = cast(centerFactorY22, Float);
                pivot23.usingFactor = true;
                pivot23.isUndefined = false;
                if (rpSmooth84 != null) {
                    hSprite22.smooth = rpSmooth84;
                }
                spr = hSprite22;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/BootlegBeheadedSword0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Buer":
                var get21: SpriteLib = Assets.lib.get("atlas/buer.atlas");
                var centerFactorX23: Null<Float> = 0.5;
                var centerFactorY23: Null<Float> = cast 0;
                var rpSmooth83: Null<Bool> = null;
                var rpParent83: h2d.Object = null;
                if (centerFactorY23 == null) {
                    centerFactorY23 = 0.0;
                }
                if (centerFactorX23 == null) {
                    centerFactorX23 = 0.0;
                }
                var hSprite23: HSprite = new HSprite(get21, "Walk", 0, null);
                if (rpParent83 != null) {
                    rpParent83.addChild(hSprite23);
                }
                var pivot24: SpritePivot = hSprite23.pivot;
                pivot24.centerFactorX = cast(centerFactorX23, Float);
                pivot24.centerFactorY = cast(centerFactorY23, Float);
                pivot24.usingFactor = true;
                pivot24.isUndefined = false;
                if (rpSmooth83 != null) {
                    hSprite23.smooth = rpSmooth83;
                }
                spr = hSprite23;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/buer0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "CastleKnight":
                var get22: SpriteLib = Assets.lib.get("atlas/basher.atlas");
                var centerFactorX24: Null<Float> = 0.5;
                var centerFactorY24: Null<Float> = cast 0;
                var rpSmooth82: Null<Bool> = null;
                var rpParent82: h2d.Object = null;
                if (centerFactorY24 == null) {
                    centerFactorY24 = 0.0;
                }
                if (centerFactorX24 == null) {
                    centerFactorX24 = 0.0;
                }
                var hSprite24: HSprite = new HSprite(get22, "idle", 0, null);
                if (rpParent82 != null) {
                    rpParent82.addChild(hSprite24);
                }
                var pivot25: SpritePivot = hSprite24.pivot;
                pivot25.centerFactorX = cast(centerFactorX24, Float);
                pivot25.centerFactorY = cast(centerFactorY24, Float);
                pivot25.usingFactor = true;
                pivot25.isUndefined = false;
                if (rpSmooth82 != null) {
                    hSprite24.smooth = rpSmooth82;
                }
                spr = hSprite24;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/basher_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "ClusterGrenader":
                var get23: SpriteLib = Assets.lib.get("atlas/grenadierCluster.atlas");
                var centerFactorX25: Null<Float> = 0.5;
                var centerFactorY25: Null<Float> = cast 0;
                var rpSmooth81: Null<Bool> = null;
                var rpParent81: h2d.Object = null;
                if (centerFactorY25 == null) {
                    centerFactorY25 = 0.0;
                }
                if (centerFactorX25 == null) {
                    centerFactorX25 = 0.0;
                }
                var hSprite25: HSprite = new HSprite(get23, "idle", 0, null);
                if (rpParent81 != null) {
                    rpParent81.addChild(hSprite25);
                }
                var pivot26: SpritePivot = hSprite25.pivot;
                pivot26.centerFactorX = cast(centerFactorX25, Float);
                pivot26.centerFactorY = cast(centerFactorY25, Float);
                pivot26.usingFactor = true;
                pivot26.isUndefined = false;
                if (rpSmooth81 != null) {
                    hSprite25.smooth = rpSmooth81;
                }
                spr = hSprite25;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/grenadierCluster_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Comboter":
                var get24: SpriteLib = Assets.lib.get("atlas/comboter.atlas");
                var centerFactorX26: Null<Float> = 0.5;
                var centerFactorY26: Null<Float> = cast 0;
                var rpSmooth80: Null<Bool> = null;
                var rpParent80: h2d.Object = null;
                if (centerFactorY26 == null) {
                    centerFactorY26 = 0.0;
                }
                if (centerFactorX26 == null) {
                    centerFactorX26 = 0.0;
                }
                var hSprite26: HSprite = new HSprite(get24, "idle", 0, null);
                if (rpParent80 != null) {
                    rpParent80.addChild(hSprite26);
                }
                var pivot27: SpritePivot = hSprite26.pivot;
                pivot27.centerFactorX = cast(centerFactorX26, Float);
                pivot27.centerFactorY = cast(centerFactorY26, Float);
                pivot27.usingFactor = true;
                pivot27.isUndefined = false;
                if (rpSmooth80 != null) {
                    hSprite26.smooth = rpSmooth80;
                }
                spr = hSprite26;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/comboter_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "CrossbowMan":
                var get25: SpriteLib = Assets.lib.get("atlas/CrossbowMan.atlas");
                var centerFactorX27: Null<Float> = 0.5;
                var centerFactorY27: Null<Float> = cast 0;
                var rpSmooth79: Null<Bool> = null;
                var rpParent79: h2d.Object = null;
                if (centerFactorY27 == null) {
                    centerFactorY27 = 0.0;
                }
                if (centerFactorX27 == null) {
                    centerFactorX27 = 0.0;
                }
                var hSprite27: HSprite = new HSprite(get25, "idle", 0, null);
                if (rpParent79 != null) {
                    rpParent79.addChild(hSprite27);
                }
                var pivot28: SpritePivot = hSprite27.pivot;
                pivot28.centerFactorX = cast(centerFactorX27, Float);
                pivot28.centerFactorY = cast(centerFactorY27, Float);
                pivot28.usingFactor = true;
                pivot28.isUndefined = false;
                if (rpSmooth79 != null) {
                    hSprite27.smooth = rpSmooth79;
                }
                spr = hSprite27;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/CrossbowMan0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Curser":
                var get26: SpriteLib = Assets.lib.get("atlas/Curser.atlas");
                var centerFactorX28: Null<Float> = 0.5;
                var centerFactorY28: Null<Float> = cast 0;
                var rpSmooth78: Null<Bool> = null;
                var rpParent78: h2d.Object = null;
                if (centerFactorY28 == null) {
                    centerFactorY28 = 0.0;
                }
                if (centerFactorX28 == null) {
                    centerFactorX28 = 0.0;
                }
                var hSprite28: HSprite = new HSprite(get26, "idle", 0, null);
                if (rpParent78 != null) {
                    rpParent78.addChild(hSprite28);
                }
                var pivot29: SpritePivot = hSprite28.pivot;
                pivot29.centerFactorX = cast(centerFactorX28, Float);
                pivot29.centerFactorY = cast(centerFactorY28, Float);
                pivot29.usingFactor = true;
                pivot29.isUndefined = false;
                if (rpSmooth78 != null) {
                    hSprite28.smooth = rpSmooth78;
                }
                spr = hSprite28;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Curser0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Death":
                var get27: SpriteLib = Assets.lib.get("atlas/Gardener.atlas");
                var centerFactorX29: Null<Float> = 0.5;
                var centerFactorY29: Null<Float> = cast 0;
                var rpSmooth77: Null<Bool> = null;
                var rpParent77: h2d.Object = null;
                if (centerFactorY29 == null) {
                    centerFactorY29 = 0.0;
                }
                if (centerFactorX29 == null) {
                    centerFactorX29 = 0.0;
                }
                var hSprite29: HSprite = new HSprite(get27, "idle", 0, null);
                if (rpParent77 != null) {
                    rpParent77.addChild(hSprite29);
                }
                var pivot30: SpritePivot = hSprite29.pivot;
                pivot30.centerFactorX = cast(centerFactorX29, Float);
                pivot30.centerFactorY = cast(centerFactorY29, Float);
                pivot30.usingFactor = true;
                pivot30.isUndefined = false;
                if (rpSmooth77 != null) {
                    hSprite29.smooth = rpSmooth77;
                }
                spr = hSprite29;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Gardener0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "DeathMage":
                var get28: SpriteLib = Assets.lib.get("atlas/deathMage.atlas");
                var centerFactorX30: Null<Float> = 0.5;
                var centerFactorY30: Null<Float> = cast 0;
                var rpSmooth76: Null<Bool> = null;
                var rpParent76: h2d.Object = null;
                if (centerFactorY30 == null) {
                    centerFactorY30 = 0.0;
                }
                if (centerFactorX30 == null) {
                    centerFactorX30 = 0.0;
                }
                var hSprite30: HSprite = new HSprite(get28, "idle", 0, null);
                if (rpParent76 != null) {
                    rpParent76.addChild(hSprite30);
                }
                var pivot31: SpritePivot = hSprite30.pivot;
                pivot31.centerFactorX = cast(centerFactorX30, Float);
                pivot31.centerFactorY = cast(centerFactorY30, Float);
                pivot31.usingFactor = true;
                pivot31.isUndefined = false;
                if (rpSmooth76 != null) {
                    hSprite30.smooth = rpSmooth76;
                }
                spr = hSprite30;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/deathMage0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Defender":
                var get29: SpriteLib = Assets.lib.get("atlas/defender.atlas");
                var centerFactorX31: Null<Float> = 0.5;
                var centerFactorY31: Null<Float> = cast 0;
                var rpSmooth75: Null<Bool> = null;
                var rpParent75: h2d.Object = null;
                if (centerFactorY31 == null) {
                    centerFactorY31 = 0.0;
                }
                if (centerFactorX31 == null) {
                    centerFactorX31 = 0.0;
                }
                var hSprite31: HSprite = new HSprite(get29, "idle", 0, null);
                if (rpParent75 != null) {
                    rpParent75.addChild(hSprite31);
                }
                var pivot32: SpritePivot = hSprite31.pivot;
                pivot32.centerFactorX = cast(centerFactorX31, Float);
                pivot32.centerFactorY = cast(centerFactorY31, Float);
                pivot32.usingFactor = true;
                pivot32.isUndefined = false;
                if (rpSmooth75 != null) {
                    hSprite31.smooth = rpSmooth75;
                }
                spr = hSprite31;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/defender0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Demon":
                var get30: SpriteLib = Assets.lib.get("atlas/Demon.atlas");
                var centerFactorX32: Null<Float> = 0.5;
                var centerFactorY32: Null<Float> = cast 0;
                var rpSmooth74: Null<Bool> = null;
                var rpParent74: h2d.Object = null;
                if (centerFactorY32 == null) {
                    centerFactorY32 = 0.0;
                }
                if (centerFactorX32 == null) {
                    centerFactorX32 = 0.0;
                }
                var hSprite32: HSprite = new HSprite(get30, "idle", 0, null);
                if (rpParent74 != null) {
                    rpParent74.addChild(hSprite32);
                }
                var pivot33: SpritePivot = hSprite32.pivot;
                pivot33.centerFactorX = cast(centerFactorX32, Float);
                pivot33.centerFactorY = cast(centerFactorY32, Float);
                pivot33.usingFactor = true;
                pivot33.isUndefined = false;
                if (rpSmooth74 != null) {
                    hSprite32.smooth = rpSmooth74;
                }
                spr = hSprite32;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Demon0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Dooku":
                var get31: SpriteLib = Assets.lib.get("atlas/DookuHumanoid.atlas");
                var centerFactorX33: Null<Float> = 0.5;
                var centerFactorY33: Null<Float> = cast 0;
                var rpSmooth73: Null<Bool> = null;
                var rpParent73: h2d.Object = null;
                if (centerFactorY33 == null) {
                    centerFactorY33 = 0.0;
                }
                if (centerFactorX33 == null) {
                    centerFactorX33 = 0.0;
                }
                var hSprite33: HSprite = new HSprite(get31, "idle", 0, null);
                if (rpParent73 != null) {
                    rpParent73.addChild(hSprite33);
                }
                var pivot34: SpritePivot = hSprite33.pivot;
                pivot34.centerFactorX = cast(centerFactorX33, Float);
                pivot34.centerFactorY = cast(centerFactorY33, Float);
                pivot34.usingFactor = true;
                pivot34.isUndefined = false;
                if (rpSmooth73 != null) {
                    hSprite33.smooth = rpSmooth73;
                }
                spr = hSprite33;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/DookuHumanoid0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "DookuBeast":
                var get32: SpriteLib = Assets.lib.get("atlas/behemoth.atlas");
                var centerFactorX34: Null<Float> = 0.5;
                var centerFactorY34: Null<Float> = cast 0;
                var rpSmooth72: Null<Bool> = null;
                var rpParent72: h2d.Object = null;
                if (centerFactorY34 == null) {
                    centerFactorY34 = 0.0;
                }
                if (centerFactorX34 == null) {
                    centerFactorX34 = 0.0;
                }
                var hSprite34: HSprite = new HSprite(get32, "behemothWalkIdleA", 0, null);
                if (rpParent72 != null) {
                    rpParent72.addChild(hSprite34);
                }
                var pivot35: SpritePivot = hSprite34.pivot;
                pivot35.centerFactorX = cast(centerFactorX34, Float);
                pivot35.centerFactorY = cast(centerFactorY34, Float);
                pivot35.usingFactor = true;
                pivot35.isUndefined = false;
                if (rpSmooth72 != null) {
                    hSprite34.smooth = rpSmooth72;
                }
                spr = hSprite34;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/behemoth0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "DoomBringer":
                var get33: SpriteLib = Assets.lib.get("atlas/DoomBringer.atlas");
                var centerFactorX35: Null<Float> = 0.5;
                var centerFactorY35: Null<Float> = cast 0;
                var rpSmooth71: Null<Bool> = null;
                var rpParent71: h2d.Object = null;
                if (centerFactorY35 == null) {
                    centerFactorY35 = 0.0;
                }
                if (centerFactorX35 == null) {
                    centerFactorX35 = 0.0;
                }
                var hSprite35: HSprite = new HSprite(get33, "idle", 0, null);
                if (rpParent71 != null) {
                    rpParent71.addChild(hSprite35);
                }
                var pivot36: SpritePivot = hSprite35.pivot;
                pivot36.centerFactorX = cast(centerFactorX35, Float);
                pivot36.centerFactorY = cast(centerFactorY35, Float);
                pivot36.usingFactor = true;
                pivot36.isUndefined = false;
                if (rpSmooth71 != null) {
                    hSprite35.smooth = rpSmooth71;
                }
                spr = hSprite35;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/DoomBringer0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Duelist":
                var get34: SpriteLib = Assets.lib.get("atlas/Duelist.atlas");
                var centerFactorX36: Null<Float> = 0.5;
                var centerFactorY36: Null<Float> = cast 0;
                var rpSmooth70: Null<Bool> = null;
                var rpParent70: h2d.Object = null;
                if (centerFactorY36 == null) {
                    centerFactorY36 = 0.0;
                }
                if (centerFactorX36 == null) {
                    centerFactorX36 = 0.0;
                }
                var hSprite36: HSprite = new HSprite(get34, "idle", 0, null);
                if (rpParent70 != null) {
                    rpParent70.addChild(hSprite36);
                }
                var pivot37: SpritePivot = hSprite36.pivot;
                pivot37.centerFactorX = cast(centerFactorX36, Float);
                pivot37.centerFactorY = cast(centerFactorY36, Float);
                pivot37.usingFactor = true;
                pivot37.isUndefined = false;
                if (rpSmooth70 != null) {
                    hSprite36.smooth = rpSmooth70;
                }
                spr = hSprite36;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Duelist0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Earthquaker":
                var get35: SpriteLib = Assets.lib.get("atlas/earthquaker.atlas");
                var centerFactorX37: Null<Float> = 0.5;
                var centerFactorY37: Null<Float> = cast 0;
                var rpSmooth69: Null<Bool> = null;
                var rpParent69: h2d.Object = null;
                if (centerFactorY37 == null) {
                    centerFactorY37 = 0.0;
                }
                if (centerFactorX37 == null) {
                    centerFactorX37 = 0.0;
                }
                var hSprite37: HSprite = new HSprite(get35, "idle", 0, null);
                if (rpParent69 != null) {
                    rpParent69.addChild(hSprite37);
                }
                var pivot38: SpritePivot = hSprite37.pivot;
                pivot38.centerFactorX = cast(centerFactorX37, Float);
                pivot38.centerFactorY = cast(centerFactorY37, Float);
                pivot38.usingFactor = true;
                pivot38.isUndefined = false;
                if (rpSmooth69 != null) {
                    hSprite37.smooth = rpSmooth69;
                }
                spr = hSprite37;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/earthquaker0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "EliteSideKick":
                var get36: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
                var centerFactorX38: Null<Float> = 0.5;
                var centerFactorY38: Null<Float> = cast 0;
                var rpSmooth68: Null<Bool> = null;
                var rpParent68: h2d.Object = null;
                if (centerFactorY38 == null) {
                    centerFactorY38 = 0.0;
                }
                if (centerFactorX38 == null) {
                    centerFactorX38 = 0.0;
                }
                var hSprite38: HSprite = new HSprite(get36, "idle", 0, null);
                if (rpParent68 != null) {
                    rpParent68.addChild(hSprite38);
                }
                var pivot39: SpritePivot = hSprite38.pivot;
                pivot39.centerFactorX = cast(centerFactorX38, Float);
                pivot39.centerFactorY = cast(centerFactorY38, Float);
                pivot39.usingFactor = true;
                pivot39.isUndefined = false;
                if (rpSmooth68 != null) {
                    hSprite38.smooth = rpSmooth68;
                }
                spr = hSprite38;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/zombie0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Enforcer":
                var get37: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
                var centerFactorX39: Null<Float> = 0.5;
                var centerFactorY39: Null<Float> = cast 0;
                var rpSmooth67: Null<Bool> = null;
                var rpParent67: h2d.Object = null;
                if (centerFactorY39 == null) {
                    centerFactorY39 = 0.0;
                }
                if (centerFactorX39 == null) {
                    centerFactorX39 = 0.0;
                }
                var hSprite39: HSprite = new HSprite(get37, "idle", 0, null);
                if (rpParent67 != null) {
                    rpParent67.addChild(hSprite39);
                }
                var pivot40: SpritePivot = hSprite39.pivot;
                pivot40.centerFactorX = cast(centerFactorX39, Float);
                pivot40.centerFactorY = cast(centerFactorY39, Float);
                pivot40.usingFactor = true;
                pivot40.isUndefined = false;
                if (rpSmooth67 != null) {
                    hSprite39.smooth = rpSmooth67;
                }
                spr = hSprite39;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Enforcer0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "FatZombie":
                var get38: SpriteLib = Assets.lib.get("atlas/FatZombie.atlas");
                var centerFactorX40: Null<Float> = 0.5;
                var centerFactorY40: Null<Float> = cast 0;
                var rpSmooth66: Null<Bool> = null;
                var rpParent66: h2d.Object = null;
                if (centerFactorY40 == null) {
                    centerFactorY40 = 0.0;
                }
                if (centerFactorX40 == null) {
                    centerFactorX40 = 0.0;
                }
                var hSprite40: HSprite = new HSprite(get38, "idle", 0, null);
                if (rpParent66 != null) {
                    rpParent66.addChild(hSprite40);
                }
                var pivot41: SpritePivot = hSprite40.pivot;
                pivot41.centerFactorX = cast(centerFactorX40, Float);
                pivot41.centerFactorY = cast(centerFactorY40, Float);
                pivot41.usingFactor = true;
                pivot41.isUndefined = false;
                if (rpSmooth66 != null) {
                    hSprite40.smooth = rpSmooth66;
                }
                spr = hSprite40;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/FatZombie0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Fly":
                var get39: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
                var centerFactorX41: Null<Float> = 0.5;
                var centerFactorY41: Null<Float> = cast 0;
                var rpSmooth65: Null<Bool> = null;
                var rpParent65: h2d.Object = null;
                if (centerFactorY41 == null) {
                    centerFactorY41 = 0.0;
                }
                if (centerFactorX41 == null) {
                    centerFactorX41 = 0.0;
                }
                var hSprite41: HSprite = new HSprite(get39, "fly", 0, null);
                if (rpParent65 != null) {
                    rpParent65.addChild(hSprite41);
                }
                var pivot42: SpritePivot = hSprite41.pivot;
                pivot42.centerFactorX = cast(centerFactorX41, Float);
                pivot42.centerFactorY = cast(centerFactorY41, Float);
                pivot42.usingFactor = true;
                pivot42.isUndefined = false;
                if (rpSmooth65 != null) {
                    hSprite41.smooth = rpSmooth65;
                }
                spr = hSprite41;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/macFly_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "FlyZombie":
                var get40: SpriteLib = Assets.lib.get("atlas/immortalZombie.atlas");
                var centerFactorX42: Null<Float> = 0.5;
                var centerFactorY42: Null<Float> = cast 0;
                var rpSmooth64: Null<Bool> = null;
                var rpParent64: h2d.Object = null;
                if (centerFactorY42 == null) {
                    centerFactorY42 = 0.0;
                }
                if (centerFactorX42 == null) {
                    centerFactorX42 = 0.0;
                }
                var hSprite42: HSprite = new HSprite(get40, "idle", 0, null);
                if (rpParent64 != null) {
                    rpParent64.addChild(hSprite42);
                }
                var pivot43: SpritePivot = hSprite42.pivot;
                pivot43.centerFactorX = cast(centerFactorX42, Float);
                pivot43.centerFactorY = cast(centerFactorY42, Float);
                pivot43.usingFactor = true;
                pivot43.isUndefined = false;
                if (rpSmooth64 != null) {
                    hSprite42.smooth = rpSmooth64;
                }
                spr = hSprite42;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/immortalZombie_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Fogger":
                var get41: SpriteLib = Assets.lib.get("atlas/fogger.atlas");
                var centerFactorX43: Null<Float> = 0.5;
                var centerFactorY43: Null<Float> = cast 0;
                var rpSmooth63: Null<Bool> = null;
                var rpParent63: h2d.Object = null;
                if (centerFactorY43 == null) {
                    centerFactorY43 = 0.0;
                }
                if (centerFactorX43 == null) {
                    centerFactorX43 = 0.0;
                }
                var hSprite43: HSprite = new HSprite(get41, "idle", 0, null);
                if (rpParent63 != null) {
                    rpParent63.addChild(hSprite43);
                }
                var pivot44: SpritePivot = hSprite43.pivot;
                pivot44.centerFactorX = cast(centerFactorX43, Float);
                pivot44.centerFactorY = cast(centerFactorY43, Float);
                pivot44.usingFactor = true;
                pivot44.isUndefined = false;
                if (rpSmooth63 != null) {
                    hSprite43.smooth = rpSmooth63;
                }
                spr = hSprite43;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/fogger_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Fugitive":
                var get42: SpriteLib = Assets.lib.get("atlas/Fugitive.atlas");
                var centerFactorX44: Null<Float> = 0.5;
                var centerFactorY44: Null<Float> = cast 0;
                var rpSmooth62: Null<Bool> = null;
                var rpParent62: h2d.Object = null;
                if (centerFactorY44 == null) {
                    centerFactorY44 = 0.0;
                }
                if (centerFactorX44 == null) {
                    centerFactorX44 = 0.0;
                }
                var hSprite44: HSprite = new HSprite(get42, "idle", 0, null);
                if (rpParent62 != null) {
                    rpParent62.addChild(hSprite44);
                }
                var pivot45: SpritePivot = hSprite44.pivot;
                pivot45.centerFactorX = cast(centerFactorX44, Float);
                pivot45.centerFactorY = cast(centerFactorY44, Float);
                pivot45.usingFactor = true;
                pivot45.isUndefined = false;
                if (rpSmooth62 != null) {
                    hSprite44.smooth = rpSmooth62;
                }
                spr = hSprite44;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Fugitive0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "GardenerBoss":
                var get43: SpriteLib = Assets.lib.get("atlas/Gardener.atlas");
                var centerFactorX45: Null<Float> = 0.5;
                var centerFactorY45: Null<Float> = cast 0;
                var rpSmooth61: Null<Bool> = null;
                var rpParent61: h2d.Object = null;
                if (centerFactorY45 == null) {
                    centerFactorY45 = 0.0;
                }
                if (centerFactorX45 == null) {
                    centerFactorX45 = 0.0;
                }
                var hSprite45: HSprite = new HSprite(get43, "idle", 0, null);
                if (rpParent61 != null) {
                    rpParent61.addChild(hSprite45);
                }
                var pivot46: SpritePivot = hSprite45.pivot;
                pivot46.centerFactorX = cast(centerFactorX45, Float);
                pivot46.centerFactorY = cast(centerFactorY45, Float);
                pivot46.usingFactor = true;
                pivot46.isUndefined = false;
                if (rpSmooth61 != null) {
                    hSprite45.smooth = rpSmooth61;
                }
                spr = hSprite45;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Gardener0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
                var get44: SpriteLib = Assets.lib.get("atlas/golem.atlas");
                var centerFactorX47: Null<Float> = 0.5;
                var centerFactorY47: Null<Float> = cast 0;
                var rpSmooth59: Null<Bool> = null;
                var rpParent59: h2d.Object = null;
                if (centerFactorY47 == null) {
                    centerFactorY47 = 0.0;
                }
                if (centerFactorX47 == null) {
                    centerFactorX47 = 0.0;
                }
                var hSprite47: HSprite = new HSprite(get44, "Idle", 0, null);
                if (rpParent59 != null) {
                    rpParent59.addChild(hSprite47);
                }
                var pivot48: SpritePivot = hSprite47.pivot;
                pivot48.centerFactorX = cast(centerFactorX47, Float);
                pivot48.centerFactorY = cast(centerFactorY47, Float);
                pivot48.usingFactor = true;
                pivot48.isUndefined = false;
                if (rpSmooth59 != null) {
                    hSprite47.smooth = rpSmooth59;
                }
                spr = hSprite47;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/golem_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Grenader":
                var get45: SpriteLib = Assets.lib.get("atlas/grenadier.atlas");
                var centerFactorX48: Null<Float> = 0.5;
                var centerFactorY48: Null<Float> = cast 0;
                var rpSmooth58: Null<Bool> = null;
                var rpParent58: h2d.Object = null;
                if (centerFactorY48 == null) {
                    centerFactorY48 = 0.0;
                }
                if (centerFactorX48 == null) {
                    centerFactorX48 = 0.0;
                }
                var hSprite48: HSprite = new HSprite(get45, "idle", 0, null);
                if (rpParent58 != null) {
                    rpParent58.addChild(hSprite48);
                }
                var pivot49: SpritePivot = hSprite48.pivot;
                pivot49.centerFactorX = cast(centerFactorX48, Float);
                pivot49.centerFactorY = cast(centerFactorY48, Float);
                pivot49.usingFactor = true;
                pivot49.isUndefined = false;
                if (rpSmooth58 != null) {
                    hSprite48.smooth = rpSmooth58;
                }
                spr = hSprite48;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/grenadier_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Hammer":
                var get46: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
                var centerFactorX49: Null<Float> = 0.5;
                var centerFactorY49: Null<Float> = cast 0;
                var rpSmooth57: Null<Bool> = null;
                var rpParent57: h2d.Object = null;
                if (centerFactorY49 == null) {
                    centerFactorY49 = 0.0;
                }
                if (centerFactorX49 == null) {
                    centerFactorX49 = 0.0;
                }
                var hSprite49: HSprite = new HSprite(get46, "idle", 0, null);
                if (rpParent57 != null) {
                    rpParent57.addChild(hSprite49);
                }
                var pivot50: SpritePivot = hSprite49.pivot;
                pivot50.centerFactorX = cast(centerFactorX49, Float);
                pivot50.centerFactorY = cast(centerFactorY49, Float);
                pivot50.usingFactor = true;
                pivot50.isUndefined = false;
                if (rpSmooth57 != null) {
                    hSprite49.smooth = rpSmooth57;
                }
                spr = hSprite49;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/hammer_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Harpy":
                var get47: SpriteLib = Assets.lib.get("atlas/Harpy.atlas");
                var centerFactorX50: Null<Float> = 0.5;
                var centerFactorY50: Null<Float> = cast 0;
                var rpSmooth56: Null<Bool> = null;
                var rpParent56: h2d.Object = null;
                if (centerFactorY50 == null) {
                    centerFactorY50 = 0.0;
                }
                if (centerFactorX50 == null) {
                    centerFactorX50 = 0.0;
                }
                var hSprite50: HSprite = new HSprite(get47, "idle", 0, null);
                if (rpParent56 != null) {
                    rpParent56.addChild(hSprite50);
                }
                var pivot51: SpritePivot = hSprite50.pivot;
                pivot51.centerFactorX = cast(centerFactorX50, Float);
                pivot51.centerFactorY = cast(centerFactorY50, Float);
                pivot51.usingFactor = true;
                pivot51.isUndefined = false;
                if (rpSmooth56 != null) {
                    hSprite50.smooth = rpSmooth56;
                }
                spr = hSprite50;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Harpy0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "HauntedArmor":
                var get48: SpriteLib = Assets.lib.get("atlas/HauntedArmor.atlas");
                var centerFactorX51: Null<Float> = 0.5;
                var centerFactorY51: Null<Float> = cast 0;
                var rpSmooth55: Null<Bool> = null;
                var rpParent55: h2d.Object = null;
                if (centerFactorY51 == null) {
                    centerFactorY51 = 0.0;
                }
                if (centerFactorX51 == null) {
                    centerFactorX51 = 0.0;
                }
                var hSprite51: HSprite = new HSprite(get48, "idle", 0, null);
                if (rpParent55 != null) {
                    rpParent55.addChild(hSprite51);
                }
                var pivot52: SpritePivot = hSprite51.pivot;
                pivot52.centerFactorX = cast(centerFactorX51, Float);
                pivot52.centerFactorY = cast(centerFactorY51, Float);
                pivot52.usingFactor = true;
                pivot52.isUndefined = false;
                if (rpSmooth55 != null) {
                    hSprite51.smooth = rpSmooth55;
                }
                spr = hSprite51;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/HauntedArmor0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Hooker":
                var get49: SpriteLib = Assets.lib.get("atlas/hooker.atlas");
                var centerFactorX52: Null<Float> = 0.5;
                var centerFactorY52: Null<Float> = cast 0;
                var rpSmooth54: Null<Bool> = null;
                var rpParent54: h2d.Object = null;
                if (centerFactorY52 == null) {
                    centerFactorY52 = 0.0;
                }
                if (centerFactorX52 == null) {
                    centerFactorX52 = 0.0;
                }
                var hSprite52: HSprite = new HSprite(get49, "idle", 0, null);
                if (rpParent54 != null) {
                    rpParent54.addChild(hSprite52);
                }
                var pivot53: SpritePivot = hSprite52.pivot;
                pivot53.centerFactorX = cast(centerFactorX52, Float);
                pivot53.centerFactorY = cast(centerFactorY52, Float);
                pivot53.usingFactor = true;
                pivot53.isUndefined = false;
                if (rpSmooth54 != null) {
                    hSprite52.smooth = rpSmooth54;
                }
                spr = hSprite52;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/hooker_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Hurler":
                var get50: SpriteLib = Assets.lib.get("atlas/Hurler.atlas");
                var centerFactorX53: Null<Float> = 0.5;
                var centerFactorY53: Null<Float> = cast 0;
                var rpSmooth53: Null<Bool> = null;
                var rpParent53: h2d.Object = null;
                if (centerFactorY53 == null) {
                    centerFactorY53 = 0.0;
                }
                if (centerFactorX53 == null) {
                    centerFactorX53 = 0.0;
                }
                var hSprite53: HSprite = new HSprite(get50, "idle", 0, null);
                if (rpParent53 != null) {
                    rpParent53.addChild(hSprite53);
                }
                var pivot54: SpritePivot = hSprite53.pivot;
                pivot54.centerFactorX = cast(centerFactorX53, Float);
                pivot54.centerFactorY = cast(centerFactorY53, Float);
                pivot54.usingFactor = true;
                pivot54.isUndefined = false;
                if (rpSmooth53 != null) {
                    hSprite53.smooth = rpSmooth53;
                }
                spr = hSprite53;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Hurler0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Imp":
                var get51: SpriteLib = Assets.lib.get("atlas/Imp.atlas");
                var centerFactorX54: Null<Float> = 0.5;
                var centerFactorY54: Null<Float> = 0.5;
                var rpSmooth52: Null<Bool> = null;
                var rpParent52: h2d.Object = null;
                if (centerFactorY54 == null) {
                    centerFactorY54 = 0.0;
                }
                if (centerFactorX54 == null) {
                    centerFactorX54 = 0.0;
                }
                var hSprite54: HSprite = new HSprite(get51, "idle", 0, null);
                if (rpParent52 != null) {
                    rpParent52.addChild(hSprite54);
                }
                var pivot55: SpritePivot = hSprite54.pivot;
                pivot55.centerFactorX = cast(centerFactorX54, Float);
                pivot55.centerFactorY = cast(centerFactorY54, Float);
                pivot55.usingFactor = true;
                pivot55.isUndefined = false;
                if (rpSmooth52 != null) {
                    hSprite54.smooth = rpSmooth52;
                }
                spr = hSprite54;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Imp0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "JavelinSnake":
                var get52: SpriteLib = Assets.lib.get("atlas/Serpent.atlas");
                var centerFactorX55: Null<Float> = 0.5;
                var centerFactorY55: Null<Float> = cast 0;
                var rpSmooth51: Null<Bool> = null;
                var rpParent51: h2d.Object = null;
                if (centerFactorY55 == null) {
                    centerFactorY55 = 0.0;
                }
                if (centerFactorX55 == null) {
                    centerFactorX55 = 0.0;
                }
                var hSprite55: HSprite = new HSprite(get52, "idle", 0, null);
                if (rpParent51 != null) {
                    rpParent51.addChild(hSprite55);
                }
                var pivot56: SpritePivot = hSprite55.pivot;
                pivot56.centerFactorX = cast(centerFactorX55, Float);
                pivot56.centerFactorY = cast(centerFactorY55, Float);
                pivot56.usingFactor = true;
                pivot56.isUndefined = false;
                if (rpSmooth51 != null) {
                    hSprite55.smooth = rpSmooth51;
                }
                spr = hSprite55;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Serpent0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "KingsFinger":
                var get53: SpriteLib = Assets.lib.get("atlas/fingerOfTheKing.atlas");
                var centerFactorX56: Null<Float> = 0.5;
                var centerFactorY56: Null<Float> = cast 0;
                var rpSmooth50: Null<Bool> = null;
                var rpParent50: h2d.Object = null;
                if (centerFactorY56 == null) {
                    centerFactorY56 = 0.0;
                }
                if (centerFactorX56 == null) {
                    centerFactorX56 = 0.0;
                }
                var hSprite56: HSprite = new HSprite(get53, "idle", 0, null);
                if (rpParent50 != null) {
                    rpParent50.addChild(hSprite56);
                }
                var pivot57: SpritePivot = hSprite56.pivot;
                pivot57.centerFactorX = cast(centerFactorX56, Float);
                pivot57.centerFactorY = cast(centerFactorY56, Float);
                pivot57.usingFactor = true;
                pivot57.isUndefined = false;
                if (rpSmooth50 != null) {
                    hSprite56.smooth = rpSmooth50;
                }
                spr = hSprite56;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/fingerOfTheKing0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "KunaiMaster":
                var get54: SpriteLib = Assets.lib.get("atlas/kunai.atlas");
                var centerFactorX57: Null<Float> = 0.5;
                var centerFactorY57: Null<Float> = cast 0;
                var rpSmooth49: Null<Bool> = null;
                var rpParent49: h2d.Object = null;
                if (centerFactorY57 == null) {
                    centerFactorY57 = 0.0;
                }
                if (centerFactorX57 == null) {
                    centerFactorX57 = 0.0;
                }
                var hSprite57: HSprite = new HSprite(get54, "idle", 0, null);
                if (rpParent49 != null) {
                    rpParent49.addChild(hSprite57);
                }
                var pivot58: SpritePivot = hSprite57.pivot;
                pivot58.centerFactorX = cast(centerFactorX57, Float);
                pivot58.centerFactorY = cast(centerFactorY57, Float);
                pivot58.usingFactor = true;
                pivot58.isUndefined = false;
                if (rpSmooth49 != null) {
                    hSprite57.smooth = rpSmooth49;
                }
                spr = hSprite57;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/kunai0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Lancer":
                var get55: SpriteLib = Assets.lib.get("atlas/lancer.atlas");
                var centerFactorX58: Null<Float> = 0.5;
                var centerFactorY58: Null<Float> = cast 0;
                var rpSmooth48: Null<Bool> = null;
                var rpParent48: h2d.Object = null;
                if (centerFactorY58 == null) {
                    centerFactorY58 = 0.0;
                }
                if (centerFactorX58 == null) {
                    centerFactorX58 = 0.0;
                }
                var hSprite58: HSprite = new HSprite(get55, "idle", 0, null);
                if (rpParent48 != null) {
                    rpParent48.addChild(hSprite58);
                }
                var pivot59: SpritePivot = hSprite58.pivot;
                pivot59.centerFactorX = cast(centerFactorX58, Float);
                pivot59.centerFactorY = cast(centerFactorY58, Float);
                pivot59.usingFactor = true;
                pivot59.isUndefined = false;
                if (rpSmooth48 != null) {
                    hSprite58.smooth = rpSmooth48;
                }
                spr = hSprite58;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/lancer_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "LancerPurple":
                var get56: SpriteLib = Assets.lib.get("atlas/lancerPurple.atlas");
                var centerFactorX59: Null<Float> = 0.5;
                var centerFactorY59: Null<Float> = cast 0;
                var rpSmooth47: Null<Bool> = null;
                var rpParent47: h2d.Object = null;
                if (centerFactorY59 == null) {
                    centerFactorY59 = 0.0;
                }
                if (centerFactorX59 == null) {
                    centerFactorX59 = 0.0;
                }
                var hSprite59: HSprite = new HSprite(get56, "idle", 0, null);
                if (rpParent47 != null) {
                    rpParent47.addChild(hSprite59);
                }
                var pivot60: SpritePivot = hSprite59.pivot;
                pivot60.centerFactorX = cast(centerFactorX59, Float);
                pivot60.centerFactorY = cast(centerFactorY59, Float);
                pivot60.usingFactor = true;
                pivot60.isUndefined = false;
                if (rpSmooth47 != null) {
                    hSprite59.smooth = rpSmooth47;
                }
                spr = hSprite59;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/lancerPurple0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "LeapingDuelyst":
                var get57: SpriteLib = Assets.lib.get("atlas/leapingDuelyst.atlas");
                var centerFactorX60: Null<Float> = 0.5;
                var centerFactorY60: Null<Float> = cast 0;
                var rpSmooth46: Null<Bool> = null;
                var rpParent46: h2d.Object = null;
                if (centerFactorY60 == null) {
                    centerFactorY60 = 0.0;
                }
                if (centerFactorX60 == null) {
                    centerFactorX60 = 0.0;
                }
                var hSprite60: HSprite = new HSprite(get57, "idle", 0, null);
                if (rpParent46 != null) {
                    rpParent46.addChild(hSprite60);
                }
                var pivot61: SpritePivot = hSprite60.pivot;
                pivot61.centerFactorX = cast(centerFactorX60, Float);
                pivot61.centerFactorY = cast(centerFactorY60, Float);
                pivot61.usingFactor = true;
                pivot61.isUndefined = false;
                if (rpSmooth46 != null) {
                    hSprite60.smooth = rpSmooth46;
                }
                spr = hSprite60;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/leapingDuelyst_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Librarian":
                var get58: SpriteLib = Assets.lib.get("atlas/Librarian.atlas");
                var centerFactorX61: Null<Float> = 0.5;
                var centerFactorY61: Null<Float> = cast 0;
                var rpSmooth45: Null<Bool> = null;
                var rpParent45: h2d.Object = null;
                if (centerFactorY61 == null) {
                    centerFactorY61 = 0.0;
                }
                if (centerFactorX61 == null) {
                    centerFactorX61 = 0.0;
                }
                var hSprite61: HSprite = new HSprite(get58, "idle", 0, null);
                if (rpParent45 != null) {
                    rpParent45.addChild(hSprite61);
                }
                var pivot62: SpritePivot = hSprite61.pivot;
                pivot62.centerFactorX = cast(centerFactorX61, Float);
                pivot62.centerFactorY = cast(centerFactorY61, Float);
                pivot62.usingFactor = true;
                pivot62.isUndefined = false;
                if (rpSmooth45 != null) {
                    hSprite61.smooth = rpSmooth45;
                }
                spr = hSprite61;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Librarian0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Mage360":
                var get59: SpriteLib = Assets.lib.get("atlas/mago360.atlas");
                var centerFactorX62: Null<Float> = 0.5;
                var centerFactorY62: Null<Float> = cast 0;
                var rpSmooth44: Null<Bool> = null;
                var rpParent44: h2d.Object = null;
                if (centerFactorY62 == null) {
                    centerFactorY62 = 0.0;
                }
                if (centerFactorX62 == null) {
                    centerFactorX62 = 0.0;
                }
                var hSprite62: HSprite = new HSprite(get59, "idle", 0, null);
                if (rpParent44 != null) {
                    rpParent44.addChild(hSprite62);
                }
                var pivot63: SpritePivot = hSprite62.pivot;
                pivot63.centerFactorX = cast(centerFactorX62, Float);
                pivot63.centerFactorY = cast(centerFactorY62, Float);
                pivot63.usingFactor = true;
                pivot63.isUndefined = false;
                if (rpSmooth44 != null) {
                    hSprite62.smooth = rpSmooth44;
                }
                spr = hSprite62;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/mago360_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Medusa":
                var get60: SpriteLib = Assets.lib.get("atlas/Medusa.atlas");
                var centerFactorX63: Null<Float> = 0.5;
                var centerFactorY63: Null<Float> = cast 0;
                var rpSmooth43: Null<Bool> = null;
                var rpParent43: h2d.Object = null;
                if (centerFactorY63 == null) {
                    centerFactorY63 = 0.0;
                }
                if (centerFactorX63 == null) {
                    centerFactorX63 = 0.0;
                }
                var hSprite63: HSprite = new HSprite(get60, "Idle", 0, null);
                if (rpParent43 != null) {
                    rpParent43.addChild(hSprite63);
                }
                var pivot64: SpritePivot = hSprite63.pivot;
                pivot64.centerFactorX = cast(centerFactorX63, Float);
                pivot64.centerFactorY = cast(centerFactorY63, Float);
                pivot64.usingFactor = true;
                pivot64.isUndefined = false;
                if (rpSmooth43 != null) {
                    hSprite63.smooth = rpSmooth43;
                }
                spr = hSprite63;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Medusa0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Merman":
                var get61: SpriteLib = Assets.lib.get("atlas/Merman.atlas");
                var centerFactorX64: Null<Float> = 0.5;
                var centerFactorY64: Null<Float> = cast 0;
                var rpSmooth42: Null<Bool> = null;
                var rpParent42: h2d.Object = null;
                if (centerFactorY64 == null) {
                    centerFactorY64 = 0.0;
                }
                if (centerFactorX64 == null) {
                    centerFactorX64 = 0.0;
                }
                var hSprite64: HSprite = new HSprite(get61, "idle", 0, null);
                if (rpParent42 != null) {
                    rpParent42.addChild(hSprite64);
                }
                var pivot65: SpritePivot = hSprite64.pivot;
                pivot65.centerFactorX = cast(centerFactorX64, Float);
                pivot65.centerFactorY = cast(centerFactorY64, Float);
                pivot65.usingFactor = true;
                pivot65.isUndefined = false;
                if (rpSmooth42 != null) {
                    hSprite64.smooth = rpSmooth42;
                }
                spr = hSprite64;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Merman0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Mimic":
                var get62: SpriteLib = Assets.lib.get("atlas/Mimic.atlas");
                var centerFactorX65: Null<Float> = 0.5;
                var centerFactorY65: Null<Float> = cast 0;
                var rpSmooth41: Null<Bool> = null;
                var rpParent41: h2d.Object = null;
                if (centerFactorY65 == null) {
                    centerFactorY65 = 0.0;
                }
                if (centerFactorX65 == null) {
                    centerFactorX65 = 0.0;
                }
                var hSprite65: HSprite = new HSprite(get62, "idle", 0, null);
                if (rpParent41 != null) {
                    rpParent41.addChild(hSprite65);
                }
                var pivot66: SpritePivot = hSprite65.pivot;
                pivot66.centerFactorX = cast(centerFactorX65, Float);
                pivot66.centerFactorY = cast(centerFactorY65, Float);
                pivot66.usingFactor = true;
                pivot66.isUndefined = false;
                if (rpSmooth41 != null) {
                    hSprite65.smooth = rpSmooth41;
                }
                spr = hSprite65;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Mimic0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "MiniWerewolf":
                var get63: SpriteLib = Assets.lib.get("atlas/werewolf.atlas");
                var centerFactorX66: Null<Float> = 0.5;
                var centerFactorY66: Null<Float> = cast 0;
                var rpSmooth40: Null<Bool> = null;
                var rpParent40: h2d.Object = null;
                if (centerFactorY66 == null) {
                    centerFactorY66 = 0.0;
                }
                if (centerFactorX66 == null) {
                    centerFactorX66 = 0.0;
                }
                var hSprite66: HSprite = new HSprite(get63, "idle", 0, null);
                if (rpParent40 != null) {
                    rpParent40.addChild(hSprite66);
                }
                var pivot67: SpritePivot = hSprite66.pivot;
                pivot67.centerFactorX = cast(centerFactorX66, Float);
                pivot67.centerFactorY = cast(centerFactorY66, Float);
                pivot67.usingFactor = true;
                pivot67.isUndefined = false;
                if (rpSmooth40 != null) {
                    hSprite66.smooth = rpSmooth40;
                }
                spr = hSprite66;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/werewolf0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Minimoth":
                var get64: SpriteLib = Assets.lib.get("atlas/Minimoth.atlas");
                var centerFactorX67: Null<Float> = 0.5;
                var centerFactorY67: Null<Float> = cast 0;
                var rpSmooth39: Null<Bool> = null;
                var rpParent39: h2d.Object = null;
                if (centerFactorY67 == null) {
                    centerFactorY67 = 0.0;
                }
                if (centerFactorX67 == null) {
                    centerFactorX67 = 0.0;
                }
                var hSprite67: HSprite = new HSprite(get64, "idle", 0, null);
                if (rpParent39 != null) {
                    rpParent39.addChild(hSprite67);
                }
                var pivot68: SpritePivot = hSprite67.pivot;
                pivot68.centerFactorX = cast(centerFactorX67, Float);
                pivot68.centerFactorY = cast(centerFactorY67, Float);
                pivot68.usingFactor = true;
                pivot68.isUndefined = false;
                if (rpSmooth39 != null) {
                    hSprite67.smooth = rpSmooth39;
                }
                spr = hSprite67;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Minimoth0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Necromant":
                var get65: SpriteLib = Assets.lib.get("atlas/Necromant.atlas");
                var centerFactorX68: Null<Float> = 0.5;
                var centerFactorY68: Null<Float> = cast 0;
                var rpSmooth38: Null<Bool> = null;
                var rpParent38: h2d.Object = null;
                if (centerFactorY68 == null) {
                    centerFactorY68 = 0.0;
                }
                if (centerFactorX68 == null) {
                    centerFactorX68 = 0.0;
                }
                var hSprite68: HSprite = new HSprite(get65, "idle", 0, null);
                if (rpParent38 != null) {
                    rpParent38.addChild(hSprite68);
                }
                var pivot69: SpritePivot = hSprite68.pivot;
                pivot69.centerFactorX = cast(centerFactorX68, Float);
                pivot69.centerFactorY = cast(centerFactorY68, Float);
                pivot69.usingFactor = true;
                pivot69.isUndefined = false;
                if (rpSmooth38 != null) {
                    hSprite68.smooth = rpSmooth38;
                }
                spr = hSprite68;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Necromant0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Ninja":
                var get66: SpriteLib = Assets.lib.get("atlas/ninja.atlas");
                var centerFactorX69: Null<Float> = 0.5;
                var centerFactorY69: Null<Float> = cast 0;
                var rpSmooth37: Null<Bool> = null;
                var rpParent37: h2d.Object = null;
                if (centerFactorY69 == null) {
                    centerFactorY69 = 0.0;
                }
                if (centerFactorX69 == null) {
                    centerFactorX69 = 0.0;
                }
                var hSprite69: HSprite = new HSprite(get66, "idle", 0, null);
                if (rpParent37 != null) {
                    rpParent37.addChild(hSprite69);
                }
                var pivot70: SpritePivot = hSprite69.pivot;
                pivot70.centerFactorX = cast(centerFactorX69, Float);
                pivot70.centerFactorY = cast(centerFactorY69, Float);
                pivot70.usingFactor = true;
                pivot70.isUndefined = false;
                if (rpSmooth37 != null) {
                    hSprite69.smooth = rpSmooth37;
                }
                spr = hSprite69;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/ninja_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "OrbLauncher":
                var get67: SpriteLib = Assets.lib.get("atlas/rockLauncher.atlas");
                var centerFactorX70: Null<Float> = 0.5;
                var centerFactorY70: Null<Float> = cast 0;
                var rpSmooth36: Null<Bool> = null;
                var rpParent36: h2d.Object = null;
                if (centerFactorY70 == null) {
                    centerFactorY70 = 0.0;
                }
                if (centerFactorX70 == null) {
                    centerFactorX70 = 0.0;
                }
                var hSprite70: HSprite = new HSprite(get67, "idle", 0, null);
                if (rpParent36 != null) {
                    rpParent36.addChild(hSprite70);
                }
                var pivot71: SpritePivot = hSprite70.pivot;
                pivot71.centerFactorX = cast(centerFactorX70, Float);
                pivot71.centerFactorY = cast(centerFactorY70, Float);
                pivot71.usingFactor = true;
                pivot71.isUndefined = false;
                if (rpSmooth36 != null) {
                    hSprite70.smooth = rpSmooth36;
                }
                spr = hSprite70;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/rockLauncher_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "PirateChief":
                var get68: SpriteLib = Assets.lib.get("atlas/pirate.atlas");
                var centerFactorX71: Null<Float> = 0.5;
                var centerFactorY71: Null<Float> = cast 0;
                var rpSmooth35: Null<Bool> = null;
                var rpParent35: h2d.Object = null;
                if (centerFactorY71 == null) {
                    centerFactorY71 = 0.0;
                }
                if (centerFactorX71 == null) {
                    centerFactorX71 = 0.0;
                }
                var hSprite71: HSprite = new HSprite(get68, "idle", 0, null);
                if (rpParent35 != null) {
                    rpParent35.addChild(hSprite71);
                }
                var pivot72: SpritePivot = hSprite71.pivot;
                pivot72.centerFactorX = cast(centerFactorX71, Float);
                pivot72.centerFactorY = cast(centerFactorY71, Float);
                pivot72.usingFactor = true;
                pivot72.isUndefined = false;
                if (rpSmooth35 != null) {
                    hSprite71.smooth = rpSmooth35;
                }
                spr = hSprite71;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/pirate_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Pitcher":
                var get69: SpriteLib = Assets.lib.get("atlas/Laurel.atlas");
                var centerFactorX72: Null<Float> = 0.5;
                var centerFactorY72: Null<Float> = cast 0;
                var rpSmooth34: Null<Bool> = null;
                var rpParent34: h2d.Object = null;
                if (centerFactorY72 == null) {
                    centerFactorY72 = 0.0;
                }
                if (centerFactorX72 == null) {
                    centerFactorX72 = 0.0;
                }
                var hSprite72: HSprite = new HSprite(get69, "idle", 0, null);
                if (rpParent34 != null) {
                    rpParent34.addChild(hSprite72);
                }
                var pivot73: SpritePivot = hSprite72.pivot;
                pivot73.centerFactorX = cast(centerFactorX72, Float);
                pivot73.centerFactorY = cast(centerFactorY72, Float);
                pivot73.usingFactor = true;
                pivot73.isUndefined = false;
                if (rpSmooth34 != null) {
                    hSprite72.smooth = rpSmooth34;
                }
                spr = hSprite72;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Laurel0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Rampager":
                var get70: SpriteLib = Assets.lib.get("atlas/Rampager.atlas");
                var centerFactorX73: Null<Float> = 0.5;
                var centerFactorY73: Null<Float> = cast 0;
                var rpSmooth33: Null<Bool> = null;
                var rpParent33: h2d.Object = null;
                if (centerFactorY73 == null) {
                    centerFactorY73 = 0.0;
                }
                if (centerFactorX73 == null) {
                    centerFactorX73 = 0.0;
                }
                var hSprite73: HSprite = new HSprite(get70, "idle", 0, null);
                if (rpParent33 != null) {
                    rpParent33.addChild(hSprite73);
                }
                var pivot74: SpritePivot = hSprite73.pivot;
                pivot74.centerFactorX = cast(centerFactorX73, Float);
                pivot74.centerFactorY = cast(centerFactorY73, Float);
                pivot74.usingFactor = true;
                pivot74.isUndefined = false;
                if (rpSmooth33 != null) {
                    hSprite73.smooth = rpSmooth33;
                }
                spr = hSprite73;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Rampager0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Rat":
                var get71: SpriteLib = Assets.lib.get("atlas/Rat.atlas");
                var centerFactorX74: Null<Float> = 0.5;
                var centerFactorY74: Null<Float> = cast 0;
                var rpSmooth32: Null<Bool> = null;
                var rpParent32: h2d.Object = null;
                if (centerFactorY74 == null) {
                    centerFactorY74 = 0.0;
                }
                if (centerFactorX74 == null) {
                    centerFactorX74 = 0.0;
                }
                var hSprite74: HSprite = new HSprite(get71, "idle", 0, null);
                if (rpParent32 != null) {
                    rpParent32.addChild(hSprite74);
                }
                var pivot75: SpritePivot = hSprite74.pivot;
                pivot75.centerFactorX = cast(centerFactorX74, Float);
                pivot75.centerFactorY = cast(centerFactorY74, Float);
                pivot75.usingFactor = true;
                pivot75.isUndefined = false;
                if (rpSmooth32 != null) {
                    hSprite74.smooth = rpSmooth32;
                }
                spr = hSprite74;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Rat0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Runner":
                var get72: SpriteLib = Assets.lib.get("atlas/heroTracker.atlas");
                var centerFactorX75: Null<Float> = 0.5;
                var centerFactorY75: Null<Float> = cast 0;
                var rpSmooth31: Null<Bool> = null;
                var rpParent31: h2d.Object = null;
                if (centerFactorY75 == null) {
                    centerFactorY75 = 0.0;
                }
                if (centerFactorX75 == null) {
                    centerFactorX75 = 0.0;
                }
                var hSprite75: HSprite = new HSprite(get72, "idle", 0, null);
                if (rpParent31 != null) {
                    rpParent31.addChild(hSprite75);
                }
                var pivot76: SpritePivot = hSprite75.pivot;
                pivot76.centerFactorX = cast(centerFactorX75, Float);
                pivot76.centerFactorY = cast(centerFactorY75, Float);
                pivot76.usingFactor = true;
                pivot76.isUndefined = false;
                if (rpSmooth31 != null) {
                    hSprite75.smooth = rpSmooth31;
                }
                spr = hSprite75;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/heroTracker_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "S_Fly":
                var get73: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
                var centerFactorX76: Null<Float> = 0.5;
                var centerFactorY76: Null<Float> = cast 0;
                var rpSmooth30: Null<Bool> = null;
                var rpParent30: h2d.Object = null;
                if (centerFactorY76 == null) {
                    centerFactorY76 = 0.0;
                }
                if (centerFactorX76 == null) {
                    centerFactorX76 = 0.0;
                }
                var hSprite76: HSprite = new HSprite(get73, "fly", 0, null);
                if (rpParent30 != null) {
                    rpParent30.addChild(hSprite76);
                }
                var pivot77: SpritePivot = hSprite76.pivot;
                pivot77.centerFactorX = cast(centerFactorX76, Float);
                pivot77.centerFactorY = cast(centerFactorY76, Float);
                pivot77.usingFactor = true;
                pivot77.isUndefined = false;
                if (rpSmooth30 != null) {
                    hSprite76.smooth = rpSmooth30;
                }
                spr = hSprite76;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/macFly_n.png", hxd.res.Image); }) : hxd.res.Image));
                var value: Null<Float> = 0.7;
                if (value == null) {
                    value = 1.0;
                }
                var sprColor: h3d.Vector = spr.color;
                var value2: Null<Float> = value;
                if (value == null) {
                    value2 = 1.0;
                }
                var n: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 3509645;
                sprColor.x = (n >> 16 & 255) / 255.0;
                sprColor.y = (n >> 8 & 255) / 255.0;
                sprColor.z = (n & 255) / 255.0;
                sprColor.w = (n >>> 24) / 255.0;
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
                var get74: SpriteLib = Assets.lib.get("atlas/Hardypet.atlas");
                var centerFactorX77: Null<Float> = 0.5;
                var centerFactorY77: Null<Float> = cast 0;
                var rpSmooth29: Null<Bool> = null;
                var rpParent29: h2d.Object = null;
                if (centerFactorY77 == null) {
                    centerFactorY77 = 0.0;
                }
                if (centerFactorX77 == null) {
                    centerFactorX77 = 0.0;
                }
                var hSprite77: HSprite = new HSprite(get74, "idle", 0, null);
                if (rpParent29 != null) {
                    rpParent29.addChild(hSprite77);
                }
                var pivot78: SpritePivot = hSprite77.pivot;
                pivot78.centerFactorX = cast(centerFactorX77, Float);
                pivot78.centerFactorY = cast(centerFactorY77, Float);
                pivot78.usingFactor = true;
                pivot78.isUndefined = false;
                if (rpSmooth29 != null) {
                    hSprite77.smooth = rpSmooth29;
                }
                spr = hSprite77;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Hardypet0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
                var get75: SpriteLib = Assets.lib.get("atlas/macFly.atlas");
                var centerFactorX80: Null<Float> = 0.5;
                var centerFactorY80: Null<Float> = cast 0;
                var rpSmooth26: Null<Bool> = null;
                var rpParent26: h2d.Object = null;
                if (centerFactorY80 == null) {
                    centerFactorY80 = 0.0;
                }
                if (centerFactorX80 == null) {
                    centerFactorX80 = 0.0;
                }
                var hSprite80: HSprite = new HSprite(get75, "fly", 0, null);
                if (rpParent26 != null) {
                    rpParent26.addChild(hSprite80);
                }
                var pivot81: SpritePivot = hSprite80.pivot;
                pivot81.centerFactorX = cast(centerFactorX80, Float);
                pivot81.centerFactorY = cast(centerFactorY80, Float);
                pivot81.usingFactor = true;
                pivot81.isUndefined = false;
                if (rpSmooth26 != null) {
                    hSprite80.smooth = rpSmooth26;
                }
                spr = hSprite80;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/macFly_n.png", hxd.res.Image); }) : hxd.res.Image));
                var value8: Null<Float> = 0.7;
                if (value8 == null) {
                    value8 = 1.0;
                }
                var sprColor2: h3d.Vector = spr.color;
                var value9: Null<Float> = value8;
                if (value8 == null) {
                    value9 = 1.0;
                }
                var n2: Int = Std.int(cast(value9, Float) * 255.0) << 24 | 11577190;
                sprColor2.x = (n2 >> 16 & 255) / 255.0;
                sprColor2.y = (n2 >> 8 & 255) / 255.0;
                sprColor2.z = (n2 & 255) / 255.0;
                sprColor2.w = (n2 >>> 24) / 255.0;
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
                var get76: SpriteLib = Assets.lib.get("atlas/Samurai.atlas");
                var centerFactorX81: Null<Float> = 0.5;
                var centerFactorY81: Null<Float> = cast 0;
                var rpSmooth25: Null<Bool> = null;
                var rpParent25: h2d.Object = null;
                if (centerFactorY81 == null) {
                    centerFactorY81 = 0.0;
                }
                if (centerFactorX81 == null) {
                    centerFactorX81 = 0.0;
                }
                var hSprite81: HSprite = new HSprite(get76, "idle", 0, null);
                if (rpParent25 != null) {
                    rpParent25.addChild(hSprite81);
                }
                var pivot82: SpritePivot = hSprite81.pivot;
                pivot82.centerFactorX = cast(centerFactorX81, Float);
                pivot82.centerFactorY = cast(centerFactorY81, Float);
                pivot82.usingFactor = true;
                pivot82.isUndefined = false;
                if (rpSmooth25 != null) {
                    hSprite81.smooth = rpSmooth25;
                }
                spr = hSprite81;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Samurai0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
                var get77: SpriteLib = Assets.lib.get("atlas/spitter.atlas");
                var centerFactorX83: Null<Float> = 0.5;
                var centerFactorY83: Null<Float> = cast 0;
                var rpSmooth23: Null<Bool> = null;
                var rpParent23: h2d.Object = null;
                if (centerFactorY83 == null) {
                    centerFactorY83 = 0.0;
                }
                if (centerFactorX83 == null) {
                    centerFactorX83 = 0.0;
                }
                var hSprite83: HSprite = new HSprite(get77, "idle", 0, null);
                if (rpParent23 != null) {
                    rpParent23.addChild(hSprite83);
                }
                var pivot84: SpritePivot = hSprite83.pivot;
                pivot84.centerFactorX = cast(centerFactorX83, Float);
                pivot84.centerFactorY = cast(centerFactorY83, Float);
                pivot84.usingFactor = true;
                pivot84.isUndefined = false;
                if (rpSmooth23 != null) {
                    hSprite83.smooth = rpSmooth23;
                }
                spr = hSprite83;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/spitter_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Shield":
                var get78: SpriteLib = Assets.lib.get("atlas/zombieShield.atlas");
                var centerFactorX84: Null<Float> = 0.5;
                var centerFactorY84: Null<Float> = cast 0;
                var rpSmooth22: Null<Bool> = null;
                var rpParent22: h2d.Object = null;
                if (centerFactorY84 == null) {
                    centerFactorY84 = 0.0;
                }
                if (centerFactorX84 == null) {
                    centerFactorX84 = 0.0;
                }
                var hSprite84: HSprite = new HSprite(get78, "idle", 0, null);
                if (rpParent22 != null) {
                    rpParent22.addChild(hSprite84);
                }
                var pivot85: SpritePivot = hSprite84.pivot;
                pivot85.centerFactorX = cast(centerFactorX84, Float);
                pivot85.centerFactorY = cast(centerFactorY84, Float);
                pivot85.usingFactor = true;
                pivot85.isUndefined = false;
                if (rpSmooth22 != null) {
                    hSprite84.smooth = rpSmooth22;
                }
                spr = hSprite84;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/zombieShield_n.png", hxd.res.Image); }) : hxd.res.Image));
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
                var get79: SpriteLib = Assets.lib.get("atlas/shocker.atlas");
                var centerFactorX86: Null<Float> = 0.5;
                var centerFactorY86: Null<Float> = cast 0;
                var rpSmooth20: Null<Bool> = null;
                var rpParent20: h2d.Object = null;
                if (centerFactorY86 == null) {
                    centerFactorY86 = 0.0;
                }
                if (centerFactorX86 == null) {
                    centerFactorX86 = 0.0;
                }
                var hSprite86: HSprite = new HSprite(get79, "idle", 0, null);
                if (rpParent20 != null) {
                    rpParent20.addChild(hSprite86);
                }
                var pivot87: SpritePivot = hSprite86.pivot;
                pivot87.centerFactorX = cast(centerFactorX86, Float);
                pivot87.centerFactorY = cast(centerFactorY86, Float);
                pivot87.usingFactor = true;
                pivot87.isUndefined = false;
                if (rpSmooth20 != null) {
                    hSprite86.smooth = rpSmooth20;
                }
                spr = hSprite86;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/shocker_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "ShopMimic":
                var get80: SpriteLib = Assets.lib.get("atlas/ShopMimic.atlas");
                var centerFactorX87: Null<Float> = 0.5;
                var centerFactorY87: Null<Float> = cast 0;
                var rpSmooth19: Null<Bool> = null;
                var rpParent19: h2d.Object = null;
                if (centerFactorY87 == null) {
                    centerFactorY87 = 0.0;
                }
                if (centerFactorX87 == null) {
                    centerFactorX87 = 0.0;
                }
                var hSprite87: HSprite = new HSprite(get80, "idle", 0, null);
                if (rpParent19 != null) {
                    rpParent19.addChild(hSprite87);
                }
                var pivot88: SpritePivot = hSprite87.pivot;
                pivot88.centerFactorX = cast(centerFactorX87, Float);
                pivot88.centerFactorY = cast(centerFactorY87, Float);
                pivot88.usingFactor = true;
                pivot88.isUndefined = false;
                if (rpSmooth19 != null) {
                    hSprite87.smooth = rpSmooth19;
                }
                spr = hSprite87;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/ShopMimic0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "SoreLooser":
                var get81: SpriteLib = Assets.lib.get("atlas/soreLooser.atlas");
                var centerFactorX88: Null<Float> = 0.5;
                var centerFactorY88: Null<Float> = cast 0;
                var rpSmooth18: Null<Bool> = null;
                var rpParent18: h2d.Object = null;
                if (centerFactorY88 == null) {
                    centerFactorY88 = 0.0;
                }
                if (centerFactorX88 == null) {
                    centerFactorX88 = 0.0;
                }
                var hSprite88: HSprite = new HSprite(get81, "idle", 0, null);
                if (rpParent18 != null) {
                    rpParent18.addChild(hSprite88);
                }
                var pivot89: SpritePivot = hSprite88.pivot;
                pivot89.centerFactorX = cast(centerFactorX88, Float);
                pivot89.centerFactorY = cast(centerFactorY88, Float);
                pivot89.usingFactor = true;
                pivot89.isUndefined = false;
                if (rpSmooth18 != null) {
                    hSprite88.smooth = rpSmooth18;
                }
                spr = hSprite88;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/soreLooser0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
                var get82: SpriteLib = Assets.lib.get("atlas/limon.atlas");
                var centerFactorX90: Null<Float> = 0.5;
                var centerFactorY90: Null<Float> = cast 0;
                var rpSmooth16: Null<Bool> = null;
                var rpParent16: h2d.Object = null;
                if (centerFactorY90 == null) {
                    centerFactorY90 = 0.0;
                }
                if (centerFactorX90 == null) {
                    centerFactorX90 = 0.0;
                }
                var hSprite90: HSprite = new HSprite(get82, "idle", 0, null);
                if (rpParent16 != null) {
                    rpParent16.addChild(hSprite90);
                }
                var pivot91: SpritePivot = hSprite90.pivot;
                pivot91.centerFactorX = cast(centerFactorX90, Float);
                pivot91.centerFactorY = cast(centerFactorY90, Float);
                pivot91.usingFactor = true;
                pivot91.isUndefined = false;
                if (rpSmooth16 != null) {
                    hSprite90.smooth = rpSmooth16;
                }
                spr = hSprite90;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/limon_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "SpikedSatyr":
                var get83: SpriteLib = Assets.lib.get("atlas/satyrSpike.atlas");
                var centerFactorX91: Null<Float> = 0.5;
                var centerFactorY91: Null<Float> = cast 0;
                var rpSmooth15: Null<Bool> = null;
                var rpParent15: h2d.Object = null;
                if (centerFactorY91 == null) {
                    centerFactorY91 = 0.0;
                }
                if (centerFactorX91 == null) {
                    centerFactorX91 = 0.0;
                }
                var hSprite91: HSprite = new HSprite(get83, "idle", 0, null);
                if (rpParent15 != null) {
                    rpParent15.addChild(hSprite91);
                }
                var pivot92: SpritePivot = hSprite91.pivot;
                pivot92.centerFactorX = cast(centerFactorX91, Float);
                pivot92.centerFactorY = cast(centerFactorY91, Float);
                pivot92.usingFactor = true;
                pivot92.isUndefined = false;
                if (rpSmooth15 != null) {
                    hSprite91.smooth = rpSmooth15;
                }
                spr = hSprite91;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/satyrSpike_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Spiker":
                var get84: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");
                var centerFactorX92: Null<Float> = 0.5;
                var centerFactorY92: Null<Float> = cast 0;
                var rpSmooth14: Null<Bool> = null;
                var rpParent14: h2d.Object = null;
                if (centerFactorY92 == null) {
                    centerFactorY92 = 0.0;
                }
                if (centerFactorX92 == null) {
                    centerFactorX92 = 0.0;
                }
                var hSprite92: HSprite = new HSprite(get84, "idle", 0, null);
                if (rpParent14 != null) {
                    rpParent14.addChild(hSprite92);
                }
                var pivot93: SpritePivot = hSprite92.pivot;
                pivot93.centerFactorX = cast(centerFactorX92, Float);
                pivot93.centerFactorY = cast(centerFactorY92, Float);
                pivot93.usingFactor = true;
                pivot93.isUndefined = false;
                if (rpSmooth14 != null) {
                    hSprite92.smooth = rpSmooth14;
                }
                spr = hSprite92;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/mushroom_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Spinner":
                var get85: SpriteLib = Assets.lib.get("atlas/spinner.atlas");
                var centerFactorX93: Null<Float> = 0.5;
                var centerFactorY93: Null<Float> = cast 0;
                var rpSmooth13: Null<Bool> = null;
                var rpParent13: h2d.Object = null;
                if (centerFactorY93 == null) {
                    centerFactorY93 = 0.0;
                }
                if (centerFactorX93 == null) {
                    centerFactorX93 = 0.0;
                }
                var hSprite93: HSprite = new HSprite(get85, "idle", 0, null);
                if (rpParent13 != null) {
                    rpParent13.addChild(hSprite93);
                }
                var pivot94: SpritePivot = hSprite93.pivot;
                pivot94.centerFactorX = cast(centerFactorX93, Float);
                pivot94.centerFactorY = cast(centerFactorY93, Float);
                pivot94.usingFactor = true;
                pivot94.isUndefined = false;
                if (rpSmooth13 != null) {
                    hSprite93.smooth = rpSmooth13;
                }
                spr = hSprite93;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/spinner_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "StompSkeleton":
                var get86: SpriteLib = Assets.lib.get("atlas/StompSkeleton.atlas");
                var centerFactorX94: Null<Float> = 0.5;
                var centerFactorY94: Null<Float> = cast 0;
                var rpSmooth12: Null<Bool> = null;
                var rpParent12: h2d.Object = null;
                if (centerFactorY94 == null) {
                    centerFactorY94 = 0.0;
                }
                if (centerFactorX94 == null) {
                    centerFactorX94 = 0.0;
                }
                var hSprite94: HSprite = new HSprite(get86, "idle", 0, null);
                if (rpParent12 != null) {
                    rpParent12.addChild(hSprite94);
                }
                var pivot95: SpritePivot = hSprite94.pivot;
                pivot95.centerFactorX = cast(centerFactorX94, Float);
                pivot95.centerFactorY = cast(centerFactorY94, Float);
                pivot95.usingFactor = true;
                pivot95.isUndefined = false;
                if (rpSmooth12 != null) {
                    hSprite94.smooth = rpSmooth12;
                }
                spr = hSprite94;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/StompSkeleton0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Stomper":
                var get87: SpriteLib = Assets.lib.get("atlas/stomper.atlas");
                var centerFactorX95: Null<Float> = 0.5;
                var centerFactorY95: Null<Float> = cast 0;
                var rpSmooth11: Null<Bool> = null;
                var rpParent11: h2d.Object = null;
                if (centerFactorY95 == null) {
                    centerFactorY95 = 0.0;
                }
                if (centerFactorX95 == null) {
                    centerFactorX95 = 0.0;
                }
                var hSprite95: HSprite = new HSprite(get87, "idle", 0, null);
                if (rpParent11 != null) {
                    rpParent11.addChild(hSprite95);
                }
                var pivot96: SpritePivot = hSprite95.pivot;
                pivot96.centerFactorX = cast(centerFactorX95, Float);
                pivot96.centerFactorY = cast(centerFactorY95, Float);
                pivot96.usingFactor = true;
                pivot96.isUndefined = false;
                if (rpSmooth11 != null) {
                    hSprite95.smooth = rpSmooth11;
                }
                spr = hSprite95;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/stomper0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "ThrowableMushroom":
                var get88: SpriteLib = Assets.lib.get("atlas/Hardy.atlas");
                var centerFactorX96: Null<Float> = 0.5;
                var centerFactorY96: Null<Float> = cast 0;
                var rpSmooth10: Null<Bool> = null;
                var rpParent10: h2d.Object = null;
                if (centerFactorY96 == null) {
                    centerFactorY96 = 0.0;
                }
                if (centerFactorX96 == null) {
                    centerFactorX96 = 0.0;
                }
                var hSprite96: HSprite = new HSprite(get88, "idle", 0, null);
                if (rpParent10 != null) {
                    rpParent10.addChild(hSprite96);
                }
                var pivot97: SpritePivot = hSprite96.pivot;
                pivot97.centerFactorX = cast(centerFactorX96, Float);
                pivot97.centerFactorY = cast(centerFactorY96, Float);
                pivot97.usingFactor = true;
                pivot97.isUndefined = false;
                if (rpSmooth10 != null) {
                    hSprite96.smooth = rpSmooth10;
                }
                spr = hSprite96;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Hardy0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Tick":
                var get89: SpriteLib = Assets.lib.get("atlas/Tick.atlas");
                var centerFactorX97: Null<Float> = 0.5;
                var centerFactorY97: Null<Float> = cast 0;
                var rpSmooth9: Null<Bool> = null;
                var rpParent9: h2d.Object = null;
                if (centerFactorY97 == null) {
                    centerFactorY97 = 0.0;
                }
                if (centerFactorX97 == null) {
                    centerFactorX97 = 0.0;
                }
                var hSprite97: HSprite = new HSprite(get89, "idle", 0, null);
                if (rpParent9 != null) {
                    rpParent9.addChild(hSprite97);
                }
                var pivot98: SpritePivot = hSprite97.pivot;
                pivot98.centerFactorX = cast(centerFactorX97, Float);
                pivot98.centerFactorY = cast(centerFactorY97, Float);
                pivot98.usingFactor = true;
                pivot98.isUndefined = false;
                if (rpSmooth9 != null) {
                    hSprite97.smooth = rpSmooth9;
                }
                spr = hSprite97;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Tick0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "TimeKeeper":
                var get90: SpriteLib = Assets.lib.get("atlas/timeKeeper.atlas");
                var centerFactorX98: Null<Float> = 0.5;
                var centerFactorY98: Null<Float> = cast 0;
                var rpSmooth8: Null<Bool> = null;
                var rpParent8: h2d.Object = null;
                if (centerFactorY98 == null) {
                    centerFactorY98 = 0.0;
                }
                if (centerFactorX98 == null) {
                    centerFactorX98 = 0.0;
                }
                var hSprite98: HSprite = new HSprite(get90, "idle", 0, null);
                if (rpParent8 != null) {
                    rpParent8.addChild(hSprite98);
                }
                var pivot99: SpritePivot = hSprite98.pivot;
                pivot99.centerFactorX = cast(centerFactorX98, Float);
                pivot99.centerFactorY = cast(centerFactorY98, Float);
                pivot99.usingFactor = true;
                pivot99.isUndefined = false;
                if (rpSmooth8 != null) {
                    hSprite98.smooth = rpSmooth8;
                }
                spr = hSprite98;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/timeKeeper0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "TimeKeeperBot":
                var get91: SpriteLib = Assets.lib.get("atlas/TimeKeeperBot.atlas");
                var centerFactorX99: Null<Float> = 0.5;
                var centerFactorY99: Null<Float> = cast 0;
                var rpSmooth7: Null<Bool> = null;
                var rpParent7: h2d.Object = null;
                if (centerFactorY99 == null) {
                    centerFactorY99 = 0.0;
                }
                if (centerFactorX99 == null) {
                    centerFactorX99 = 0.0;
                }
                var hSprite99: HSprite = new HSprite(get91, "idle", 0, null);
                if (rpParent7 != null) {
                    rpParent7.addChild(hSprite99);
                }
                var pivot100: SpritePivot = hSprite99.pivot;
                pivot100.centerFactorX = cast(centerFactorX99, Float);
                pivot100.centerFactorY = cast(centerFactorY99, Float);
                pivot100.usingFactor = true;
                pivot100.isUndefined = false;
                if (rpSmooth7 != null) {
                    hSprite99.smooth = rpSmooth7;
                }
                spr = hSprite99;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/TimeKeeperBot0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "U28_Steal":
                var get92: SpriteLib = Assets.lib.get("atlas/guillainThief.atlas");
                var centerFactorX100: Null<Float> = 0.5;
                var centerFactorY100: Null<Float> = cast 0;
                var rpSmooth6: Null<Bool> = null;
                var rpParent6: h2d.Object = null;
                if (centerFactorY100 == null) {
                    centerFactorY100 = 0.0;
                }
                if (centerFactorX100 == null) {
                    centerFactorX100 = 0.0;
                }
                var hSprite100: HSprite = new HSprite(get92, "idle", 0, null);
                if (rpParent6 != null) {
                    rpParent6.addChild(hSprite100);
                }
                var pivot101: SpritePivot = hSprite100.pivot;
                pivot101.centerFactorX = cast(centerFactorX100, Float);
                pivot101.centerFactorY = cast(centerFactorY100, Float);
                pivot101.usingFactor = true;
                pivot101.isUndefined = false;
                if (rpSmooth6 != null) {
                    hSprite100.smooth = rpSmooth6;
                }
                spr = hSprite100;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/zombie0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "U28_VacuumCleaner":
                var get93: SpriteLib = Assets.lib.get("atlas/GoldGorgerSmall.atlas");
                var centerFactorX101: Null<Float> = 0.5;
                var centerFactorY101: Null<Float> = cast 0;
                var rpSmooth5: Null<Bool> = null;
                var rpParent5: h2d.Object = null;
                if (centerFactorY101 == null) {
                    centerFactorY101 = 0.0;
                }
                if (centerFactorX101 == null) {
                    centerFactorX101 = 0.0;
                }
                var hSprite101: HSprite = new HSprite(get93, "Idle", 0, null);
                if (rpParent5 != null) {
                    rpParent5.addChild(hSprite101);
                }
                var pivot102: SpritePivot = hSprite101.pivot;
                pivot102.centerFactorX = cast(centerFactorX101, Float);
                pivot102.centerFactorY = cast(centerFactorY101, Float);
                pivot102.usingFactor = true;
                pivot102.isUndefined = false;
                if (rpSmooth5 != null) {
                    hSprite101.smooth = rpSmooth5;
                }
                spr = hSprite101;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/golem_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Werewolf":
                var get94: SpriteLib = Assets.lib.get("atlas/werewolf.atlas");
                var centerFactorX102: Null<Float> = 0.5;
                var centerFactorY102: Null<Float> = cast 0;
                var rpSmooth4: Null<Bool> = null;
                var rpParent4: h2d.Object = null;
                if (centerFactorY102 == null) {
                    centerFactorY102 = 0.0;
                }
                if (centerFactorX102 == null) {
                    centerFactorX102 = 0.0;
                }
                var hSprite102: HSprite = new HSprite(get94, "idle", 0, null);
                if (rpParent4 != null) {
                    rpParent4.addChild(hSprite102);
                }
                var pivot103: SpritePivot = hSprite102.pivot;
                pivot103.centerFactorX = cast(centerFactorX102, Float);
                pivot103.centerFactorY = cast(centerFactorY102, Float);
                pivot103.usingFactor = true;
                pivot103.isUndefined = false;
                if (rpSmooth4 != null) {
                    hSprite102.smooth = rpSmooth4;
                }
                spr = hSprite102;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/werewolf0_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Worm":
                var get95: SpriteLib = Assets.lib.get("atlas/unstableWorm.atlas");
                var centerFactorX103: Null<Float> = 0.5;
                var centerFactorY103: Null<Float> = cast 0;
                var rpSmooth3: Null<Bool> = null;
                var rpParent3: h2d.Object = null;
                if (centerFactorY103 == null) {
                    centerFactorY103 = 0.0;
                }
                if (centerFactorX103 == null) {
                    centerFactorX103 = 0.0;
                }
                var hSprite103: HSprite = new HSprite(get95, "idle", 0, null);
                if (rpParent3 != null) {
                    rpParent3.addChild(hSprite103);
                }
                var pivot104: SpritePivot = hSprite103.pivot;
                pivot104.centerFactorX = cast(centerFactorX103, Float);
                pivot104.centerFactorY = cast(centerFactorY103, Float);
                pivot104.usingFactor = true;
                pivot104.isUndefined = false;
                if (rpSmooth3 != null) {
                    hSprite103.smooth = rpSmooth3;
                }
                spr = hSprite103;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/unstableWorm_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "WormZombie":
                var get96: SpriteLib = Assets.lib.get("atlas/zombieWorm.atlas");
                var centerFactorX104: Null<Float> = 0.5;
                var centerFactorY104: Null<Float> = cast 0;
                var rpSmooth2: Null<Bool> = null;
                var rpParent2: h2d.Object = null;
                if (centerFactorY104 == null) {
                    centerFactorY104 = 0.0;
                }
                if (centerFactorX104 == null) {
                    centerFactorX104 = 0.0;
                }
                var hSprite104: HSprite = new HSprite(get96, "idle", 0, null);
                if (rpParent2 != null) {
                    rpParent2.addChild(hSprite104);
                }
                var pivot105: SpritePivot = hSprite104.pivot;
                pivot105.centerFactorX = cast(centerFactorX104, Float);
                pivot105.centerFactorY = cast(centerFactorY104, Float);
                pivot105.usingFactor = true;
                pivot105.isUndefined = false;
                if (rpSmooth2 != null) {
                    hSprite104.smooth = rpSmooth2;
                }
                spr = hSprite104;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/zombieWorm_n.png", hxd.res.Image); }) : hxd.res.Image));
            case "Zombie":
                var get97: SpriteLib = Assets.lib.get("atlas/zombie.atlas");
                var centerFactorX105: Null<Float> = 0.5;
                var centerFactorY105: Null<Float> = cast 0;
                var rpSmooth: Null<Bool> = null;
                var rpParent: h2d.Object = null;
                if (centerFactorY105 == null) {
                    centerFactorY105 = 0.0;
                }
                if (centerFactorX105 == null) {
                    centerFactorX105 = 0.0;
                }
                var hSprite105: HSprite = new HSprite(get97, "idle", 0, null);
                if (rpParent != null) {
                    rpParent.addChild(hSprite105);
                }
                var pivot106: SpritePivot = hSprite105.pivot;
                pivot106.centerFactorX = cast(centerFactorX105, Float);
                pivot106.centerFactorY = cast(centerFactorY105, Float);
                pivot106.usingFactor = true;
                pivot106.isUndefined = false;
                if (rpSmooth != null) {
                    hSprite105.smooth = rpSmooth;
                }
                spr = hSprite105;
                nrmTex = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/zombie0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
            var o1: { var lib: SpriteLib; var used: Bool; } = o.next();
            o1.used = false;
        }
        var o2: { function hasNext(): Bool; function next(): { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; }; } = this.levelCache.iterator();
        while (o2.hasNext()) {
            var o3: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; } = o2.next();
            o3.used = false;
        }
        this.shouldLoad = true;
    }

    public function reloadCache(exceptions: Array<String>): Void {
        var usedGnlAssets = new hl.types.ArrayObj();
        var key = this.cache.keys();
        var key1: String;
        while (key.hasNext()) {
            key1 = key.next();
            if (exceptions != null && exceptions.indexOf(key1, null) != -1) {
                continue;
            }
            (cast this.cache.get(key1) : { var lib: SpriteLib; var used: Bool; }).used = false;
        }
        var usedLevelAssets = new hl.types.ArrayObj();
        key = this.levelCache.keys();
        while (key.hasNext()) {
            key1 = key.next();
            if (exceptions != null && exceptions.indexOf(key1, null) != -1) {
                continue;
            }
            (cast this.levelCache.get(key1) : { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; }).used = false;
        }
        this.flushCache();
    }

    public function flushCache(): Void {
        var k: { function hasNext(): Bool; function next(): String; } = this.cache.keys();
        var k1: String;
        while (k.hasNext()) {
            k1 = k.next();
            var o: { var lib: SpriteLib; var used: Bool; };
            o = this.cache.get(k1);
            if (!o.used) {
                o.lib.destroy();
                this.cache.remove(k1);
                this.acache.remove(o.lib);
            } else {
                o.lib.ensureTexturesAllocated();
            }
        }
        k = this.levelCache.keys();
        while (k.hasNext()) {
            k1 = k.next();
            var o1: { var norm: h3d.mat.Texture; var slib: SpriteLib; var used: Bool; };
            o1 = this.levelCache.get(k1);
            if (!o1.used) {
                o1.slib.destroy();
                o1.norm.dispose();
                this.levelCache.remove(k1);
                this.acache.remove(o1.slib);
            } else {
                o1.slib.ensureTexturesAllocated();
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
