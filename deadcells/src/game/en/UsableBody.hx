// This file has been completely decompiled.
package en;

import cine.HomunculusAnal;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import shader.ColorMap;
import ui.Tooltip;

class UsableBody extends en.Interactive {
    public static var __eclids: Array<Int> = [10111, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.UsableBody);

    public var skinId: String;
    public var skin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; };

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, sk: String) {
        super(lvl, x, y);
        this.skinId = sk;
        this.skin = Cdb.getSkinInfo(this.skinId);
        var var8: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        this.dir = var8;
        this.xr = 0.5;
        super.set_targetable(true);
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public static function createFromExistingHero(h: en.Hero): en.UsableBody {
        var var7: User;
        var var2: pr.Level = h._level;
        var hCx: Int = h.cx;
        var hCy: Int = h.cy;
        var hDir: Int = h.dir;
        if (h._level == null) {
            var7 = null;
        } else {
            var7 = h._level.game.user;
        }
        var usableBody: en.UsableBody = new en.UsableBody(var2, hCx, hCy, hDir, var7.heroSkin);
        usableBody.init();
        usableBody.xr = h.xr;
        usableBody.yr = h.yr;
        return usableBody;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var animGroup: String = "dead";
        var spriteLib: SpriteLib = Assets.getHeroLib(this.skin);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(animGroup);
        super.initSprite(spriteLib, animGroup, 0.5, 0.5, Const.DP_ROOM_BACK, true, null, normalTexture);
        super.setGlowColor(0, null, null, null);
        var map: h3d.mat.Texture = Assets.getHeroColorMap(this.skin);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
        super.createConfLight("Hero");
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return this._targetable;
    }

    public override function onActivateHomunculus(by: en.Homunculus): Void {
        super.onActivateHomunculus(by);
        super.removeLightTip();
        super.removeLargeTip();
        new HomunculusAnal(by, this, true, this.skinId);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this.cd.fastCheck.exists(-1503657984)) {
            return;
        }
        var e: Tooltip = super.createLargeTip(null);
        e.title(GetText.inlineL113(Lang.t, "Corps décapité", null));
        e.activate(GetText.inlineL113(Lang.t, "Pénétrer", null), null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.UsableBody.__eclids;
    }

    public override function getCLID(): Int {
        return en.UsableBody.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var vColorMap: String;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ofString3: haxe.io.Bytes;
        var var149: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var vConsoleCmdId: String;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ofString4: haxe.io.Bytes;
        var var201: Int;
        var out15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out17: haxe.io.BytesBuffer;
        var vGlowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }>;
        var out18: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var var251: Int;
        var out19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out21: haxe.io.BytesBuffer;
        var out22: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var var294: Int;
        var var308: Int;
        var out23: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out24: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out25: haxe.io.BytesBuffer;
        var pos20: Int;
        var b20: hl.Bytes;
        var pos21: Int;
        var pos22: Int;
        var out26: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos23: Int;
        var out27: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos24: Int;
        var animationIntensity3: Null<Float>;
        var animationIntensity2: Float;
        var out28: haxe.io.BytesBuffer;
        var pos25: Int;
        var pos26: Int;
        var bytesAlignBuffer: hl.Bytes;
        var var374: Single;
        var pos27: Int;
        var out29: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos28: Int;
        var out30: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos29: Int;
        var animationMask2: Null<Int>;
        var animationMask3: Int;
        var out31: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos30: Int;
        var out32: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos31: Int;
        var out33: haxe.io.BytesBuffer;
        var pos32: Int;
        var b27: hl.Bytes;
        var pos33: Int;
        var pos34: Int;
        var out34: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos35: Int;
        var out35: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos36: Int;
        var animationSpeed2: Null<Float>;
        var animationSpeed3: Float;
        var out36: haxe.io.BytesBuffer;
        var pos37: Int;
        var pos38: Int;
        var bytesAlignBuffer2: hl.Bytes;
        var var477: Single;
        var pos39: Int;
        var glowInner2: Int;
        var out37: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos40: Int;
        var out38: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos41: Int;
        var out39: haxe.io.BytesBuffer;
        var pos42: Int;
        var b32: hl.Bytes;
        var pos43: Int;
        var pos44: Int;
        var glowKey2: Int;
        var out40: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos45: Int;
        var out41: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos46: Int;
        var out42: haxe.io.BytesBuffer;
        var pos47: Int;
        var b35: hl.Bytes;
        var pos48: Int;
        var pos49: Int;
        var out43: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos50: Int;
        var out44: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos51: Int;
        var glowOuter2: Null<Int>;
        var glowOuter3: Int;
        var out45: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos52: Int;
        var out46: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos53: Int;
        var out47: haxe.io.BytesBuffer;
        var pos54: Int;
        var b40: hl.Bytes;
        var pos55: Int;
        var pos56: Int;
        var out48: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos57: Int;
        var out49: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos58: Int;
        var isAnimated2: Null<Bool>;
        var var626: Int;
        var out50: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos59: Int;
        var out51: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos60: Int;
        var out52: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos61: Int;
        var out53: haxe.io.BytesBuffer;
        var vIncompatibleHeads: Array<{ var head: String; }>;
        var out55: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos63: Int;
        var var691: Int;
        var out56: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos64: Int;
        var out57: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos65: Int;
        var out58: haxe.io.BytesBuffer;
        var out59: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos66: Int;
        var var736: Int;
        var var741: Int;
        var out60: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos67: Int;
        var out61: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos68: Int;
        var out62: haxe.io.BytesBuffer;
        var pos69: Int;
        var b53: hl.Bytes;
        var pos70: Int;
        var pos71: Int;
        var head2: String;
        var out63: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos72: Int;
        var ofString5: haxe.io.Bytes;
        var length2: Int;
        var var789: Int;
        var out64: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos73: Int;
        var out65: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos74: Int;
        var out66: haxe.io.BytesBuffer;
        var pos75: Int;
        var b57: hl.Bytes;
        var pos76: Int;
        var pos77: Int;
        var vItem: String;
        var out67: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos78: Int;
        var ofString6: haxe.io.Bytes;
        var var841: Int;
        var out68: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos79: Int;
        var out69: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos80: Int;
        var out70: haxe.io.BytesBuffer;
        var vModel: String;
        var out71: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos81: Int;
        var ofString7: haxe.io.Bytes;
        var var893: Int;
        var out72: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos82: Int;
        var out73: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos83: Int;
        var out74: haxe.io.BytesBuffer;
        var out76: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos85: Int;
        var out77: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos86: Int;
        var out78: haxe.io.BytesBuffer;
        var vScarfs: Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>;
        var out79: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos87: Int;
        var var984: Int;
        var out80: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos88: Int;
        var out81: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos89: Int;
        var out82: haxe.io.BytesBuffer;
        var out83: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos90: Int;
        var var1029: Int;
        var var1042: Int;
        var out84: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos91: Int;
        var out85: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos92: Int;
        var out86: haxe.io.BytesBuffer;
        var pos93: Int;
        var b73: hl.Bytes;
        var pos94: Int;
        var pos95: Int;
        var attachOffX2: Float;
        var out87: haxe.io.BytesBuffer;
        var pos96: Int;
        var pos97: Int;
        var bytesAlignBuffer3: hl.Bytes;
        var var1090: Single;
        var pos98: Int;
        var var1099: Int;
        var attachOffY2: Float;
        var out88: haxe.io.BytesBuffer;
        var pos99: Int;
        var pos100: Int;
        var bytesAlignBuffer4: hl.Bytes;
        var var1117: Single;
        var pos101: Int;
        var var1126: Int;
        var out89: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos102: Int;
        var out90: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos103: Int;
        var color2: Null<Int>;
        var color3: Int;
        var out91: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos104: Int;
        var out92: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos105: Int;
        var out93: haxe.io.BytesBuffer;
        var pos106: Int;
        var b78: hl.Bytes;
        var pos107: Int;
        var pos108: Int;
        var cosOffset2: Float;
        var out94: haxe.io.BytesBuffer;
        var pos109: Int;
        var pos110: Int;
        var bytesAlignBuffer5: hl.Bytes;
        var var1198: Single;
        var pos111: Int;
        var var1207: Int;
        var count2: Int;
        var out95: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos112: Int;
        var out96: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos113: Int;
        var out97: haxe.io.BytesBuffer;
        var pos114: Int;
        var b81: hl.Bytes;
        var pos115: Int;
        var pos116: Int;
        var out98: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos117: Int;
        var out99: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos118: Int;
        var extraSprLength2: Null<Int>;
        var extraSprLength3: Int;
        var out100: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos119: Int;
        var out101: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos120: Int;
        var out102: haxe.io.BytesBuffer;
        var pos121: Int;
        var b86: hl.Bytes;
        var pos122: Int;
        var pos123: Int;
        var friction2: Float;
        var out103: haxe.io.BytesBuffer;
        var pos124: Int;
        var pos125: Int;
        var bytesAlignBuffer6: hl.Bytes;
        var var1310: Single;
        var pos126: Int;
        var var1319: Int;
        var gravity2: Float;
        var out104: haxe.io.BytesBuffer;
        var pos127: Int;
        var pos128: Int;
        var bytesAlignBuffer7: hl.Bytes;
        var var1337: Single;
        var pos129: Int;
        var var1346: Int;
        var maxLength2: Float;
        var out105: haxe.io.BytesBuffer;
        var pos130: Int;
        var pos131: Int;
        var bytesAlignBuffer8: hl.Bytes;
        var var1364: Single;
        var pos132: Int;
        var var1373: Int;
        var minLength2: Float;
        var out106: haxe.io.BytesBuffer;
        var pos133: Int;
        var pos134: Int;
        var bytesAlignBuffer9: hl.Bytes;
        var var1391: Single;
        var pos135: Int;
        var var1400: Int;
        var var1402: Int;
        var out107: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos136: Int;
        var props2: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; };
        var out108: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos137: Int;
        var var1424: Int;
        var var1450: Int;
        var out109: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos138: Int;
        var out110: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos139: Int;
        var out111: haxe.io.BytesBuffer;
        var pos140: Int;
        var b91: hl.Bytes;
        var pos141: Int;
        var pos142: Int;
        var out112: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos143: Int;
        var out113: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos144: Int;
        var backColor2: Null<Int>;
        var backColor3: Int;
        var out114: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos145: Int;
        var out115: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos146: Int;
        var out116: haxe.io.BytesBuffer;
        var pos147: Int;
        var b96: hl.Bytes;
        var pos148: Int;
        var pos149: Int;
        var customAttach2: String;
        var out117: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos150: Int;
        var ofString8: haxe.io.Bytes;
        var length3: Int;
        var var1551: Int;
        var out118: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos151: Int;
        var out119: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos152: Int;
        var out120: haxe.io.BytesBuffer;
        var pos153: Int;
        var b100: hl.Bytes;
        var pos154: Int;
        var pos155: Int;
        var out121: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos156: Int;
        var out122: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos157: Int;
        var depthScaleFactor2: Null<Float>;
        var depthScaleFactor3: Float;
        var out123: haxe.io.BytesBuffer;
        var pos158: Int;
        var pos159: Int;
        var bytesAlignBuffer10: hl.Bytes;
        var var1626: Single;
        var pos160: Int;
        var out124: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos161: Int;
        var out125: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos162: Int;
        var isCape2: Null<Bool>;
        var var1660: Int;
        var out126: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos163: Int;
        var out127: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos164: Int;
        var out128: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos165: Int;
        var linkTo2: Null<Int>;
        var linkTo3: Int;
        var out129: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos166: Int;
        var out130: haxe.io.BytesBuffer;
        var b109: hl.Bytes;
        var pos167: Int;
        var out131: haxe.io.BytesBuffer;
        var pos168: Int;
        var b110: hl.Bytes;
        var pos169: Int;
        var pos170: Int;
        var out132: haxe.io.BytesBuffer;
        var b111: hl.Bytes;
        var pos171: Int;
        var out133: haxe.io.BytesBuffer;
        var b112: hl.Bytes;
        var pos172: Int;
        var lockBehind2: Null<Bool>;
        var var1747: Int;
        var out134: haxe.io.BytesBuffer;
        var b113: hl.Bytes;
        var pos173: Int;
        var out135: haxe.io.BytesBuffer;
        var b114: hl.Bytes;
        var pos174: Int;
        var out136: haxe.io.BytesBuffer;
        var b115: hl.Bytes;
        var pos175: Int;
        var oscilFactor2: Null<Float>;
        var oscilFactor3: Float;
        var out137: haxe.io.BytesBuffer;
        var pos176: Int;
        var pos177: Int;
        var bytesAlignBuffer11: hl.Bytes;
        var var1796: Single;
        var pos178: Int;
        var out138: haxe.io.BytesBuffer;
        var b116: hl.Bytes;
        var pos179: Int;
        var out139: haxe.io.BytesBuffer;
        var b117: hl.Bytes;
        var pos180: Int;
        var rotScale2: Null<Float>;
        var rotScale3: Float;
        var out140: haxe.io.BytesBuffer;
        var pos181: Int;
        var pos182: Int;
        var bytesAlignBuffer12: hl.Bytes;
        var var1846: Single;
        var pos183: Int;
        var sprId2: String;
        var out141: haxe.io.BytesBuffer;
        var b118: hl.Bytes;
        var pos184: Int;
        var ofString9: haxe.io.Bytes;
        var length4: Int;
        var var1873: Int;
        var out142: haxe.io.BytesBuffer;
        var b119: hl.Bytes;
        var pos185: Int;
        var out143: haxe.io.BytesBuffer;
        var b120: hl.Bytes;
        var pos186: Int;
        var out144: haxe.io.BytesBuffer;
        var pos187: Int;
        var b121: hl.Bytes;
        var pos188: Int;
        var pos189: Int;
        var thickness2: Float;
        var out145: haxe.io.BytesBuffer;
        var pos190: Int;
        var pos191: Int;
        var bytesAlignBuffer13: hl.Bytes;
        var var1925: Single;
        var pos192: Int;
        super.serialize(__ctx);
        var skinId2: String = this.skinId;
        if (skinId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(skinId2, null);
            var var38: Int = ofString2.length + 1;
            if (var38 >= 0 && var38 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var38;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var38);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var v: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } = this.skin;
        if (v == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var fbits: Int = 0;
            if (v.colorMap != null) {
                fbits = fbits | 1;
            }
            if (v.consoleCmdId != null) {
                fbits = fbits | 2;
            }
            if (v.glowData != null) {
                fbits = fbits | 4;
            }
            if (v.incompatibleHeads != null) {
                fbits = fbits | 8;
            }
            if (v.item != null) {
                fbits = fbits | 16;
            }
            if (v.model != null) {
                fbits = fbits | 32;
            }
            if (v.scarfs != null) {
                fbits = fbits | 64;
            }
            var var102: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var102;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var102);
                @:privateAccess out9.pos += 4;
            }
            if (fbits & 1 != 0) {
                vColorMap = v.colorMap;
                if (vColorMap == null) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    ofString3 = haxe.io.Bytes.ofString(vColorMap, null);
                    var149 = ofString3.length + 1;
                    if (var149 >= 0 && var149 < 128) {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var149;
                    } else {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b10 = (@:privateAccess out12.b);
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var149);
                        @:privateAccess out13.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 2 != 0) {
                vConsoleCmdId = v.consoleCmdId;
                if (vConsoleCmdId == null) {
                    out14 = __ctx.out;
                    if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                        (@:privateAccess out14.__expand(0));
                    }
                    b11 = (@:privateAccess out14.b);
                    pos11 = (@:privateAccess out14.pos);
                    @:privateAccess out14.pos = pos11 + 1;
                    b11[pos11] = 0;
                } else {
                    ofString4 = haxe.io.Bytes.ofString(vConsoleCmdId, null);
                    var201 = ofString4.length + 1;
                    if (var201 >= 0 && var201 < 128) {
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                            (@:privateAccess out15.__expand(0));
                        }
                        b12 = (@:privateAccess out15.b);
                        pos12 = (@:privateAccess out15.pos);
                        @:privateAccess out15.pos = pos12 + 1;
                        b12[pos12] = var201;
                    } else {
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                            (@:privateAccess out16.__expand(0));
                        }
                        b13 = (@:privateAccess out16.b);
                        pos13 = (@:privateAccess out16.pos);
                        @:privateAccess out16.pos = pos13 + 1;
                        b13[pos13] = 128;
                        out17 = __ctx.out;
                        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                            (@:privateAccess out17.__expand(0));
                        }
                        (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var201);
                        @:privateAccess out17.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
            if (fbits & 4 != 0) {
                vGlowData = cast v.glowData;
                if (vGlowData == null) {
                    out18 = __ctx.out;
                    if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                        (@:privateAccess out18.__expand(0));
                    }
                    b14 = (@:privateAccess out18.b);
                    pos14 = (@:privateAccess out18.pos);
                    @:privateAccess out18.pos = pos14 + 1;
                    b14[pos14] = 0;
                } else {
                    var251 = vGlowData.length + 1;
                    if (var251 >= 0 && var251 < 128) {
                        out19 = __ctx.out;
                        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                            (@:privateAccess out19.__expand(0));
                        }
                        b15 = (@:privateAccess out19.b);
                        pos15 = (@:privateAccess out19.pos);
                        @:privateAccess out19.pos = pos15 + 1;
                        b15[pos15] = var251;
                    } else {
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        b16 = (@:privateAccess out20.b);
                        pos16 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos16 + 1;
                        b16[pos16] = 128;
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                            (@:privateAccess out21.__expand(0));
                        }
                        (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), var251);
                        @:privateAccess out21.pos += 4;
                    }
                    for (var16 in vGlowData) {
                        if (var16 == null) {
                            out22 = __ctx.out;
                            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                                (@:privateAccess out22.__expand(0));
                            }
                            b17 = (@:privateAccess out22.b);
                            pos17 = (@:privateAccess out22.pos);
                            @:privateAccess out22.pos = pos17 + 1;
                            b17[pos17] = 0;
                        } else {
                            var294 = 0;
                            if (var16.animationIntensity != null) {
                                var294 = var294 | 1;
                            }
                            if (var16.animationMask != null) {
                                var294 = var294 | 2;
                            }
                            if (var16.animationSpeed != null) {
                                var294 = var294 | 4;
                            }
                            if (var16.glowOuter != null) {
                                var294 = var294 | 8;
                            }
                            if (var16.isAnimated != null) {
                                var294 = var294 | 16;
                            }
                            var308 = var294 + 1;
                            if (var294 + 1 >= 0 && var294 + 1 < 128) {
                                out23 = __ctx.out;
                                if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                    (@:privateAccess out23.__expand(0));
                                }
                                b18 = (@:privateAccess out23.b);
                                pos18 = (@:privateAccess out23.pos);
                                @:privateAccess out23.pos = pos18 + 1;
                                b18[pos18] = var308;
                            } else {
                                out24 = __ctx.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                b19 = (@:privateAccess out24.b);
                                pos19 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos19 + 1;
                                b19[pos19] = 128;
                                out25 = __ctx.out;
                                pos20 = (@:privateAccess out25.pos);
                                if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                b20 = (@:privateAccess out25.b);
                                pos21 = (@:privateAccess out25.pos);
                                b20.setI32((@:privateAccess out25.pos), var308);
                                pos22 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos += 4;
                            }
                            if (var294 & 1 != 0) {
                                if (var16.animationIntensity == null) {
                                    out26 = __ctx.out;
                                    if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                                        (@:privateAccess out26.__expand(0));
                                    }
                                    b21 = (@:privateAccess out26.b);
                                    pos23 = (@:privateAccess out26.pos);
                                    @:privateAccess out26.pos = pos23 + 1;
                                    b21[pos23] = 0;
                                } else {
                                    out27 = __ctx.out;
                                    if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                        (@:privateAccess out27.__expand(0));
                                    }
                                    b22 = (@:privateAccess out27.b);
                                    pos24 = (@:privateAccess out27.pos);
                                    @:privateAccess out27.pos = pos24 + 1;
                                    b22[pos24] = 1;
                                    animationIntensity3 = var16.animationIntensity;
                                    animationIntensity2 = cast(var16.animationIntensity, Float);
                                    out28 = __ctx.out;
                                    pos25 = (@:privateAccess out28.pos);
                                    if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                                        (@:privateAccess out28.__expand(0));
                                    }
                                    pos26 = (@:privateAccess out28.pos);
                                    if ((@:privateAccess out28.pos) & 3 == 0) {
                                        (@:privateAccess out28.b).setF32((@:privateAccess out28.pos), animationIntensity2);
                                    } else {
                                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var374 = animationIntensity2;
                                        bytesAlignBuffer.setF32(0, var374);
                                        ((@:privateAccess out28.b)).blit((@:privateAccess out28.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos27 = (@:privateAccess out28.pos);
                                    @:privateAccess out28.pos += 4;
                                }
                            }
                            if (var294 & 2 != 0) {
                                if (var16.animationMask == null) {
                                    out29 = __ctx.out;
                                    if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                        (@:privateAccess out29.__expand(0));
                                    }
                                    b23 = (@:privateAccess out29.b);
                                    pos28 = (@:privateAccess out29.pos);
                                    @:privateAccess out29.pos = pos28 + 1;
                                    b23[pos28] = 0;
                                } else {
                                    out30 = __ctx.out;
                                    if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                        (@:privateAccess out30.__expand(0));
                                    }
                                    b24 = (@:privateAccess out30.b);
                                    pos29 = (@:privateAccess out30.pos);
                                    @:privateAccess out30.pos = pos29 + 1;
                                    b24[pos29] = 1;
                                    animationMask2 = var16.animationMask;
                                    animationMask3 = cast(var16.animationMask, Int);
                                    if (animationMask3 >= 0 && animationMask3 < 128) {
                                        out31 = __ctx.out;
                                        if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                            (@:privateAccess out31.__expand(0));
                                        }
                                        b25 = (@:privateAccess out31.b);
                                        pos30 = (@:privateAccess out31.pos);
                                        @:privateAccess out31.pos = pos30 + 1;
                                        b25[pos30] = animationMask3;
                                    } else {
                                        out32 = __ctx.out;
                                        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                                            (@:privateAccess out32.__expand(0));
                                        }
                                        b26 = (@:privateAccess out32.b);
                                        pos31 = (@:privateAccess out32.pos);
                                        @:privateAccess out32.pos = pos31 + 1;
                                        b26[pos31] = 128;
                                        out33 = __ctx.out;
                                        pos32 = (@:privateAccess out33.pos);
                                        if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                                            (@:privateAccess out33.__expand(0));
                                        }
                                        b27 = (@:privateAccess out33.b);
                                        pos33 = (@:privateAccess out33.pos);
                                        b27.setI32((@:privateAccess out33.pos), animationMask3);
                                        pos34 = (@:privateAccess out33.pos);
                                        @:privateAccess out33.pos += 4;
                                    }
                                }
                            }
                            if (var294 & 4 != 0) {
                                if (var16.animationSpeed == null) {
                                    out34 = __ctx.out;
                                    if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                                        (@:privateAccess out34.__expand(0));
                                    }
                                    b28 = (@:privateAccess out34.b);
                                    pos35 = (@:privateAccess out34.pos);
                                    @:privateAccess out34.pos = pos35 + 1;
                                    b28[pos35] = 0;
                                } else {
                                    out35 = __ctx.out;
                                    if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                                        (@:privateAccess out35.__expand(0));
                                    }
                                    b29 = (@:privateAccess out35.b);
                                    pos36 = (@:privateAccess out35.pos);
                                    @:privateAccess out35.pos = pos36 + 1;
                                    b29[pos36] = 1;
                                    animationSpeed2 = var16.animationSpeed;
                                    animationSpeed3 = cast(var16.animationSpeed, Float);
                                    out36 = __ctx.out;
                                    pos37 = (@:privateAccess out36.pos);
                                    if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                                        (@:privateAccess out36.__expand(0));
                                    }
                                    pos38 = (@:privateAccess out36.pos);
                                    if ((@:privateAccess out36.pos) & 3 == 0) {
                                        (@:privateAccess out36.b).setF32((@:privateAccess out36.pos), animationSpeed3);
                                    } else {
                                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                        var477 = animationSpeed3;
                                        bytesAlignBuffer2.setF32(0, var477);
                                        ((@:privateAccess out36.b)).blit((@:privateAccess out36.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                    }
                                    pos39 = (@:privateAccess out36.pos);
                                    @:privateAccess out36.pos += 4;
                                }
                            }
                            glowInner2 = var16.glowInner;
                            if (glowInner2 >= 0 && glowInner2 < 128) {
                                out37 = __ctx.out;
                                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                                    (@:privateAccess out37.__expand(0));
                                }
                                b30 = (@:privateAccess out37.b);
                                pos40 = (@:privateAccess out37.pos);
                                @:privateAccess out37.pos = pos40 + 1;
                                b30[pos40] = glowInner2;
                            } else {
                                out38 = __ctx.out;
                                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                    (@:privateAccess out38.__expand(0));
                                }
                                b31 = (@:privateAccess out38.b);
                                pos41 = (@:privateAccess out38.pos);
                                @:privateAccess out38.pos = pos41 + 1;
                                b31[pos41] = 128;
                                out39 = __ctx.out;
                                pos42 = (@:privateAccess out39.pos);
                                if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                                    (@:privateAccess out39.__expand(0));
                                }
                                b32 = (@:privateAccess out39.b);
                                pos43 = (@:privateAccess out39.pos);
                                b32.setI32((@:privateAccess out39.pos), glowInner2);
                                pos44 = (@:privateAccess out39.pos);
                                @:privateAccess out39.pos += 4;
                            }
                            glowKey2 = var16.glowKey;
                            if (glowKey2 >= 0 && glowKey2 < 128) {
                                out40 = __ctx.out;
                                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                                    (@:privateAccess out40.__expand(0));
                                }
                                b33 = (@:privateAccess out40.b);
                                pos45 = (@:privateAccess out40.pos);
                                @:privateAccess out40.pos = pos45 + 1;
                                b33[pos45] = glowKey2;
                            } else {
                                out41 = __ctx.out;
                                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                                    (@:privateAccess out41.__expand(0));
                                }
                                b34 = (@:privateAccess out41.b);
                                pos46 = (@:privateAccess out41.pos);
                                @:privateAccess out41.pos = pos46 + 1;
                                b34[pos46] = 128;
                                out42 = __ctx.out;
                                pos47 = (@:privateAccess out42.pos);
                                if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                                    (@:privateAccess out42.__expand(0));
                                }
                                b35 = (@:privateAccess out42.b);
                                pos48 = (@:privateAccess out42.pos);
                                b35.setI32((@:privateAccess out42.pos), glowKey2);
                                pos49 = (@:privateAccess out42.pos);
                                @:privateAccess out42.pos += 4;
                            }
                            if (var294 & 8 != 0) {
                                if (var16.glowOuter == null) {
                                    out43 = __ctx.out;
                                    if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                                        (@:privateAccess out43.__expand(0));
                                    }
                                    b36 = (@:privateAccess out43.b);
                                    pos50 = (@:privateAccess out43.pos);
                                    @:privateAccess out43.pos = pos50 + 1;
                                    b36[pos50] = 0;
                                } else {
                                    out44 = __ctx.out;
                                    if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                        (@:privateAccess out44.__expand(0));
                                    }
                                    b37 = (@:privateAccess out44.b);
                                    pos51 = (@:privateAccess out44.pos);
                                    @:privateAccess out44.pos = pos51 + 1;
                                    b37[pos51] = 1;
                                    glowOuter2 = var16.glowOuter;
                                    glowOuter3 = cast(var16.glowOuter, Int);
                                    if (glowOuter3 >= 0 && glowOuter3 < 128) {
                                        out45 = __ctx.out;
                                        if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                            (@:privateAccess out45.__expand(0));
                                        }
                                        b38 = (@:privateAccess out45.b);
                                        pos52 = (@:privateAccess out45.pos);
                                        @:privateAccess out45.pos = pos52 + 1;
                                        b38[pos52] = glowOuter3;
                                    } else {
                                        out46 = __ctx.out;
                                        if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                                            (@:privateAccess out46.__expand(0));
                                        }
                                        b39 = (@:privateAccess out46.b);
                                        pos53 = (@:privateAccess out46.pos);
                                        @:privateAccess out46.pos = pos53 + 1;
                                        b39[pos53] = 128;
                                        out47 = __ctx.out;
                                        pos54 = (@:privateAccess out47.pos);
                                        if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                                            (@:privateAccess out47.__expand(0));
                                        }
                                        b40 = (@:privateAccess out47.b);
                                        pos55 = (@:privateAccess out47.pos);
                                        b40.setI32((@:privateAccess out47.pos), glowOuter3);
                                        pos56 = (@:privateAccess out47.pos);
                                        @:privateAccess out47.pos += 4;
                                    }
                                }
                            }
                            if (var294 & 16 != 0) {
                                if (var16.isAnimated == null) {
                                    out48 = __ctx.out;
                                    if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                        (@:privateAccess out48.__expand(0));
                                    }
                                    b41 = (@:privateAccess out48.b);
                                    pos57 = (@:privateAccess out48.pos);
                                    @:privateAccess out48.pos = pos57 + 1;
                                    b41[pos57] = 0;
                                } else {
                                    out49 = __ctx.out;
                                    if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                        (@:privateAccess out49.__expand(0));
                                    }
                                    b42 = (@:privateAccess out49.b);
                                    pos58 = (@:privateAccess out49.pos);
                                    @:privateAccess out49.pos = pos58 + 1;
                                    b42[pos58] = 1;
                                    isAnimated2 = var16.isAnimated;
                                    var626 = (cast(var16.isAnimated, Bool) ? 1 : 0);
                                    out50 = __ctx.out;
                                    if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                        (@:privateAccess out50.__expand(0));
                                    }
                                    b43 = (@:privateAccess out50.b);
                                    pos59 = (@:privateAccess out50.pos);
                                    @:privateAccess out50.pos = pos59 + 1;
                                    b43[pos59] = var626;
                                }
                            }
                        }
                    }
                }
            }
            var vGroup: Int = v.group;
            if (vGroup >= 0 && vGroup < 128) {
                out51 = __ctx.out;
                if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                    (@:privateAccess out51.__expand(0));
                }
                b44 = (@:privateAccess out51.b);
                pos60 = (@:privateAccess out51.pos);
                @:privateAccess out51.pos = pos60 + 1;
                b44[pos60] = vGroup;
            } else {
                out52 = __ctx.out;
                if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                    (@:privateAccess out52.__expand(0));
                }
                b45 = (@:privateAccess out52.b);
                pos61 = (@:privateAccess out52.pos);
                @:privateAccess out52.pos = pos61 + 1;
                b45[pos61] = 128;
                out53 = __ctx.out;
                if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                    (@:privateAccess out53.__expand(0));
                }
                (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), vGroup);
                @:privateAccess out53.pos += 4;
            }
            var var667: Int = (v.head ? 1 : 0);
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b46: hl.Bytes = (@:privateAccess out54.b);
            var pos62: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos62 + 1;
            b46[pos62] = var667;
            if (fbits & 8 != 0) {
                vIncompatibleHeads = cast v.incompatibleHeads;
                if (vIncompatibleHeads == null) {
                    out55 = __ctx.out;
                    if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                        (@:privateAccess out55.__expand(0));
                    }
                    b47 = (@:privateAccess out55.b);
                    pos63 = (@:privateAccess out55.pos);
                    @:privateAccess out55.pos = pos63 + 1;
                    b47[pos63] = 0;
                } else {
                    var691 = vIncompatibleHeads.length + 1;
                    if (var691 >= 0 && var691 < 128) {
                        out56 = __ctx.out;
                        if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                            (@:privateAccess out56.__expand(0));
                        }
                        b48 = (@:privateAccess out56.b);
                        pos64 = (@:privateAccess out56.pos);
                        @:privateAccess out56.pos = pos64 + 1;
                        b48[pos64] = var691;
                    } else {
                        out57 = __ctx.out;
                        if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                            (@:privateAccess out57.__expand(0));
                        }
                        b49 = (@:privateAccess out57.b);
                        pos65 = (@:privateAccess out57.pos);
                        @:privateAccess out57.pos = pos65 + 1;
                        b49[pos65] = 128;
                        out58 = __ctx.out;
                        if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                            (@:privateAccess out58.__expand(0));
                        }
                        (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var691);
                        @:privateAccess out58.pos += 4;
                    }
                    for (var28 in vIncompatibleHeads) {
                        if (var28 == null) {
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            b50 = (@:privateAccess out59.b);
                            pos66 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos66 + 1;
                            b50[pos66] = 0;
                        } else {
                            var736 = 0;
                            if (var28.head != null) {
                                var736 = var736 | 1;
                            }
                            var741 = var736 + 1;
                            if (var736 + 1 >= 0 && var736 + 1 < 128) {
                                out60 = __ctx.out;
                                if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                    (@:privateAccess out60.__expand(0));
                                }
                                b51 = (@:privateAccess out60.b);
                                pos67 = (@:privateAccess out60.pos);
                                @:privateAccess out60.pos = pos67 + 1;
                                b51[pos67] = var741;
                            } else {
                                out61 = __ctx.out;
                                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                    (@:privateAccess out61.__expand(0));
                                }
                                b52 = (@:privateAccess out61.b);
                                pos68 = (@:privateAccess out61.pos);
                                @:privateAccess out61.pos = pos68 + 1;
                                b52[pos68] = 128;
                                out62 = __ctx.out;
                                pos69 = (@:privateAccess out62.pos);
                                if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                                    (@:privateAccess out62.__expand(0));
                                }
                                b53 = (@:privateAccess out62.b);
                                pos70 = (@:privateAccess out62.pos);
                                b53.setI32((@:privateAccess out62.pos), var741);
                                pos71 = (@:privateAccess out62.pos);
                                @:privateAccess out62.pos += 4;
                            }
                            if (var736 & 1 != 0) {
                                head2 = var28.head;
                                if (head2 == null) {
                                    out63 = __ctx.out;
                                    if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                                        (@:privateAccess out63.__expand(0));
                                    }
                                    b54 = (@:privateAccess out63.b);
                                    pos72 = (@:privateAccess out63.pos);
                                    @:privateAccess out63.pos = pos72 + 1;
                                    b54[pos72] = 0;
                                } else {
                                    ofString5 = haxe.io.Bytes.ofString(head2, null);
                                    length2 = ofString5.length;
                                    var789 = ofString5.length + 1;
                                    if (var789 >= 0 && var789 < 128) {
                                        out64 = __ctx.out;
                                        if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                            (@:privateAccess out64.__expand(0));
                                        }
                                        b55 = (@:privateAccess out64.b);
                                        pos73 = (@:privateAccess out64.pos);
                                        @:privateAccess out64.pos = pos73 + 1;
                                        b55[pos73] = var789;
                                    } else {
                                        out65 = __ctx.out;
                                        if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                            (@:privateAccess out65.__expand(0));
                                        }
                                        b56 = (@:privateAccess out65.b);
                                        pos74 = (@:privateAccess out65.pos);
                                        @:privateAccess out65.pos = pos74 + 1;
                                        b56[pos74] = 128;
                                        out66 = __ctx.out;
                                        pos75 = (@:privateAccess out66.pos);
                                        if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                                            (@:privateAccess out66.__expand(0));
                                        }
                                        b57 = (@:privateAccess out66.b);
                                        pos76 = (@:privateAccess out66.pos);
                                        b57.setI32((@:privateAccess out66.pos), var789);
                                        pos77 = (@:privateAccess out66.pos);
                                        @:privateAccess out66.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                                }
                            }
                        }
                    }
                }
            }
            if (fbits & 16 != 0) {
                vItem = v.item;
                if (vItem == null) {
                    out67 = __ctx.out;
                    if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                        (@:privateAccess out67.__expand(0));
                    }
                    b58 = (@:privateAccess out67.b);
                    pos78 = (@:privateAccess out67.pos);
                    @:privateAccess out67.pos = pos78 + 1;
                    b58[pos78] = 0;
                } else {
                    ofString6 = haxe.io.Bytes.ofString(vItem, null);
                    var841 = ofString6.length + 1;
                    if (var841 >= 0 && var841 < 128) {
                        out68 = __ctx.out;
                        if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                            (@:privateAccess out68.__expand(0));
                        }
                        b59 = (@:privateAccess out68.b);
                        pos79 = (@:privateAccess out68.pos);
                        @:privateAccess out68.pos = pos79 + 1;
                        b59[pos79] = var841;
                    } else {
                        out69 = __ctx.out;
                        if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                            (@:privateAccess out69.__expand(0));
                        }
                        b60 = (@:privateAccess out69.b);
                        pos80 = (@:privateAccess out69.pos);
                        @:privateAccess out69.pos = pos80 + 1;
                        b60[pos80] = 128;
                        out70 = __ctx.out;
                        if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                            (@:privateAccess out70.__expand(0));
                        }
                        (@:privateAccess out70.b).setI32((@:privateAccess out70.pos), var841);
                        @:privateAccess out70.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
            }
            if (fbits & 32 != 0) {
                vModel = v.model;
                if (vModel == null) {
                    out71 = __ctx.out;
                    if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                        (@:privateAccess out71.__expand(0));
                    }
                    b61 = (@:privateAccess out71.b);
                    pos81 = (@:privateAccess out71.pos);
                    @:privateAccess out71.pos = pos81 + 1;
                    b61[pos81] = 0;
                } else {
                    ofString7 = haxe.io.Bytes.ofString(vModel, null);
                    var893 = ofString7.length + 1;
                    if (var893 >= 0 && var893 < 128) {
                        out72 = __ctx.out;
                        if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                            (@:privateAccess out72.__expand(0));
                        }
                        b62 = (@:privateAccess out72.b);
                        pos82 = (@:privateAccess out72.pos);
                        @:privateAccess out72.pos = pos82 + 1;
                        b62[pos82] = var893;
                    } else {
                        out73 = __ctx.out;
                        if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                            (@:privateAccess out73.__expand(0));
                        }
                        b63 = (@:privateAccess out73.b);
                        pos83 = (@:privateAccess out73.pos);
                        @:privateAccess out73.pos = pos83 + 1;
                        b63[pos83] = 128;
                        out74 = __ctx.out;
                        if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                            (@:privateAccess out74.__expand(0));
                        }
                        (@:privateAccess out74.b).setI32((@:privateAccess out74.pos), var893);
                        @:privateAccess out74.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
            var var929: Int = (v.onlyDefaultHead ? 1 : 0);
            var out75: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                (@:privateAccess out75.__expand(0));
            }
            var b64: hl.Bytes = (@:privateAccess out75.b);
            var pos84: Int = (@:privateAccess out75.pos);
            @:privateAccess out75.pos = pos84 + 1;
            b64[pos84] = var929;
            var vScarfBlendMode: Int = v.scarfBlendMode;
            if (vScarfBlendMode >= 0 && vScarfBlendMode < 128) {
                out76 = __ctx.out;
                if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                    (@:privateAccess out76.__expand(0));
                }
                b65 = (@:privateAccess out76.b);
                pos85 = (@:privateAccess out76.pos);
                @:privateAccess out76.pos = pos85 + 1;
                b65[pos85] = vScarfBlendMode;
            } else {
                out77 = __ctx.out;
                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                    (@:privateAccess out77.__expand(0));
                }
                b66 = (@:privateAccess out77.b);
                pos86 = (@:privateAccess out77.pos);
                @:privateAccess out77.pos = pos86 + 1;
                b66[pos86] = 128;
                out78 = __ctx.out;
                if ((@:privateAccess out78.size) < (@:privateAccess out78.pos) + 4) {
                    (@:privateAccess out78.__expand(0));
                }
                (@:privateAccess out78.b).setI32((@:privateAccess out78.pos), vScarfBlendMode);
                @:privateAccess out78.pos += 4;
            }
            if (fbits & 64 != 0) {
                vScarfs = cast v.scarfs;
                if (vScarfs == null) {
                    out79 = __ctx.out;
                    if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                        (@:privateAccess out79.__expand(0));
                    }
                    b67 = (@:privateAccess out79.b);
                    pos87 = (@:privateAccess out79.pos);
                    @:privateAccess out79.pos = pos87 + 1;
                    b67[pos87] = 0;
                } else {
                    var984 = vScarfs.length + 1;
                    if (var984 >= 0 && var984 < 128) {
                        out80 = __ctx.out;
                        if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                            (@:privateAccess out80.__expand(0));
                        }
                        b68 = (@:privateAccess out80.b);
                        pos88 = (@:privateAccess out80.pos);
                        @:privateAccess out80.pos = pos88 + 1;
                        b68[pos88] = var984;
                    } else {
                        out81 = __ctx.out;
                        if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                            (@:privateAccess out81.__expand(0));
                        }
                        b69 = (@:privateAccess out81.b);
                        pos89 = (@:privateAccess out81.pos);
                        @:privateAccess out81.pos = pos89 + 1;
                        b69[pos89] = 128;
                        out82 = __ctx.out;
                        if ((@:privateAccess out82.size) < (@:privateAccess out82.pos) + 4) {
                            (@:privateAccess out82.__expand(0));
                        }
                        (@:privateAccess out82.b).setI32((@:privateAccess out82.pos), var984);
                        @:privateAccess out82.pos += 4;
                    }
                    for (var29 in vScarfs) {
                        if (var29 == null) {
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                                (@:privateAccess out83.__expand(0));
                            }
                            b70 = (@:privateAccess out83.b);
                            pos90 = (@:privateAccess out83.pos);
                            @:privateAccess out83.pos = pos90 + 1;
                            b70[pos90] = 0;
                        } else {
                            var1029 = 0;
                            if (var29.color != null) {
                                var1029 = var1029 | 1;
                            }
                            if (var29.extraSprLength != null) {
                                var1029 = var1029 | 2;
                            }
                            if (var29.props != null) {
                                var1029 = var1029 | 4;
                            }
                            if (var29.sprId != null) {
                                var1029 = var1029 | 8;
                            }
                            var1042 = var1029 + 1;
                            if (var1029 + 1 >= 0 && var1029 + 1 < 128) {
                                out84 = __ctx.out;
                                if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                    (@:privateAccess out84.__expand(0));
                                }
                                b71 = (@:privateAccess out84.b);
                                pos91 = (@:privateAccess out84.pos);
                                @:privateAccess out84.pos = pos91 + 1;
                                b71[pos91] = var1042;
                            } else {
                                out85 = __ctx.out;
                                if ((@:privateAccess out85.pos) == (@:privateAccess out85.size)) {
                                    (@:privateAccess out85.__expand(0));
                                }
                                b72 = (@:privateAccess out85.b);
                                pos92 = (@:privateAccess out85.pos);
                                @:privateAccess out85.pos = pos92 + 1;
                                b72[pos92] = 128;
                                out86 = __ctx.out;
                                pos93 = (@:privateAccess out86.pos);
                                if ((@:privateAccess out86.size) < (@:privateAccess out86.pos) + 4) {
                                    (@:privateAccess out86.__expand(0));
                                }
                                b73 = (@:privateAccess out86.b);
                                pos94 = (@:privateAccess out86.pos);
                                b73.setI32((@:privateAccess out86.pos), var1042);
                                pos95 = (@:privateAccess out86.pos);
                                @:privateAccess out86.pos += 4;
                            }
                            attachOffX2 = var29.attachOffX;
                            out87 = __ctx.out;
                            pos96 = (@:privateAccess out87.pos);
                            if ((@:privateAccess out87.size) < (@:privateAccess out87.pos) + 4) {
                                (@:privateAccess out87.__expand(0));
                            }
                            pos97 = (@:privateAccess out87.pos);
                            if ((@:privateAccess out87.pos) & 3 == 0) {
                                (@:privateAccess out87.b).setF32((@:privateAccess out87.pos), attachOffX2);
                            } else {
                                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1090 = attachOffX2;
                                bytesAlignBuffer3.setF32(0, var1090);
                                ((@:privateAccess out87.b)).blit((@:privateAccess out87.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos98 = (@:privateAccess out87.pos);
                            var1099 = (@:privateAccess out87.pos) + 4;
                            @:privateAccess out87.pos = var1099;
                            attachOffY2 = var29.attachOffY;
                            out88 = __ctx.out;
                            pos99 = (@:privateAccess out88.pos);
                            if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                (@:privateAccess out88.__expand(0));
                            }
                            pos100 = (@:privateAccess out88.pos);
                            if ((@:privateAccess out88.pos) & 3 == 0) {
                                (@:privateAccess out88.b).setF32((@:privateAccess out88.pos), attachOffY2);
                            } else {
                                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1117 = attachOffY2;
                                bytesAlignBuffer4.setF32(0, var1117);
                                ((@:privateAccess out88.b)).blit((@:privateAccess out88.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos101 = (@:privateAccess out88.pos);
                            var1126 = (@:privateAccess out88.pos) + 4;
                            @:privateAccess out88.pos = var1126;
                            if (var1029 & 1 != 0) {
                                if (var29.color == null) {
                                    out89 = __ctx.out;
                                    if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                                        (@:privateAccess out89.__expand(0));
                                    }
                                    b74 = (@:privateAccess out89.b);
                                    pos102 = (@:privateAccess out89.pos);
                                    @:privateAccess out89.pos = pos102 + 1;
                                    b74[pos102] = 0;
                                } else {
                                    out90 = __ctx.out;
                                    if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                        (@:privateAccess out90.__expand(0));
                                    }
                                    b75 = (@:privateAccess out90.b);
                                    pos103 = (@:privateAccess out90.pos);
                                    @:privateAccess out90.pos = pos103 + 1;
                                    b75[pos103] = 1;
                                    color2 = var29.color;
                                    color3 = cast(var29.color, Int);
                                    if (color3 >= 0 && color3 < 128) {
                                        out91 = __ctx.out;
                                        if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                                            (@:privateAccess out91.__expand(0));
                                        }
                                        b76 = (@:privateAccess out91.b);
                                        pos104 = (@:privateAccess out91.pos);
                                        @:privateAccess out91.pos = pos104 + 1;
                                        b76[pos104] = color3;
                                    } else {
                                        out92 = __ctx.out;
                                        if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                                            (@:privateAccess out92.__expand(0));
                                        }
                                        b77 = (@:privateAccess out92.b);
                                        pos105 = (@:privateAccess out92.pos);
                                        @:privateAccess out92.pos = pos105 + 1;
                                        b77[pos105] = 128;
                                        out93 = __ctx.out;
                                        pos106 = (@:privateAccess out93.pos);
                                        if ((@:privateAccess out93.size) < (@:privateAccess out93.pos) + 4) {
                                            (@:privateAccess out93.__expand(0));
                                        }
                                        b78 = (@:privateAccess out93.b);
                                        pos107 = (@:privateAccess out93.pos);
                                        b78.setI32((@:privateAccess out93.pos), color3);
                                        pos108 = (@:privateAccess out93.pos);
                                        @:privateAccess out93.pos += 4;
                                    }
                                }
                            }
                            cosOffset2 = var29.cosOffset;
                            out94 = __ctx.out;
                            pos109 = (@:privateAccess out94.pos);
                            if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                                (@:privateAccess out94.__expand(0));
                            }
                            pos110 = (@:privateAccess out94.pos);
                            if ((@:privateAccess out94.pos) & 3 == 0) {
                                (@:privateAccess out94.b).setF32((@:privateAccess out94.pos), cosOffset2);
                            } else {
                                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1198 = cosOffset2;
                                bytesAlignBuffer5.setF32(0, var1198);
                                ((@:privateAccess out94.b)).blit((@:privateAccess out94.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos111 = (@:privateAccess out94.pos);
                            var1207 = (@:privateAccess out94.pos) + 4;
                            @:privateAccess out94.pos = var1207;
                            count2 = var29.count;
                            if (count2 >= 0 && count2 < 128) {
                                out95 = __ctx.out;
                                if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                                    (@:privateAccess out95.__expand(0));
                                }
                                b79 = (@:privateAccess out95.b);
                                pos112 = (@:privateAccess out95.pos);
                                @:privateAccess out95.pos = pos112 + 1;
                                b79[pos112] = count2;
                            } else {
                                out96 = __ctx.out;
                                if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                    (@:privateAccess out96.__expand(0));
                                }
                                b80 = (@:privateAccess out96.b);
                                pos113 = (@:privateAccess out96.pos);
                                @:privateAccess out96.pos = pos113 + 1;
                                b80[pos113] = 128;
                                out97 = __ctx.out;
                                pos114 = (@:privateAccess out97.pos);
                                if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                                    (@:privateAccess out97.__expand(0));
                                }
                                b81 = (@:privateAccess out97.b);
                                pos115 = (@:privateAccess out97.pos);
                                b81.setI32((@:privateAccess out97.pos), count2);
                                pos116 = (@:privateAccess out97.pos);
                                @:privateAccess out97.pos += 4;
                            }
                            if (var1029 & 2 != 0) {
                                if (var29.extraSprLength == null) {
                                    out98 = __ctx.out;
                                    if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                                        (@:privateAccess out98.__expand(0));
                                    }
                                    b82 = (@:privateAccess out98.b);
                                    pos117 = (@:privateAccess out98.pos);
                                    @:privateAccess out98.pos = pos117 + 1;
                                    b82[pos117] = 0;
                                } else {
                                    out99 = __ctx.out;
                                    if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                        (@:privateAccess out99.__expand(0));
                                    }
                                    b83 = (@:privateAccess out99.b);
                                    pos118 = (@:privateAccess out99.pos);
                                    @:privateAccess out99.pos = pos118 + 1;
                                    b83[pos118] = 1;
                                    extraSprLength2 = var29.extraSprLength;
                                    extraSprLength3 = cast(var29.extraSprLength, Int);
                                    if (extraSprLength3 >= 0 && extraSprLength3 < 128) {
                                        out100 = __ctx.out;
                                        if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                                            (@:privateAccess out100.__expand(0));
                                        }
                                        b84 = (@:privateAccess out100.b);
                                        pos119 = (@:privateAccess out100.pos);
                                        @:privateAccess out100.pos = pos119 + 1;
                                        b84[pos119] = extraSprLength3;
                                    } else {
                                        out101 = __ctx.out;
                                        if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                            (@:privateAccess out101.__expand(0));
                                        }
                                        b85 = (@:privateAccess out101.b);
                                        pos120 = (@:privateAccess out101.pos);
                                        @:privateAccess out101.pos = pos120 + 1;
                                        b85[pos120] = 128;
                                        out102 = __ctx.out;
                                        pos121 = (@:privateAccess out102.pos);
                                        if ((@:privateAccess out102.size) < (@:privateAccess out102.pos) + 4) {
                                            (@:privateAccess out102.__expand(0));
                                        }
                                        b86 = (@:privateAccess out102.b);
                                        pos122 = (@:privateAccess out102.pos);
                                        b86.setI32((@:privateAccess out102.pos), extraSprLength3);
                                        pos123 = (@:privateAccess out102.pos);
                                        @:privateAccess out102.pos += 4;
                                    }
                                }
                            }
                            friction2 = var29.friction;
                            out103 = __ctx.out;
                            pos124 = (@:privateAccess out103.pos);
                            if ((@:privateAccess out103.size) < (@:privateAccess out103.pos) + 4) {
                                (@:privateAccess out103.__expand(0));
                            }
                            pos125 = (@:privateAccess out103.pos);
                            if ((@:privateAccess out103.pos) & 3 == 0) {
                                (@:privateAccess out103.b).setF32((@:privateAccess out103.pos), friction2);
                            } else {
                                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1310 = friction2;
                                bytesAlignBuffer6.setF32(0, var1310);
                                ((@:privateAccess out103.b)).blit((@:privateAccess out103.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos126 = (@:privateAccess out103.pos);
                            var1319 = (@:privateAccess out103.pos) + 4;
                            @:privateAccess out103.pos = var1319;
                            gravity2 = var29.gravity;
                            out104 = __ctx.out;
                            pos127 = (@:privateAccess out104.pos);
                            if ((@:privateAccess out104.size) < (@:privateAccess out104.pos) + 4) {
                                (@:privateAccess out104.__expand(0));
                            }
                            pos128 = (@:privateAccess out104.pos);
                            if ((@:privateAccess out104.pos) & 3 == 0) {
                                (@:privateAccess out104.b).setF32((@:privateAccess out104.pos), gravity2);
                            } else {
                                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1337 = gravity2;
                                bytesAlignBuffer7.setF32(0, var1337);
                                ((@:privateAccess out104.b)).blit((@:privateAccess out104.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos129 = (@:privateAccess out104.pos);
                            var1346 = (@:privateAccess out104.pos) + 4;
                            @:privateAccess out104.pos = var1346;
                            maxLength2 = var29.maxLength;
                            out105 = __ctx.out;
                            pos130 = (@:privateAccess out105.pos);
                            if ((@:privateAccess out105.size) < (@:privateAccess out105.pos) + 4) {
                                (@:privateAccess out105.__expand(0));
                            }
                            pos131 = (@:privateAccess out105.pos);
                            if ((@:privateAccess out105.pos) & 3 == 0) {
                                (@:privateAccess out105.b).setF32((@:privateAccess out105.pos), maxLength2);
                            } else {
                                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1364 = maxLength2;
                                bytesAlignBuffer8.setF32(0, var1364);
                                ((@:privateAccess out105.b)).blit((@:privateAccess out105.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos132 = (@:privateAccess out105.pos);
                            var1373 = (@:privateAccess out105.pos) + 4;
                            @:privateAccess out105.pos = var1373;
                            minLength2 = var29.minLength;
                            out106 = __ctx.out;
                            pos133 = (@:privateAccess out106.pos);
                            if ((@:privateAccess out106.size) < (@:privateAccess out106.pos) + 4) {
                                (@:privateAccess out106.__expand(0));
                            }
                            pos134 = (@:privateAccess out106.pos);
                            if ((@:privateAccess out106.pos) & 3 == 0) {
                                (@:privateAccess out106.b).setF32((@:privateAccess out106.pos), minLength2);
                            } else {
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1391 = minLength2;
                                bytesAlignBuffer9.setF32(0, var1391);
                                ((@:privateAccess out106.b)).blit((@:privateAccess out106.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos135 = (@:privateAccess out106.pos);
                            var1400 = (@:privateAccess out106.pos) + 4;
                            @:privateAccess out106.pos = var1400;
                            var1402 = (var29.onFront ? 1 : 0);
                            out107 = __ctx.out;
                            if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                                (@:privateAccess out107.__expand(0));
                            }
                            b87 = (@:privateAccess out107.b);
                            pos136 = (@:privateAccess out107.pos);
                            @:privateAccess out107.pos = pos136 + 1;
                            b87[pos136] = var1402;
                            if (var1029 & 4 != 0) {
                                props2 = var29.props;
                                if (props2 == null) {
                                    out108 = __ctx.out;
                                    if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                        (@:privateAccess out108.__expand(0));
                                    }
                                    b88 = (@:privateAccess out108.b);
                                    pos137 = (@:privateAccess out108.pos);
                                    @:privateAccess out108.pos = pos137 + 1;
                                    b88[pos137] = 0;
                                } else {
                                    var1424 = 0;
                                    if (props2.backColor != null) {
                                        var1424 = var1424 | 1;
                                    }
                                    if (props2.customAttach != null) {
                                        var1424 = var1424 | 2;
                                    }
                                    if (props2.depthScaleFactor != null) {
                                        var1424 = var1424 | 4;
                                    }
                                    if (props2.isCape != null) {
                                        var1424 = var1424 | 8;
                                    }
                                    if (props2.linkTo != null) {
                                        var1424 = var1424 | 16;
                                    }
                                    if (props2.lockBehind != null) {
                                        var1424 = var1424 | 32;
                                    }
                                    if (props2.oscilFactor != null) {
                                        var1424 = var1424 | 64;
                                    }
                                    if (props2.rotScale != null) {
                                        var1424 = var1424 | 128;
                                    }
                                    var1450 = var1424 + 1;
                                    if (var1424 + 1 >= 0 && var1424 + 1 < 128) {
                                        out109 = __ctx.out;
                                        if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                                            (@:privateAccess out109.__expand(0));
                                        }
                                        b89 = (@:privateAccess out109.b);
                                        pos138 = (@:privateAccess out109.pos);
                                        @:privateAccess out109.pos = pos138 + 1;
                                        b89[pos138] = var1450;
                                    } else {
                                        out110 = __ctx.out;
                                        if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                            (@:privateAccess out110.__expand(0));
                                        }
                                        b90 = (@:privateAccess out110.b);
                                        pos139 = (@:privateAccess out110.pos);
                                        @:privateAccess out110.pos = pos139 + 1;
                                        b90[pos139] = 128;
                                        out111 = __ctx.out;
                                        pos140 = (@:privateAccess out111.pos);
                                        if ((@:privateAccess out111.size) < (@:privateAccess out111.pos) + 4) {
                                            (@:privateAccess out111.__expand(0));
                                        }
                                        b91 = (@:privateAccess out111.b);
                                        pos141 = (@:privateAccess out111.pos);
                                        b91.setI32((@:privateAccess out111.pos), var1450);
                                        pos142 = (@:privateAccess out111.pos);
                                        @:privateAccess out111.pos += 4;
                                    }
                                    if (var1424 & 1 != 0) {
                                        if (props2.backColor == null) {
                                            out112 = __ctx.out;
                                            if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                                                (@:privateAccess out112.__expand(0));
                                            }
                                            b92 = (@:privateAccess out112.b);
                                            pos143 = (@:privateAccess out112.pos);
                                            @:privateAccess out112.pos = pos143 + 1;
                                            b92[pos143] = 0;
                                        } else {
                                            out113 = __ctx.out;
                                            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                                (@:privateAccess out113.__expand(0));
                                            }
                                            b93 = (@:privateAccess out113.b);
                                            pos144 = (@:privateAccess out113.pos);
                                            @:privateAccess out113.pos = pos144 + 1;
                                            b93[pos144] = 1;
                                            backColor2 = props2.backColor;
                                            backColor3 = cast(props2.backColor, Int);
                                            if (backColor3 >= 0 && backColor3 < 128) {
                                                out114 = __ctx.out;
                                                if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                                    (@:privateAccess out114.__expand(0));
                                                }
                                                b94 = (@:privateAccess out114.b);
                                                pos145 = (@:privateAccess out114.pos);
                                                @:privateAccess out114.pos = pos145 + 1;
                                                b94[pos145] = backColor3;
                                            } else {
                                                out115 = __ctx.out;
                                                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                                                    (@:privateAccess out115.__expand(0));
                                                }
                                                b95 = (@:privateAccess out115.b);
                                                pos146 = (@:privateAccess out115.pos);
                                                @:privateAccess out115.pos = pos146 + 1;
                                                b95[pos146] = 128;
                                                out116 = __ctx.out;
                                                pos147 = (@:privateAccess out116.pos);
                                                if ((@:privateAccess out116.size) < (@:privateAccess out116.pos) + 4) {
                                                    (@:privateAccess out116.__expand(0));
                                                }
                                                b96 = (@:privateAccess out116.b);
                                                pos148 = (@:privateAccess out116.pos);
                                                b96.setI32((@:privateAccess out116.pos), backColor3);
                                                pos149 = (@:privateAccess out116.pos);
                                                @:privateAccess out116.pos += 4;
                                            }
                                        }
                                    }
                                    if (var1424 & 2 != 0) {
                                        customAttach2 = props2.customAttach;
                                        if (customAttach2 == null) {
                                            out117 = __ctx.out;
                                            if ((@:privateAccess out117.pos) == (@:privateAccess out117.size)) {
                                                (@:privateAccess out117.__expand(0));
                                            }
                                            b97 = (@:privateAccess out117.b);
                                            pos150 = (@:privateAccess out117.pos);
                                            @:privateAccess out117.pos = pos150 + 1;
                                            b97[pos150] = 0;
                                        } else {
                                            ofString8 = haxe.io.Bytes.ofString(customAttach2, null);
                                            length3 = ofString8.length;
                                            var1551 = ofString8.length + 1;
                                            if (var1551 >= 0 && var1551 < 128) {
                                                out118 = __ctx.out;
                                                if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                                    (@:privateAccess out118.__expand(0));
                                                }
                                                b98 = (@:privateAccess out118.b);
                                                pos151 = (@:privateAccess out118.pos);
                                                @:privateAccess out118.pos = pos151 + 1;
                                                b98[pos151] = var1551;
                                            } else {
                                                out119 = __ctx.out;
                                                if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                                    (@:privateAccess out119.__expand(0));
                                                }
                                                b99 = (@:privateAccess out119.b);
                                                pos152 = (@:privateAccess out119.pos);
                                                @:privateAccess out119.pos = pos152 + 1;
                                                b99[pos152] = 128;
                                                out120 = __ctx.out;
                                                pos153 = (@:privateAccess out120.pos);
                                                if ((@:privateAccess out120.size) < (@:privateAccess out120.pos) + 4) {
                                                    (@:privateAccess out120.__expand(0));
                                                }
                                                b100 = (@:privateAccess out120.b);
                                                pos154 = (@:privateAccess out120.pos);
                                                b100.setI32((@:privateAccess out120.pos), var1551);
                                                pos155 = (@:privateAccess out120.pos);
                                                @:privateAccess out120.pos += 4;
                                            }
                                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                                        }
                                    }
                                    if (var1424 & 4 != 0) {
                                        if (props2.depthScaleFactor == null) {
                                            out121 = __ctx.out;
                                            if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                                                (@:privateAccess out121.__expand(0));
                                            }
                                            b101 = (@:privateAccess out121.b);
                                            pos156 = (@:privateAccess out121.pos);
                                            @:privateAccess out121.pos = pos156 + 1;
                                            b101[pos156] = 0;
                                        } else {
                                            out122 = __ctx.out;
                                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                                (@:privateAccess out122.__expand(0));
                                            }
                                            b102 = (@:privateAccess out122.b);
                                            pos157 = (@:privateAccess out122.pos);
                                            @:privateAccess out122.pos = pos157 + 1;
                                            b102[pos157] = 1;
                                            depthScaleFactor2 = props2.depthScaleFactor;
                                            depthScaleFactor3 = cast(props2.depthScaleFactor, Float);
                                            out123 = __ctx.out;
                                            pos158 = (@:privateAccess out123.pos);
                                            if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                                                (@:privateAccess out123.__expand(0));
                                            }
                                            pos159 = (@:privateAccess out123.pos);
                                            if ((@:privateAccess out123.pos) & 3 == 0) {
                                                (@:privateAccess out123.b).setF32((@:privateAccess out123.pos), depthScaleFactor3);
                                            } else {
                                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                                var1626 = depthScaleFactor3;
                                                bytesAlignBuffer10.setF32(0, var1626);
                                                ((@:privateAccess out123.b)).blit((@:privateAccess out123.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                            }
                                            pos160 = (@:privateAccess out123.pos);
                                            @:privateAccess out123.pos += 4;
                                        }
                                    }
                                    if (var1424 & 8 != 0) {
                                        if (props2.isCape == null) {
                                            out124 = __ctx.out;
                                            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                                                (@:privateAccess out124.__expand(0));
                                            }
                                            b103 = (@:privateAccess out124.b);
                                            pos161 = (@:privateAccess out124.pos);
                                            @:privateAccess out124.pos = pos161 + 1;
                                            b103[pos161] = 0;
                                        } else {
                                            out125 = __ctx.out;
                                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                                (@:privateAccess out125.__expand(0));
                                            }
                                            b104 = (@:privateAccess out125.b);
                                            pos162 = (@:privateAccess out125.pos);
                                            @:privateAccess out125.pos = pos162 + 1;
                                            b104[pos162] = 1;
                                            isCape2 = props2.isCape;
                                            var1660 = (cast(props2.isCape, Bool) ? 1 : 0);
                                            out126 = __ctx.out;
                                            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                                                (@:privateAccess out126.__expand(0));
                                            }
                                            b105 = (@:privateAccess out126.b);
                                            pos163 = (@:privateAccess out126.pos);
                                            @:privateAccess out126.pos = pos163 + 1;
                                            b105[pos163] = var1660;
                                        }
                                    }
                                    if (var1424 & 16 != 0) {
                                        if (props2.linkTo == null) {
                                            out127 = __ctx.out;
                                            if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                                                (@:privateAccess out127.__expand(0));
                                            }
                                            b106 = (@:privateAccess out127.b);
                                            pos164 = (@:privateAccess out127.pos);
                                            @:privateAccess out127.pos = pos164 + 1;
                                            b106[pos164] = 0;
                                        } else {
                                            out128 = __ctx.out;
                                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                                (@:privateAccess out128.__expand(0));
                                            }
                                            b107 = (@:privateAccess out128.b);
                                            pos165 = (@:privateAccess out128.pos);
                                            @:privateAccess out128.pos = pos165 + 1;
                                            b107[pos165] = 1;
                                            linkTo2 = props2.linkTo;
                                            linkTo3 = cast(props2.linkTo, Int);
                                            if (linkTo3 >= 0 && linkTo3 < 128) {
                                                out129 = __ctx.out;
                                                if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                                                    (@:privateAccess out129.__expand(0));
                                                }
                                                b108 = (@:privateAccess out129.b);
                                                pos166 = (@:privateAccess out129.pos);
                                                @:privateAccess out129.pos = pos166 + 1;
                                                b108[pos166] = linkTo3;
                                            } else {
                                                out130 = __ctx.out;
                                                if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                                                    (@:privateAccess out130.__expand(0));
                                                }
                                                b109 = (@:privateAccess out130.b);
                                                pos167 = (@:privateAccess out130.pos);
                                                @:privateAccess out130.pos = pos167 + 1;
                                                b109[pos167] = 128;
                                                out131 = __ctx.out;
                                                pos168 = (@:privateAccess out131.pos);
                                                if ((@:privateAccess out131.size) < (@:privateAccess out131.pos) + 4) {
                                                    (@:privateAccess out131.__expand(0));
                                                }
                                                b110 = (@:privateAccess out131.b);
                                                pos169 = (@:privateAccess out131.pos);
                                                b110.setI32((@:privateAccess out131.pos), linkTo3);
                                                pos170 = (@:privateAccess out131.pos);
                                                @:privateAccess out131.pos += 4;
                                            }
                                        }
                                    }
                                    if (var1424 & 32 != 0) {
                                        if (props2.lockBehind == null) {
                                            out132 = __ctx.out;
                                            if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                                                (@:privateAccess out132.__expand(0));
                                            }
                                            b111 = (@:privateAccess out132.b);
                                            pos171 = (@:privateAccess out132.pos);
                                            @:privateAccess out132.pos = pos171 + 1;
                                            b111[pos171] = 0;
                                        } else {
                                            out133 = __ctx.out;
                                            if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                                                (@:privateAccess out133.__expand(0));
                                            }
                                            b112 = (@:privateAccess out133.b);
                                            pos172 = (@:privateAccess out133.pos);
                                            @:privateAccess out133.pos = pos172 + 1;
                                            b112[pos172] = 1;
                                            lockBehind2 = props2.lockBehind;
                                            var1747 = (cast(props2.lockBehind, Bool) ? 1 : 0);
                                            out134 = __ctx.out;
                                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                                (@:privateAccess out134.__expand(0));
                                            }
                                            b113 = (@:privateAccess out134.b);
                                            pos173 = (@:privateAccess out134.pos);
                                            @:privateAccess out134.pos = pos173 + 1;
                                            b113[pos173] = var1747;
                                        }
                                    }
                                    if (var1424 & 64 != 0) {
                                        if (props2.oscilFactor == null) {
                                            out135 = __ctx.out;
                                            if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                                                (@:privateAccess out135.__expand(0));
                                            }
                                            b114 = (@:privateAccess out135.b);
                                            pos174 = (@:privateAccess out135.pos);
                                            @:privateAccess out135.pos = pos174 + 1;
                                            b114[pos174] = 0;
                                        } else {
                                            out136 = __ctx.out;
                                            if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                                                (@:privateAccess out136.__expand(0));
                                            }
                                            b115 = (@:privateAccess out136.b);
                                            pos175 = (@:privateAccess out136.pos);
                                            @:privateAccess out136.pos = pos175 + 1;
                                            b115[pos175] = 1;
                                            oscilFactor2 = props2.oscilFactor;
                                            oscilFactor3 = cast(props2.oscilFactor, Float);
                                            out137 = __ctx.out;
                                            pos176 = (@:privateAccess out137.pos);
                                            if ((@:privateAccess out137.size) < (@:privateAccess out137.pos) + 4) {
                                                (@:privateAccess out137.__expand(0));
                                            }
                                            pos177 = (@:privateAccess out137.pos);
                                            if ((@:privateAccess out137.pos) & 3 == 0) {
                                                (@:privateAccess out137.b).setF32((@:privateAccess out137.pos), oscilFactor3);
                                            } else {
                                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                                var1796 = oscilFactor3;
                                                bytesAlignBuffer11.setF32(0, var1796);
                                                ((@:privateAccess out137.b)).blit((@:privateAccess out137.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                            }
                                            pos178 = (@:privateAccess out137.pos);
                                            @:privateAccess out137.pos += 4;
                                        }
                                    }
                                    if (var1424 & 128 != 0) {
                                        if (props2.rotScale == null) {
                                            out138 = __ctx.out;
                                            if ((@:privateAccess out138.pos) == (@:privateAccess out138.size)) {
                                                (@:privateAccess out138.__expand(0));
                                            }
                                            b116 = (@:privateAccess out138.b);
                                            pos179 = (@:privateAccess out138.pos);
                                            @:privateAccess out138.pos = pos179 + 1;
                                            b116[pos179] = 0;
                                        } else {
                                            out139 = __ctx.out;
                                            if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                                                (@:privateAccess out139.__expand(0));
                                            }
                                            b117 = (@:privateAccess out139.b);
                                            pos180 = (@:privateAccess out139.pos);
                                            @:privateAccess out139.pos = pos180 + 1;
                                            b117[pos180] = 1;
                                            rotScale2 = props2.rotScale;
                                            rotScale3 = cast(props2.rotScale, Float);
                                            out140 = __ctx.out;
                                            pos181 = (@:privateAccess out140.pos);
                                            if ((@:privateAccess out140.size) < (@:privateAccess out140.pos) + 4) {
                                                (@:privateAccess out140.__expand(0));
                                            }
                                            pos182 = (@:privateAccess out140.pos);
                                            if ((@:privateAccess out140.pos) & 3 == 0) {
                                                (@:privateAccess out140.b).setF32((@:privateAccess out140.pos), rotScale3);
                                            } else {
                                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                                var1846 = rotScale3;
                                                bytesAlignBuffer12.setF32(0, var1846);
                                                ((@:privateAccess out140.b)).blit((@:privateAccess out140.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                                            }
                                            pos183 = (@:privateAccess out140.pos);
                                            @:privateAccess out140.pos += 4;
                                        }
                                    }
                                }
                            }
                            if (var1029 & 8 != 0) {
                                sprId2 = var29.sprId;
                                if (sprId2 == null) {
                                    out141 = __ctx.out;
                                    if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                                        (@:privateAccess out141.__expand(0));
                                    }
                                    b118 = (@:privateAccess out141.b);
                                    pos184 = (@:privateAccess out141.pos);
                                    @:privateAccess out141.pos = pos184 + 1;
                                    b118[pos184] = 0;
                                } else {
                                    ofString9 = haxe.io.Bytes.ofString(sprId2, null);
                                    length4 = ofString9.length;
                                    var1873 = ofString9.length + 1;
                                    if (var1873 >= 0 && var1873 < 128) {
                                        out142 = __ctx.out;
                                        if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                                            (@:privateAccess out142.__expand(0));
                                        }
                                        b119 = (@:privateAccess out142.b);
                                        pos185 = (@:privateAccess out142.pos);
                                        @:privateAccess out142.pos = pos185 + 1;
                                        b119[pos185] = var1873;
                                    } else {
                                        out143 = __ctx.out;
                                        if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                            (@:privateAccess out143.__expand(0));
                                        }
                                        b120 = (@:privateAccess out143.b);
                                        pos186 = (@:privateAccess out143.pos);
                                        @:privateAccess out143.pos = pos186 + 1;
                                        b120[pos186] = 128;
                                        out144 = __ctx.out;
                                        pos187 = (@:privateAccess out144.pos);
                                        if ((@:privateAccess out144.size) < (@:privateAccess out144.pos) + 4) {
                                            (@:privateAccess out144.__expand(0));
                                        }
                                        b121 = (@:privateAccess out144.b);
                                        pos188 = (@:privateAccess out144.pos);
                                        b121.setI32((@:privateAccess out144.pos), var1873);
                                        pos189 = (@:privateAccess out144.pos);
                                        @:privateAccess out144.pos += 4;
                                    }
                                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                                }
                            }
                            thickness2 = var29.thickness;
                            out145 = __ctx.out;
                            pos190 = (@:privateAccess out145.pos);
                            if ((@:privateAccess out145.size) < (@:privateAccess out145.pos) + 4) {
                                (@:privateAccess out145.__expand(0));
                            }
                            pos191 = (@:privateAccess out145.pos);
                            if ((@:privateAccess out145.pos) & 3 == 0) {
                                (@:privateAccess out145.b).setF32((@:privateAccess out145.pos), thickness2);
                            } else {
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var1925 = thickness2;
                                bytesAlignBuffer13.setF32(0, var1925);
                                ((@:privateAccess out145.b)).blit((@:privateAccess out145.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            pos192 = (@:privateAccess out145.pos);
                            @:privateAccess out145.pos += 4;
                        }
                    }
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("skinId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("skin");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(11);
        var7[0] = cast { name: "colorMap", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[1] = cast { name: "consoleCmdId", opt: false, type: hxbit.PropTypeDesc.PString };
        var var31: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var31.name = "glowData";
        var31.opt = false;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(7);
        var11[0] = cast { name: "animationIntensity", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[1] = cast { name: "animationMask", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[2] = cast { name: "animationSpeed", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[3] = cast { name: "glowInner", opt: false, type: hxbit.PropTypeDesc.PInt };
        var11[4] = cast { name: "glowKey", opt: false, type: hxbit.PropTypeDesc.PInt };
        var11[5] = cast { name: "glowOuter", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[6] = cast { name: "isAnimated", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var31.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11)) : Dynamic));
        var7[2] = var31;
        var7[3] = cast { name: "group", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[4] = cast { name: "head", opt: false, type: hxbit.PropTypeDesc.PBool };
        var var88: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var88.name = "incompatibleHeads";
        var88.opt = false;
        var var93: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(1);
        var93[0] = cast { name: "head", opt: false, type: hxbit.PropTypeDesc.PString };
        var88.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var93)) : Dynamic));
        var7[5] = var88;
        var7[6] = cast { name: "item", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[7] = cast { name: "model", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[8] = cast { name: "onlyDefaultHead", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[9] = cast { name: "scarfBlendMode", opt: false, type: hxbit.PropTypeDesc.PInt };
        var var123: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var123.name = "scarfs";
        var123.opt = false;
        var var128: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(14);
        var128[0] = cast { name: "attachOffX", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[1] = cast { name: "attachOffY", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[2] = cast { name: "color", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var128[3] = cast { name: "cosOffset", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[4] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PInt };
        var128[5] = cast { name: "extraSprLength", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var128[6] = cast { name: "friction", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[7] = cast { name: "gravity", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[8] = cast { name: "maxLength", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[9] = cast { name: "minLength", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var128[10] = cast { name: "onFront", opt: false, type: hxbit.PropTypeDesc.PBool };
        var var186: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var186.name = "props";
        var186.opt = false;
        var var13: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(8);
        var13[0] = cast { name: "backColor", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var13[1] = cast { name: "customAttach", opt: false, type: hxbit.PropTypeDesc.PString };
        var13[2] = cast { name: "depthScaleFactor", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var13[3] = cast { name: "isCape", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var13[4] = cast { name: "linkTo", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var13[5] = cast { name: "lockBehind", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var13[6] = cast { name: "oscilFactor", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var13[7] = cast { name: "rotScale", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var186.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var13));
        var128[11] = var186;
        var128[12] = cast { name: "sprId", opt: false, type: hxbit.PropTypeDesc.PString };
        var128[13] = cast { name: "thickness", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var123.type = hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var128)) : Dynamic));
        var7[10] = var123;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.UsableBody.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v01: String;
        var var12: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; };
        var input4: haxe.io.Bytes;
        var inPos5: Int;
        var var102: Int;
        var var104: Int;
        var var20: String;
        var input5: haxe.io.Bytes;
        var inPos6: Int;
        var var123: Int;
        var var125: Int;
        var var135: String;
        var input6: haxe.io.Bytes;
        var inPos7: Int;
        var var147: Int;
        var var149: Int;
        var var22: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }>;
        var var162: Int;
        var input7: haxe.io.Bytes;
        var inPos3: Int;
        var var27: Int;
        var var165: Int;
        var e2: { @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; };
        var var173: Int;
        var var31: Null<Bool>;
        var var32: Null<Int>;
        var var33: Null<Float>;
        var var34: Null<Int>;
        var var35: Null<Float>;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var179: Int;
        var float: Float;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var194: Int;
        var get2: Int;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var200: Int;
        var var202: Int;
        var input11: haxe.io.Bytes;
        var inPos11: Int;
        var var215: Int;
        var float9: Float;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var229: Int;
        var var231: Int;
        var input13: haxe.io.Bytes;
        var inPos13: Int;
        var var40: Int;
        var var242: Int;
        var input14: haxe.io.Bytes;
        var inPos14: Int;
        var var253: Int;
        var get3: Int;
        var input15: haxe.io.Bytes;
        var inPos15: Int;
        var var260: Int;
        var var262: Int;
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var275: Int;
        var get4: Int;
        var input17: haxe.io.Bytes;
        var inPos17: Int;
        var input20: haxe.io.Bytes;
        var inPos20: Int;
        var var311: Int;
        var var313: Int;
        var var323: Array<{ var head: String; }>;
        var var329: Int;
        var input21: haxe.io.Bytes;
        var inPos21: Int;
        var var333: Int;
        var var335: Int;
        var e21: { var head: String; };
        var var19: String;
        var input22: haxe.io.Bytes;
        var inPos22: Int;
        var var351: Int;
        var var353: Int;
        var var21: String;
        var input23: haxe.io.Bytes;
        var inPos23: Int;
        var var376: Int;
        var var378: Int;
        var var388: String;
        var input24: haxe.io.Bytes;
        var inPos24: Int;
        var var400: Int;
        var var402: Int;
        var var412: String;
        var input27: haxe.io.Bytes;
        var inPos27: Int;
        var var442: Int;
        var var444: Int;
        var var454: Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>;
        var var460: Int;
        var input28: haxe.io.Bytes;
        var inPos28: Int;
        var var464: Int;
        var var466: Int;
        var e22: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var var476: Int;
        var var477: String;
        var var50: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; };
        var var478: Null<Int>;
        var var479: Null<Int>;
        var float10: Float;
        var float2: Float;
        var input29: haxe.io.Bytes;
        var inPos29: Int;
        var var496: Int;
        var get5: Int;
        var input30: haxe.io.Bytes;
        var inPos30: Int;
        var var503: Int;
        var var505: Int;
        var float3: Float;
        var input31: haxe.io.Bytes;
        var inPos31: Int;
        var var521: Int;
        var var523: Int;
        var input32: haxe.io.Bytes;
        var inPos32: Int;
        var var535: Int;
        var get6: Int;
        var input33: haxe.io.Bytes;
        var inPos33: Int;
        var var542: Int;
        var var544: Int;
        var float4: Float;
        var float5: Float;
        var float6: Float;
        var float7: Float;
        var input34: haxe.io.Bytes;
        var inPos34: Int;
        var var59: Bool;
        var input35: haxe.io.Bytes;
        var inPos35: Int;
        var var583: Int;
        var var585: Int;
        var var594: Int;
        var var595: Null<Float>;
        var var596: Null<Float>;
        var var597: Null<Bool>;
        var var598: Null<Int>;
        var var599: Null<Bool>;
        var var600: Null<Float>;
        var var601: String;
        var var62: Null<Int>;
        var input36: haxe.io.Bytes;
        var inPos36: Int;
        var var607: Int;
        var get7: Int;
        var input37: haxe.io.Bytes;
        var inPos37: Int;
        var var613: Int;
        var var615: Int;
        var input38: haxe.io.Bytes;
        var inPos38: Int;
        var var628: Int;
        var var630: Int;
        var var47: String;
        var input39: haxe.io.Bytes;
        var inPos39: Int;
        var var650: Int;
        var float8: Float;
        var input40: haxe.io.Bytes;
        var inPos40: Int;
        var var665: Int;
        var get8: Int;
        var input41: haxe.io.Bytes;
        var inPos41: Int;
        var input42: haxe.io.Bytes;
        var inPos42: Int;
        var var681: Int;
        var get9: Int;
        var input43: haxe.io.Bytes;
        var inPos43: Int;
        var var688: Int;
        var var690: Int;
        var input44: haxe.io.Bytes;
        var inPos44: Int;
        var var704: Int;
        var get10: Int;
        var input45: haxe.io.Bytes;
        var inPos45: Int;
        var input46: haxe.io.Bytes;
        var inPos46: Int;
        var var722: Int;
        var float11: Float;
        var input47: haxe.io.Bytes;
        var inPos47: Int;
        var var739: Int;
        var float12: Float;
        var input48: haxe.io.Bytes;
        var inPos48: Int;
        var var757: Int;
        var var759: Int;
        var var769: String;
        var float13: Float;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var71: Int = input2.get(inPos2);
        if (var71 == 128) {
            var71 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var71 == 0) {
            v01 = null;
        } else {
            v01 = __ctx.input.getString(__ctx.inPos, var71 - 1, null);
            __ctx.inPos += var71 - 1;
        }
        this.skinId = v01;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var86: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var88: Int = input3.get(inPos4);
        if (var88 == 128) {
            var88 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var88;
        if (var88 == 0) {
            var12 = null;
        } else {
            fbits--;
            var scarfs: Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }> = null;
            var model: String = null;
            var item: String = null;
            var incompatibleHeads: Array<{ var head: String; }> = null;
            var glowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }> = null;
            var consoleCmdId: String = null;
            var colorMap: String = null;
            if (fbits & 1 != 0) {
                input4 = __ctx.input;
                inPos5 = __ctx.inPos;
                var102 = inPos5;
                __ctx.inPos = inPos5 + 1;
                var104 = input4.get(inPos5);
                if (var104 == 128) {
                    var104 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var104 == 0) {
                    var20 = null;
                } else {
                    var20 = __ctx.input.getString(__ctx.inPos, var104 - 1, null);
                    __ctx.inPos += var104 - 1;
                }
                colorMap = var20;
            }
            if (fbits & 2 != 0) {
                input5 = __ctx.input;
                inPos6 = __ctx.inPos;
                var123 = inPos6;
                __ctx.inPos = inPos6 + 1;
                var125 = input5.get(inPos6);
                if (var125 == 128) {
                    var125 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var125 == 0) {
                    var135 = null;
                } else {
                    var135 = __ctx.input.getString(__ctx.inPos, var125 - 1, null);
                    __ctx.inPos += var125 - 1;
                }
                consoleCmdId = var135;
            }
            if (fbits & 4 != 0) {
                input6 = __ctx.input;
                inPos7 = __ctx.inPos;
                var147 = inPos7;
                __ctx.inPos = inPos7 + 1;
                var149 = input6.get(inPos7);
                if (var149 == 128) {
                    var149 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var149 == 0) {
                    var22 = null;
                } else {
                    var22 = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Null<Int>; @:optional var animationSpeed: Null<Float>; var glowInner: Int; var glowKey: Int; @:optional var glowOuter: Null<Int>; @:optional var isAnimated: Null<Bool>; }>);
                    var162 = var149 - 1;
                    for (var25 in 0...var162) {
                        input7 = __ctx.input;
                        inPos3 = __ctx.inPos;
                        var27 = inPos3;
                        __ctx.inPos = inPos3 + 1;
                        var165 = input7.get(inPos3);
                        if (var165 == 128) {
                            var165 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var165 == 0) {
                            e2 = null;
                        } else {
                            var173 = var165 - 1;
                            var31 = null;
                            var32 = null;
                            var33 = null;
                            var34 = null;
                            var35 = null;
                            if (var173 & 1 != 0) {
                                input8 = __ctx.input;
                                inPos8 = __ctx.inPos;
                                var179 = inPos8;
                                __ctx.inPos = inPos8 + 1;
                                if (input8.get(inPos8) == 0) {
                                    var35 = null;
                                } else {
                                    float = __ctx.input.getFloat(__ctx.inPos);
                                    __ctx.inPos += 4;
                                    var35 = float;
                                }
                            }
                            if (var173 & 2 != 0) {
                                input9 = __ctx.input;
                                inPos9 = __ctx.inPos;
                                var194 = inPos9;
                                __ctx.inPos = inPos9 + 1;
                                get2 = input9.get(inPos9);
                                if (get2 == 0) {
                                    var34 = null;
                                } else {
                                    input10 = __ctx.input;
                                    inPos10 = __ctx.inPos;
                                    var200 = inPos10;
                                    __ctx.inPos = inPos10 + 1;
                                    var202 = input10.get(inPos10);
                                    if (var202 == 128) {
                                        var202 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var34 = var202;
                                }
                            }
                            if (var173 & 4 != 0) {
                                input11 = __ctx.input;
                                inPos11 = __ctx.inPos;
                                var215 = inPos11;
                                __ctx.inPos = inPos11 + 1;
                                if (input11.get(inPos11) == 0) {
                                    var33 = null;
                                } else {
                                    float9 = __ctx.input.getFloat(__ctx.inPos);
                                    __ctx.inPos += 4;
                                    var33 = float9;
                                }
                            }
                            input12 = __ctx.input;
                            inPos12 = __ctx.inPos;
                            var229 = inPos12;
                            __ctx.inPos = inPos12 + 1;
                            var231 = input12.get(inPos12);
                            if (var231 == 128) {
                                var231 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            input13 = __ctx.input;
                            inPos13 = __ctx.inPos;
                            var40 = inPos13;
                            __ctx.inPos = inPos13 + 1;
                            var242 = input13.get(inPos13);
                            if (var242 == 128) {
                                var242 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            if (var173 & 8 != 0) {
                                input14 = __ctx.input;
                                inPos14 = __ctx.inPos;
                                var253 = inPos14;
                                __ctx.inPos = inPos14 + 1;
                                get3 = input14.get(inPos14);
                                if (get3 == 0) {
                                    var32 = null;
                                } else {
                                    input15 = __ctx.input;
                                    inPos15 = __ctx.inPos;
                                    var260 = inPos15;
                                    __ctx.inPos = inPos15 + 1;
                                    var262 = input15.get(inPos15);
                                    if (var262 == 128) {
                                        var262 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var32 = var262;
                                }
                            }
                            if (var173 & 16 != 0) {
                                input16 = __ctx.input;
                                inPos16 = __ctx.inPos;
                                var275 = inPos16;
                                __ctx.inPos = inPos16 + 1;
                                get4 = input16.get(inPos16);
                                if (get4 == 0) {
                                    var31 = null;
                                } else {
                                    input17 = __ctx.input;
                                    inPos17 = __ctx.inPos;
                                    __ctx.inPos = inPos17 + 1;
                                    var31 = input17.get(inPos17) != 0;
                                }
                            }
                            e2 = { animationIntensity: var35, animationMask: var34, animationSpeed: var33, glowInner: var231, glowKey: var242, glowOuter: var32, isAnimated: var31 };
                        }
                        var22[var25] = e2;
                    }
                }
                glowData = var22;
            }
            var input18: haxe.io.Bytes = __ctx.input;
            var inPos18: Int = __ctx.inPos;
            var var290: Int = inPos18;
            __ctx.inPos = inPos18 + 1;
            var var292: Int = input18.get(inPos18);
            if (var292 == 128) {
                var292 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var group: Int = var292;
            var input19: haxe.io.Bytes = __ctx.input;
            var inPos19: Int = __ctx.inPos;
            __ctx.inPos = inPos19 + 1;
            var head: Bool = input19.get(inPos19) != 0;
            if (fbits & 8 != 0) {
                input20 = __ctx.input;
                inPos20 = __ctx.inPos;
                var311 = inPos20;
                __ctx.inPos = inPos20 + 1;
                var313 = input20.get(inPos20);
                if (var313 == 128) {
                    var313 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var313 == 0) {
                    var323 = null;
                } else {
                    var323 = ([] : Array<{ var head: String; }>);
                    var329 = var313 - 1;
                    for (var330 in 0...var329) {
                        input21 = __ctx.input;
                        inPos21 = __ctx.inPos;
                        var333 = inPos21;
                        __ctx.inPos = inPos21 + 1;
                        var335 = input21.get(inPos21);
                        if (var335 == 128) {
                            var335 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var335 == 0) {
                            e21 = null;
                        } else {
                            var19 = null;
                            if (var335 - 1 & 1 != 0) {
                                input22 = __ctx.input;
                                inPos22 = __ctx.inPos;
                                var351 = inPos22;
                                __ctx.inPos = inPos22 + 1;
                                var353 = input22.get(inPos22);
                                if (var353 == 128) {
                                    var353 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                if (var353 == 0) {
                                    var21 = null;
                                } else {
                                    var21 = __ctx.input.getString(__ctx.inPos, var353 - 1, null);
                                    __ctx.inPos += var353 - 1;
                                }
                                var19 = var21;
                            }
                            e21 = { head: var19 };
                        }
                        var323[var330] = e21;
                    }
                }
                incompatibleHeads = var323;
            }
            if (fbits & 16 != 0) {
                input23 = __ctx.input;
                inPos23 = __ctx.inPos;
                var376 = inPos23;
                __ctx.inPos = inPos23 + 1;
                var378 = input23.get(inPos23);
                if (var378 == 128) {
                    var378 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var378 == 0) {
                    var388 = null;
                } else {
                    var388 = __ctx.input.getString(__ctx.inPos, var378 - 1, null);
                    __ctx.inPos += var378 - 1;
                }
                item = var388;
            }
            if (fbits & 32 != 0) {
                input24 = __ctx.input;
                inPos24 = __ctx.inPos;
                var400 = inPos24;
                __ctx.inPos = inPos24 + 1;
                var402 = input24.get(inPos24);
                if (var402 == 128) {
                    var402 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var402 == 0) {
                    var412 = null;
                } else {
                    var412 = __ctx.input.getString(__ctx.inPos, var402 - 1, null);
                    __ctx.inPos += var402 - 1;
                }
                model = var412;
            }
            var input25: haxe.io.Bytes = __ctx.input;
            var inPos25: Int = __ctx.inPos;
            __ctx.inPos = inPos25 + 1;
            var onlyDefaultHead: Bool = input25.get(inPos25) != 0;
            var input26: haxe.io.Bytes = __ctx.input;
            var inPos26: Int = __ctx.inPos;
            var var427: Int = inPos26;
            __ctx.inPos = inPos26 + 1;
            var var429: Int = input26.get(inPos26);
            if (var429 == 128) {
                var429 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var scarfBlendMode: Int = var429;
            if (fbits & 64 != 0) {
                input27 = __ctx.input;
                inPos27 = __ctx.inPos;
                var442 = inPos27;
                __ctx.inPos = inPos27 + 1;
                var444 = input27.get(inPos27);
                if (var444 == 128) {
                    var444 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var444 == 0) {
                    var454 = null;
                } else {
                    var454 = ([] : Array<{ var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }>);
                    var460 = var444 - 1;
                    for (var461 in 0...var460) {
                        input28 = __ctx.input;
                        inPos28 = __ctx.inPos;
                        var464 = inPos28;
                        __ctx.inPos = inPos28 + 1;
                        var466 = input28.get(inPos28);
                        if (var466 == 128) {
                            var466 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var466 == 0) {
                            e22 = null;
                        } else {
                            var476 = var466 - 1;
                            var477 = null;
                            var50 = null;
                            var478 = null;
                            var479 = null;
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            float2 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            if (var476 & 1 != 0) {
                                input29 = __ctx.input;
                                inPos29 = __ctx.inPos;
                                var496 = inPos29;
                                __ctx.inPos = inPos29 + 1;
                                get5 = input29.get(inPos29);
                                if (get5 == 0) {
                                    var479 = null;
                                } else {
                                    input30 = __ctx.input;
                                    inPos30 = __ctx.inPos;
                                    var503 = inPos30;
                                    __ctx.inPos = inPos30 + 1;
                                    var505 = input30.get(inPos30);
                                    if (var505 == 128) {
                                        var505 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var479 = var505;
                                }
                            }
                            float3 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            input31 = __ctx.input;
                            inPos31 = __ctx.inPos;
                            var521 = inPos31;
                            __ctx.inPos = inPos31 + 1;
                            var523 = input31.get(inPos31);
                            if (var523 == 128) {
                                var523 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            if (var476 & 2 != 0) {
                                input32 = __ctx.input;
                                inPos32 = __ctx.inPos;
                                var535 = inPos32;
                                __ctx.inPos = inPos32 + 1;
                                get6 = input32.get(inPos32);
                                if (get6 == 0) {
                                    var478 = null;
                                } else {
                                    input33 = __ctx.input;
                                    inPos33 = __ctx.inPos;
                                    var542 = inPos33;
                                    __ctx.inPos = inPos33 + 1;
                                    var544 = input33.get(inPos33);
                                    if (var544 == 128) {
                                        var544 = __ctx.input.getInt32(__ctx.inPos);
                                        __ctx.inPos += 4;
                                    }
                                    var478 = var544;
                                }
                            }
                            float4 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            float5 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            input34 = __ctx.input;
                            inPos34 = __ctx.inPos;
                            __ctx.inPos = inPos34 + 1;
                            var59 = input34.get(inPos34) != 0;
                            if (var476 & 4 != 0) {
                                input35 = __ctx.input;
                                inPos35 = __ctx.inPos;
                                var583 = inPos35;
                                __ctx.inPos = inPos35 + 1;
                                var585 = input35.get(inPos35);
                                if (var585 == 128) {
                                    var585 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                if (var585 == 0) {
                                    var50 = null;
                                } else {
                                    var594 = var585 - 1;
                                    var595 = null;
                                    var596 = null;
                                    var597 = null;
                                    var598 = null;
                                    var599 = null;
                                    var600 = null;
                                    var601 = null;
                                    var62 = null;
                                    if (var594 & 1 != 0) {
                                        input36 = __ctx.input;
                                        inPos36 = __ctx.inPos;
                                        var607 = inPos36;
                                        __ctx.inPos = inPos36 + 1;
                                        get7 = input36.get(inPos36);
                                        if (get7 == 0) {
                                            var62 = null;
                                        } else {
                                            input37 = __ctx.input;
                                            inPos37 = __ctx.inPos;
                                            var613 = inPos37;
                                            __ctx.inPos = inPos37 + 1;
                                            var615 = input37.get(inPos37);
                                            if (var615 == 128) {
                                                var615 = __ctx.input.getInt32(__ctx.inPos);
                                                __ctx.inPos += 4;
                                            }
                                            var62 = var615;
                                        }
                                    }
                                    if (var594 & 2 != 0) {
                                        input38 = __ctx.input;
                                        inPos38 = __ctx.inPos;
                                        var628 = inPos38;
                                        __ctx.inPos = inPos38 + 1;
                                        var630 = input38.get(inPos38);
                                        if (var630 == 128) {
                                            var630 = __ctx.input.getInt32(__ctx.inPos);
                                            __ctx.inPos += 4;
                                        }
                                        if (var630 == 0) {
                                            var47 = null;
                                        } else {
                                            var47 = __ctx.input.getString(__ctx.inPos, var630 - 1, null);
                                            __ctx.inPos += var630 - 1;
                                        }
                                        var601 = var47;
                                    }
                                    if (var594 & 4 != 0) {
                                        input39 = __ctx.input;
                                        inPos39 = __ctx.inPos;
                                        var650 = inPos39;
                                        __ctx.inPos = inPos39 + 1;
                                        if (input39.get(inPos39) == 0) {
                                            var600 = null;
                                        } else {
                                            float8 = __ctx.input.getFloat(__ctx.inPos);
                                            __ctx.inPos += 4;
                                            var600 = float8;
                                        }
                                    }
                                    if (var594 & 8 != 0) {
                                        input40 = __ctx.input;
                                        inPos40 = __ctx.inPos;
                                        var665 = inPos40;
                                        __ctx.inPos = inPos40 + 1;
                                        get8 = input40.get(inPos40);
                                        if (get8 == 0) {
                                            var599 = null;
                                        } else {
                                            input41 = __ctx.input;
                                            inPos41 = __ctx.inPos;
                                            __ctx.inPos = inPos41 + 1;
                                            var599 = input41.get(inPos41) != 0;
                                        }
                                    }
                                    if (var594 & 16 != 0) {
                                        input42 = __ctx.input;
                                        inPos42 = __ctx.inPos;
                                        var681 = inPos42;
                                        __ctx.inPos = inPos42 + 1;
                                        get9 = input42.get(inPos42);
                                        if (get9 == 0) {
                                            var598 = null;
                                        } else {
                                            input43 = __ctx.input;
                                            inPos43 = __ctx.inPos;
                                            var688 = inPos43;
                                            __ctx.inPos = inPos43 + 1;
                                            var690 = input43.get(inPos43);
                                            if (var690 == 128) {
                                                var690 = __ctx.input.getInt32(__ctx.inPos);
                                                __ctx.inPos += 4;
                                            }
                                            var598 = var690;
                                        }
                                    }
                                    if (var594 & 32 != 0) {
                                        input44 = __ctx.input;
                                        inPos44 = __ctx.inPos;
                                        var704 = inPos44;
                                        __ctx.inPos = inPos44 + 1;
                                        get10 = input44.get(inPos44);
                                        if (get10 == 0) {
                                            var597 = null;
                                        } else {
                                            input45 = __ctx.input;
                                            inPos45 = __ctx.inPos;
                                            __ctx.inPos = inPos45 + 1;
                                            var597 = input45.get(inPos45) != 0;
                                        }
                                    }
                                    if (var594 & 64 != 0) {
                                        input46 = __ctx.input;
                                        inPos46 = __ctx.inPos;
                                        var722 = inPos46;
                                        __ctx.inPos = inPos46 + 1;
                                        if (input46.get(inPos46) == 0) {
                                            var596 = null;
                                        } else {
                                            float11 = __ctx.input.getFloat(__ctx.inPos);
                                            __ctx.inPos += 4;
                                            var596 = float11;
                                        }
                                    }
                                    if (var594 & 128 != 0) {
                                        input47 = __ctx.input;
                                        inPos47 = __ctx.inPos;
                                        var739 = inPos47;
                                        __ctx.inPos = inPos47 + 1;
                                        if (input47.get(inPos47) == 0) {
                                            var595 = null;
                                        } else {
                                            float12 = __ctx.input.getFloat(__ctx.inPos);
                                            __ctx.inPos += 4;
                                            var595 = float12;
                                        }
                                    }
                                    var50 = { backColor: var62, customAttach: var601, depthScaleFactor: var600, isCape: var599, linkTo: var598, lockBehind: var597, oscilFactor: var596, rotScale: var595 };
                                }
                            }
                            if (var476 & 8 != 0) {
                                input48 = __ctx.input;
                                inPos48 = __ctx.inPos;
                                var757 = inPos48;
                                __ctx.inPos = inPos48 + 1;
                                var759 = input48.get(inPos48);
                                if (var759 == 128) {
                                    var759 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                if (var759 == 0) {
                                    var769 = null;
                                } else {
                                    var769 = __ctx.input.getString(__ctx.inPos, var759 - 1, null);
                                    __ctx.inPos += var759 - 1;
                                }
                                var477 = var769;
                            }
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            e22 = { attachOffX: float10, attachOffY: float2, color: var479, cosOffset: float3, count: var523, extraSprLength: var478, friction: float4, gravity: float5, maxLength: float6, minLength: float7, onFront: var59, props: var50, sprId: var477, thickness: float13 };
                        }
                        var454[var461] = e22;
                    }
                }
                scarfs = var454;
            }
            var v0: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } = { colorMap: colorMap, consoleCmdId: consoleCmdId, glowData: glowData, group: group, head: head, incompatibleHeads: incompatibleHeads, item: item, model: model, onlyDefaultHead: onlyDefaultHead, scarfBlendMode: scarfBlendMode, scarfs: scarfs };
            var12 = v0;
        }
        this.skin = var12;
    }
}
