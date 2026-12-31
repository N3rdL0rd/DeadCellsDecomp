// This file has been completely decompiled.
package en.pet;

import cine.FlyingSwordJealous;
import cine.dlcp.FlyingSwordJealousCat;
import level.LevelAudio;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class FlyingSword extends en.Pet {
    public static var __eclids: Array<Int> = [43084, 48197, 38538];

    @:s public var fxColor: Int;
    public var onFront: Bool;
    public var move: tool.mv.MvFly;
    public var offsetX: Float = 72.0;
    public var offsetY: Float = -24.0;
    public var backOrForth: Bool;
    public var weaponInfos: Rows.WeaponRow;
    public var currentPetToKill: Entity;
    public var attackList: Array<OldSkill>;
    public var currentAttackId: Int;
    public var nextAttackId: Int;
    public var compositeAreas: Array<Array<Dynamic>>;
    @:s public var replacedWeaponItem: tool.InventItem;
    public var replacedWeapon: tool.Cooldown.Weapon;
    @:s public var weaponItem: tool.InventItem;
    public var appearDeck: Array<String>;
    public var killedPetDeck: Array<String>;
    public var smallTalkDeck: Array<String>;
    public var impatientDeck: Array<String>;
    public var disappearDeck: Array<String>;
    public var grabDeck: Array<String>;
    public var releaseDeck: Array<String>;
    public var attackUnmarkedDeck: Array<String>;
    public var attackConsumeDeck: Array<String>;
    public var attackFullMarkedDeck: Array<String>;
    public var parentHitMarkedDeck: Array<String>;
    public var parentHitNoMarkedDeck: Array<String>;
    public var parentHitFullMarkDeck: Array<String>;
    @:s public var petCount: Int;
    @:s public var savedDepopCd: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam101):
                        enumParam = enumParam101;
                    case Active(enumParam102):
                        enumParam = enumParam102;
                    case Talisman(enumParam103):
                        enumParam = enumParam103;
                    case BagItem(enumParam104):
                        enumParam = enumParam104;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam105):
                        enumParam = enumParam105;
                    case PreciousLoot(enumParam106):
                        enumParam = enumParam106;
                    case Meta(enumParam107):
                        enumParam = enumParam107;
                    case Perk(enumParam108):
                        enumParam = enumParam108;
                    case Skin(enumParam109):
                        enumParam = enumParam109;
                    case Head(enumParam110):
                        enumParam = enumParam110;
                    case Aspect(enumParam111):
                        enumParam = enumParam111;
                    case BossRushStatueUnlock(enumParam112):
                        enumParam = enumParam112;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsFrict: Null<Float> = itemData.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
        if (!this.item.hasAffix("DurabilityUp")) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam113):
                            enumParam = enumParam113;
                        case Active(enumParam114):
                            enumParam = enumParam114;
                        case Talisman(enumParam115):
                            enumParam = enumParam115;
                        case BagItem(enumParam116):
                            enumParam = enumParam116;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam117):
                            enumParam = enumParam117;
                        case PreciousLoot(enumParam118):
                            enumParam = enumParam118;
                        case Meta(enumParam119):
                            enumParam = enumParam119;
                        case Perk(enumParam120):
                            enumParam = enumParam120;
                        case Skin(enumParam121):
                            enumParam = enumParam121;
                        case Head(enumParam122):
                            enumParam = enumParam122;
                        case Aspect(enumParam123):
                            enumParam = enumParam123;
                        case BossRushStatueUnlock(enumParam124):
                            enumParam = enumParam124;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            this.setDepopTimer(cast(itemData2.props.duration2, Float));
        }
        this.canBePet = true;
        this.petCount = 0;
    }

    public override function initGfx(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var itemData: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var buffedInfCache: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FlyingSword.atlas");
        var dpRoomMainBack: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var enumParam: String = "atlas/FlyingSword0_n.png";
        super.initSprite(get2, "idle", 0.5, 0.5, dpRoomMainBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FlyingSword0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        if (!this.aiLocked()) {
            return this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0) || this.isImpatient();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> this.target == null);
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam183):
                        enumParam = enumParam183;
                    case Active(enumParam184):
                        enumParam = enumParam184;
                    case Talisman(enumParam185):
                        enumParam = enumParam185;
                    case BagItem(enumParam186):
                        enumParam = enumParam186;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam187):
                        enumParam = enumParam187;
                    case PreciousLoot(enumParam188):
                        enumParam = enumParam188;
                    case Meta(enumParam189):
                        enumParam = enumParam189;
                    case Perk(enumParam190):
                        enumParam = enumParam190;
                    case Skin(enumParam191):
                        enumParam = enumParam191;
                    case Head(enumParam192):
                        enumParam = enumParam192;
                    case Aspect(enumParam193):
                        enumParam = enumParam193;
                    case BossRushStatueUnlock(enumParam194):
                        enumParam = enumParam194;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsColor: Null<Int> = itemData.props.color;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam195):
                        enumParam = enumParam195;
                    case Active(enumParam196):
                        enumParam = enumParam196;
                    case Talisman(enumParam197):
                        enumParam = enumParam197;
                    case BagItem(enumParam198):
                        enumParam = enumParam198;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam199):
                        enumParam = enumParam199;
                    case PreciousLoot(enumParam200):
                        enumParam = enumParam200;
                    case Meta(enumParam201):
                        enumParam = enumParam201;
                    case Perk(enumParam202):
                        enumParam = enumParam202;
                    case Skin(enumParam203):
                        enumParam = enumParam203;
                    case Head(enumParam204):
                        enumParam = enumParam204;
                    case Aspect(enumParam205):
                        enumParam = enumParam205;
                    case BossRushStatueUnlock(enumParam206):
                        enumParam = enumParam206;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
            this._baseInfCache = itemData2;
        } else {
            itemData2 = this._baseInfCache;
        }
        super.setGlowColor(cast(propsColor, Int), itemData2.props.color2, null, null);
        if (this._buffedInfCache != null) {
            buffedInfCache = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam207):
                            enumParam = enumParam207;
                        case Active(enumParam208):
                            enumParam = enumParam208;
                        case Talisman(enumParam209):
                            enumParam = enumParam209;
                        case BagItem(enumParam210):
                            enumParam = enumParam210;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam211):
                            enumParam = enumParam211;
                        case PreciousLoot(enumParam212):
                            enumParam = enumParam212;
                        case Meta(enumParam213):
                            enumParam = enumParam213;
                        case Perk(enumParam214):
                            enumParam = enumParam214;
                        case Skin(enumParam215):
                            enumParam = enumParam215;
                        case Head(enumParam216):
                            enumParam = enumParam216;
                        case Aspect(enumParam217):
                            enumParam = enumParam217;
                        case BossRushStatueUnlock(enumParam218):
                            enumParam = enumParam218;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            var commonProps2: Rows.ItemRowCommonProps = itemData3.commonProps;
            var item6: Rows.ItemRow2 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
            if (item6 == null) {
                if (this._baseInfCache == null) {
                    item7 = this.item;
                    if (item7._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = item7.kind;
                        switch (kind5) {
                            case Weapon(enumParam219):
                                enumParam = enumParam219;
                            case Active(enumParam220):
                                enumParam = enumParam220;
                            case Talisman(enumParam221):
                                enumParam = enumParam221;
                            case BagItem(enumParam222):
                                enumParam = enumParam222;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam223):
                                enumParam = enumParam223;
                            case PreciousLoot(enumParam224):
                                enumParam = enumParam224;
                            case Meta(enumParam225):
                                enumParam = enumParam225;
                            case Perk(enumParam226):
                                enumParam = enumParam226;
                            case Skin(enumParam227):
                                enumParam = enumParam227;
                            case Head(enumParam228):
                                enumParam = enumParam228;
                            case Aspect(enumParam229):
                                enumParam = enumParam229;
                            case BossRushStatueUnlock(enumParam230):
                                enumParam = enumParam230;
                        }
                        item7._itemData = dataItem4.byId.get(enumParam);
                    }
                    itemData4 = (cast item7._itemData);
                    this._baseInfCache = itemData4;
                    buffedInfCache = itemData4;
                } else {
                    buffedInfCache = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = item8.kind;
                        switch (kind6) {
                            case Weapon(enumParam231):
                                enumParam = enumParam231;
                            case Active(enumParam232):
                                enumParam = enumParam232;
                            case Talisman(enumParam233):
                                enumParam = enumParam233;
                            case BagItem(enumParam234):
                                enumParam = enumParam234;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam235):
                                enumParam = enumParam235;
                            case PreciousLoot(enumParam236):
                                enumParam = enumParam236;
                            case Meta(enumParam237):
                                enumParam = enumParam237;
                            case Perk(enumParam238):
                                enumParam = enumParam238;
                            case Skin(enumParam239):
                                enumParam = enumParam239;
                            case Head(enumParam240):
                                enumParam = enumParam240;
                            case Aspect(enumParam241):
                                enumParam = enumParam241;
                            case BossRushStatueUnlock(enumParam242):
                                enumParam = enumParam242;
                        }
                        item8._itemData = dataItem5.byId.get(enumParam);
                    }
                    itemData5 = (cast item8._itemData);
                    this._baseInfCache = itemData5;
                } else {
                    itemData5 = this._baseInfCache;
                }
                commonProps3 = itemData5.commonProps;
                item9 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                this._buffedInfCache = item9;
                buffedInfCache = item9;
            }
        }
        this.fxColor = cast(buffedInfCache.props.color, Int);
        this.onFront = false;
        super.set_easeSpritePos(true);
        super.setDepth(Const.DP_FOREGROUND);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function initSayDeck(): Void {
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "I hope you have food for me. || Flying sword voiceline: When invoked.", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "*yawn* ... Why did you wake me up for? || Flying sword voiceline: When invoked.", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "We're fighting? Who? Ah, doesn't matter! || Flying sword voiceline: When invoked.", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "Où tu étais ? Et avec qui ? || Flying sword voiceline: When invoked.", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "I missed you so much. || Flying sword voiceline: When invoked.", null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = GetText.inlineL113(langT6, "I’m not letting you out of my sight ever again. || Flying sword voiceline: When invoked.", null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = GetText.inlineL113(langT7, "It’s just me and you from now on. || Flying sword voiceline: When invoked.", null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = GetText.inlineL113(langT8, "It’s so much better when we’re together. || Flying sword voiceline: When invoked.", null);
        this.appearDeck = cast hl.types.ArrayObj.alloc(nativeArray);
        var nativeArray2: hl.NativeArray<String> = new hl.NativeArray<String>(1);
        var langT9: GetText = Lang.t;
        nativeArray2[0] = GetText.inlineL113(langT9, "DLC3 Jealous FlyingSword just killed a pet : Is there something wrong ?", null);
        this.killedPetDeck = cast hl.types.ArrayObj.alloc(nativeArray2);
        var nativeArray3: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT10: GetText = Lang.t;
        nativeArray3[0] = GetText.inlineL113(langT10, "I feel like the island changed a bit... No, I must be imagining things. || Flying sword voiceline: Small talk.", null);
        var langT11: GetText = Lang.t;
        nativeArray3[1] = GetText.inlineL113(langT11, "The last monster was kinda spicy... || Flying sword voiceline: Small talk.", null);
        var langT12: GetText = Lang.t;
        nativeArray3[2] = GetText.inlineL113(langT12, "At least the landscape is pretty. || Flying sword voiceline: Small talk.", null);
        var langT13: GetText = Lang.t;
        nativeArray3[3] = GetText.inlineL113(langT13, "I'm glad I don't have a sense of smell. || Flying sword voiceline: Small talk.", null);
        this.smallTalkDeck = cast hl.types.ArrayObj.alloc(nativeArray3);
        var nativeArray4: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT14: GetText = Lang.t;
        nativeArray4[0] = GetText.inlineL113(langT14, "Come on, hit something! || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        var langT15: GetText = Lang.t;
        nativeArray4[1] = GetText.inlineL113(langT15, "I'm boooored... || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        var langT16: GetText = Lang.t;
        nativeArray4[2] = GetText.inlineL113(langT16, "Give me monsters!!! || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        var langT17: GetText = Lang.t;
        nativeArray4[3] = GetText.inlineL113(langT17, "Where's the fight ? || Flying sword voiceline: Will soon disappeared because it's bored.", null);
        this.impatientDeck = cast hl.types.ArrayObj.alloc(nativeArray4);
        var nativeArray5: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT18: GetText = Lang.t;
        nativeArray5[0] = GetText.inlineL113(langT18, "You never use me anyway! I'm off. || Flying sword voiceline: When disappearing.", null);
        var langT19: GetText = Lang.t;
        nativeArray5[1] = GetText.inlineL113(langT19, "You're boring, ciao! || Flying sword voiceline: When disappearing.", null);
        var langT20: GetText = Lang.t;
        nativeArray5[2] = GetText.inlineL113(langT20, "Wake me up when there's some action. || Flying sword voiceline: When disappearing.", null);
        var langT21: GetText = Lang.t;
        nativeArray5[3] = GetText.inlineL113(langT21, "You’re always busy! || Flying sword voiceline: When disappearing.", null);
        var langT22: GetText = Lang.t;
        nativeArray5[4] = GetText.inlineL113(langT22, "Pourquoi on ne peut pas tuer ensemble !? || Flying sword voiceline: When disappearing.", null);
        var langT23: GetText = Lang.t;
        nativeArray5[5] = GetText.inlineL113(langT23, "On ne massacre plus comme avant... || Flying sword voiceline: When disappearing.", null);
        this.disappearDeck = cast hl.types.ArrayObj.alloc(nativeArray5);
        var nativeArray6: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT24: GetText = Lang.t;
        nativeArray6[0] = GetText.inlineL113(langT24, "Yes! Let's kill them! || Flying sword voiceline: When grabbed by the Hero.", null);
        var langT25: GetText = Lang.t;
        nativeArray6[1] = GetText.inlineL113(langT25, "Come on! Kill them! || Flying sword voiceline: When grabbed by the Hero.", null);
        var langT26: GetText = Lang.t;
        nativeArray6[2] = GetText.inlineL113(langT26, "Nobody handles me like you do. || Flying sword voiceline: When grabbed by the Hero.", null);
        this.grabDeck = cast hl.types.ArrayObj.alloc(nativeArray6);
        var nativeArray7: hl.NativeArray<String> = new hl.NativeArray<String>(1);
        var langT27: GetText = Lang.t;
        nativeArray7[0] = GetText.inlineL113(langT27, "Let's go hunt some more! || Flying sword voiceline: When released by the Hero.", null);
        this.releaseDeck = cast hl.types.ArrayObj.alloc(nativeArray7);
        var nativeArray8: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT28: GetText = Lang.t;
        nativeArray8[0] = GetText.inlineL113(langT28, "I'm preparing this one! || Flying sword voiceline: When attacking an unmarked target.", null);
        var langT29: GetText = Lang.t;
        nativeArray8[1] = GetText.inlineL113(langT29, "Hey oh~ hey oh~ ! || Flying sword voiceline: When attacking an unmarked target.", null);
        var langT30: GetText = Lang.t;
        nativeArray8[2] = GetText.inlineL113(langT30, "Tayauuh! || Flying sword voiceline: When attacking an unmarked target.", null);
        this.attackUnmarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray8);
        var nativeArray9: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT31: GetText = Lang.t;
        nativeArray9[0] = GetText.inlineL113(langT31, "Your blood is mine! || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).", null);
        var langT32: GetText = Lang.t;
        nativeArray9[1] = GetText.inlineL113(langT32, "Yummi! || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).", null);
        var langT33: GetText = Lang.t;
        nativeArray9[2] = GetText.inlineL113(langT33, "Feels good, doesn't it? || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).", null);
        this.attackConsumeDeck = cast hl.types.ArrayObj.alloc(nativeArray9);
        var nativeArray10: hl.NativeArray<String> = new hl.NativeArray<String>(2);
        var langT34: GetText = Lang.t;
        nativeArray10[0] = GetText.inlineL113(langT34, "This one is ready, let's kill it! || Flying sword voiceline: When a target has max number of marks.", null);
        var langT35: GetText = Lang.t;
        nativeArray10[1] = GetText.inlineL113(langT35, "Consume the marks! || Flying sword voiceline: When a target has max number of marks.", null);
        this.attackFullMarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray10);
        var nativeArray11: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT36: GetText = Lang.t;
        nativeArray11[0] = GetText.inlineL113(langT36, "Yes! || Flying sword voiceline: When the Hero consumes a mark.", null);
        var langT37: GetText = Lang.t;
        nativeArray11[1] = GetText.inlineL113(langT37, "Hit them! || Flying sword voiceline: When the Hero consumes a mark.", null);
        var langT38: GetText = Lang.t;
        nativeArray11[2] = GetText.inlineL113(langT38, "More! || Flying sword voiceline: When the Hero consumes a mark.", null);
        var langT39: GetText = Lang.t;
        nativeArray11[3] = GetText.inlineL113(langT39, "Ahaha! || Flying sword voiceline: When the Hero consumes a mark.", null);
        this.parentHitMarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray11);
        var nativeArray12: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT40: GetText = Lang.t;
        nativeArray12[0] = GetText.inlineL113(langT40, "Focus on the marked ones! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        var langT41: GetText = Lang.t;
        nativeArray12[1] = GetText.inlineL113(langT41, "I didn't mark this one! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        var langT42: GetText = Lang.t;
        nativeArray12[2] = GetText.inlineL113(langT42, "Wrong target! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        var langT43: GetText = Lang.t;
        nativeArray12[3] = GetText.inlineL113(langT43, "Lemme mark them first! || Flying sword voiceline: When the Hero hit an unmarked target.", null);
        this.parentHitNoMarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray12);
        var nativeArray13: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT44: GetText = Lang.t;
        nativeArray13[0] = GetText.inlineL113(langT44, "Let me at it! || Flying sword voiceline: When the Hero has fully marked a target.", null);
        var langT45: GetText = Lang.t;
        nativeArray13[1] = GetText.inlineL113(langT45, "I wanna eat it! || Flying sword voiceline: When the Hero has fully marked a target.", null);
        var langT46: GetText = Lang.t;
        nativeArray13[2] = GetText.inlineL113(langT46, "Release me now! || Flying sword voiceline: When the Hero has fully marked a target.", null);
        this.parentHitFullMarkDeck = cast hl.types.ArrayObj.alloc(nativeArray13);
    }

    public function initAreas(): Void {
        var area1A: tool.Area = new tool.Area(84.0, cast 120);
        area1A.setRelativePos(this, 84.0, 24.0);
        var area1B: tool.Area = new tool.Area(168.0, 36.0);
        area1B.setRelativePos(this, 0.0, -48.0);
        var area2A: tool.Area = new tool.Area(144.0, cast 48);
        area2A.setRelativePos(this, 36.0, 12.0);
        var area2B: tool.Area = new tool.Area(84.0, cast 144);
        area2B.setRelativePos(this, 132.0, -48.0);
        var area3A: tool.Area = new tool.Area(168.0, cast 48);
        area3A.setRelativePos(this, 108.0, 12.0);
        var area3B: tool.Area = new tool.Area(192.0, cast 48);
        area3B.setRelativePos(this, 36.0, -36.0);
        var area3C: tool.Area = new tool.Area(72.0, cast 48);
        area3C.setRelativePos(this, -72.0, -60.0);
        this.compositeAreas = ([[area1A, area1B], [area2A, area2B], [area3A, area3B, area3C]] : Array<Array<tool.Area>>);
    }

    public override function init(): Void {
        var enumParam: String;
        var cd2: tool.Cooldown;
        super.init();
        this.initAreas();
        this.initSayDeck();
        this.initReplacedWeapon();
        this.attackList = ([] : Array<OldSkill>);
        this.currentAttackId = -1;
        this.nextAttackId = -1;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam183):
                enumParam = enumParam183;
            case Active(enumParam184):
                enumParam = enumParam184;
            case Talisman(enumParam185):
                enumParam = enumParam185;
            case BagItem(enumParam186):
                enumParam = enumParam186;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam187):
                enumParam = enumParam187;
            case PreciousLoot(enumParam188):
                enumParam = enumParam188;
            case Meta(enumParam189):
                enumParam = enumParam189;
            case Perk(enumParam190):
                enumParam = enumParam190;
            case Skin(enumParam191):
                enumParam = enumParam191;
            case Head(enumParam192):
                enumParam = enumParam192;
            case Aspect(enumParam193):
                enumParam = enumParam193;
            case BossRushStatueUnlock(enumParam194):
                enumParam = enumParam194;
        }
        this.weaponInfos = Cdb.getWeapon(enumParam);
        var i: Int = 0;
        for (skillInfo in this.weaponInfos.strikeChain) {
            this.initSkill(skillInfo, i);
            i++;
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        this.move = new tool.mv.MvFly(this);
        this.move.onTargetReached = this.onMoveTargetReached;
        this.onMoveTargetReached();
        var petKiller: Bool = false;
        if (this._level.map.infos.group == 1) {
            for (pet in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (!Std.is(pet, en.Pet) && !Std.is(pet, en.pet.PetMob) || Std.is(pet, en.pet.FlyingSword)) {
                    continue;
                }
                this.target = pet;
                pet.set_team(this._level.teamMob);
                this.currentAttackId = 0;
                petKiller = true;
                if (!(0.0 < this.attackList[this.currentAttackId].chargeF) && this.attackList[this.currentAttackId].isReady()) {
                    this.attackList[this.currentAttackId].prepare(null);
                    this.currentPetToKill = pet;
                    cd2 = this.cd;
                    cd2._setF(1319108608, 0.5 * this.cd.baseFps, false);
                }
                break;
            }
        }
        if (petKiller == false) {
            this.swordSay(this.appearDeck);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1321205760, 10.0 * this.cd.baseFps, false);
        }
    }

    public function initSkill(info: Rows.StrikeRow, indexStrike: Int): Void {
        var attack: OldSkill = new OldSkill("attack", this, null);
        var chargeCD: Float = info.hitFrame * 2 / 60.0;
        var attackLengthS: Array<Float> = ([] : Array<Float>);
        var newX: Array<Float> = ([] : Array<Float>);
        var newY: Array<Float> = ([] : Array<Float>);
        attack.useSoundsFromWeapon(info);
        attack.setTimers(chargeCD, 0.0, null);
        attack.dynOnChargeStart = () -> {
        var dir: Int;
        this.spr.get_anim().play(info.animId, null, null);
        var value: Float = (this.spr.get_anim().stack[0].frames.length - 1) * 2 / 60.0;
        var attackLengthS2: Array<Float> = attackLengthS;
        attackLengthS2[0] = value;
        this.lockAiS(attackLengthS[0]);
        this.move.stop();
        this.cancelVelocities();
        var target2: Entity = this.target;
        if (target2 == null) {
            dir = this.dir;
        } else {
            var value2: Float = this.cx + this.xr;
            dir = ((target2.cx + target2.xr) * 24.0 < value2 * 24.0 ? -1 : 1);
        }
        var dir4: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir4) {
            this.onDirChange(dir4);
        }
        @:bypassAccessor this.dir = dir4;
        return;
    };
        attack.dynOnCharging = function(value3: Float): Void {
            var enumParam: String;
            var itemData: Rows.ItemRow2;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var itemData2: Rows.ItemRow2;
            if (this.target == null) {
                attack.interrupt();
                return;
            }
            var value4: Float = (this.cx + this.xr) * 24.0;
            var target3: Entity = this.target;
            var value5: Float = target3.cx + target3.xr;
            var dir2: Int = this.dir;
            if (this._baseInfCache == null) {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam153):
                            enumParam = enumParam153;
                        case Active(enumParam154):
                            enumParam = enumParam154;
                        case Talisman(enumParam155):
                            enumParam = enumParam155;
                        case BagItem(enumParam156):
                            enumParam = enumParam156;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam157):
                            enumParam = enumParam157;
                        case PreciousLoot(enumParam158):
                            enumParam = enumParam158;
                        case Meta(enumParam159):
                            enumParam = enumParam159;
                        case Perk(enumParam160):
                            enumParam = enumParam160;
                        case Skin(enumParam161):
                            enumParam = enumParam161;
                        case Head(enumParam162):
                            enumParam = enumParam162;
                        case Aspect(enumParam163):
                            enumParam = enumParam163;
                        case BossRushStatueUnlock(enumParam164):
                            enumParam = enumParam164;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                var this2: en.pet.FlyingSword = this;
                itemData = (cast item3._itemData);
                this2._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var newX2: Array<Float> = newX;
            newX2[0] = value4 + (value5 * 24.0 + dir2 * cast(itemData.props.offsetX, Float) * 24.0 - value4) * value3;
            var value6: Float = (this.cy + this.yr) * 24.0;
            var target2: Entity = this.target;
            var value7: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var dir3: Int = this.dir;
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam165):
                            enumParam = enumParam165;
                        case Active(enumParam166):
                            enumParam = enumParam166;
                        case Talisman(enumParam167):
                            enumParam = enumParam167;
                        case BagItem(enumParam168):
                            enumParam = enumParam168;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam169):
                            enumParam = enumParam169;
                        case PreciousLoot(enumParam170):
                            enumParam = enumParam170;
                        case Meta(enumParam171):
                            enumParam = enumParam171;
                        case Perk(enumParam172):
                            enumParam = enumParam172;
                        case Skin(enumParam173):
                            enumParam = enumParam173;
                        case Head(enumParam174):
                            enumParam = enumParam174;
                        case Aspect(enumParam175):
                            enumParam = enumParam175;
                        case BossRushStatueUnlock(enumParam176):
                            enumParam = enumParam176;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                var this3: en.pet.FlyingSword = this;
                itemData2 = (cast item4._itemData);
                this3._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            var newY2: Array<Float> = newY;
            newY2[0] = value6 + (value7 + dir3 * cast(itemData2.props.offsetY, Float) * 24.0 - value6) * value3;
            this.setPosPixel(newX[0], newY[0]);
        };
        attack.dynOnExecute = function(value3: Float): Void {
            this.hitCurrentTarget(attackLengthS[0], (cast this.compositeAreas : Array<Array<tool.Area>>)[indexStrike]);
            attack.playReleaseSfx(0.3, null);
            this._level.fx.playWeaponAnim(this, info, 1.0, null, null, null);
            this.currentAttackId = this.nextAttackId;
            this.nextAttackId = -1;
        };
        attack.dynOnInterrupt = function(_arg: Float) {
        this.spr.get_anim().stopWithStateAnims();
        this.unlockAi();
    };
        this.attackList.push(attack);
    }

    public override function getRelevantTierFor(i: tool.InventItem): Int {
        if (this.parent != null) {
            return this.parent.getRelevantTierFor(i);
        }
        return super.getRelevantTierFor(i);
    }

    public function hitCurrentTarget(chargeCD: Float, areas: Array<tool.Area>): Void {
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var affectInfoToRemove: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
        var itemData4: Rows.ItemRow2;
        var props4: Rows.ItemRowProps;
        var itemData5: Rows.ItemRow2;
        var itemData6: Rows.ItemRow2;
        var props6: Rows.ItemRowProps;
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam1687):
                        enumParam = enumParam1687;
                    case Active(enumParam1688):
                        enumParam = enumParam1688;
                    case Talisman(enumParam1689):
                        enumParam = enumParam1689;
                    case BagItem(enumParam1690):
                        enumParam = enumParam1690;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1691):
                        enumParam = enumParam1691;
                    case PreciousLoot(enumParam1692):
                        enumParam = enumParam1692;
                    case Meta(enumParam1693):
                        enumParam = enumParam1693;
                    case Perk(enumParam1694):
                        enumParam = enumParam1694;
                    case Skin(enumParam1695):
                        enumParam = enumParam1695;
                    case Head(enumParam1696):
                        enumParam = enumParam1696;
                    case Aspect(enumParam1697):
                        enumParam = enumParam1697;
                    case BossRushStatueUnlock(enumParam1698):
                        enumParam = enumParam1698;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsDps: Dynamic = itemData.props.dps;
        var trR0_var2: libs.Rand = null;
        var trR0_var3: Bool = false;
        var propsDps2: Float;
        if (propsDps == null) {
            propsDps2 = 0.0;
        } else {
            var trR0_typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (trR0_typeof2) {
                case TInt, TFloat:
                    propsDps2 = cast(propsDps, Float);
                case TBool:
                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR0_var15: Array<Float> = propsDps;
                    if (trR0_var15.length == 1) {
                        if (trR0_var3 || Cdb.NO_RANDOM) {
                            propsDps2 = trR0_var15[0];
                        } else {
                            var trR0_var41: Float = trR0_var15[0];
                            var trR0_var19: Float;
                            if (trR0_var2 == null) {
                                trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var51;
                                trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR0_var63: Float = trR0_var41 * trR0_var19;
                            propsDps2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                        }
                    } else {
                        if (trR0_var3) {
                            propsDps2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                        } else {
                            if (trR0_var2 == null) {
                                var trR0_var94: Float = trR0_var15[0];
                                var trR0_var100: Float = trR0_var15[1];
                                propsDps2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                            } else {
                                var trR0_var110: Float = trR0_var15[0];
                                var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var118;
                                propsDps2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                            }
                        }
                    }
                case TClass(String):
                    propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    propsDps2 = 0.0;
            }
        }
        var damage: Float = propsDps2 * chargeCD;
        var parent: Entity = this.parent;
        var e: tool.Team.TeamIterator;
        if (parent._team == null) {
            e = null;
        } else {
            var team: tool.Team = parent._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1 = e.next();
            var touched = false;
            for (area in areas) {
                if (!touched) {
                    if (e1.life <= 0 || e1.destroyed) {
                    touched = false;
                } else {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                var rpHit0Var17: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var17 = area.x;
                                } else {
                                    var rpHit0Relativeto2: Entity;
                                    rpHit0Relativeto2 = area.relativeTo;
                                    rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var22: Bool;
                                if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var64 = area.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity;
                                        rpHit0Relativeto3 = area.relativeTo;
                                        rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var22 = false;
                                }
                                var rpHit0Var26: Bool;
                                if (rpHit0Var22) {
                                    var rpHit0Var95: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var95 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto4: Entity;
                                            rpHit0Relativeto4 = area.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto5: Entity;
                                            rpHit0Relativeto5 = area.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var26 = false;
                                }
                                if (rpHit0Var26) {
                                    var rpHit0Var153: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var153 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto6: Entity;
                                            rpHit0Relativeto6 = area.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto7: Entity;
                                            rpHit0Relativeto7 = area.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area.y;
                                        }
                                    }
                                    touched = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    touched = false;
                                }
                            } else {
                                var rpHit0Var215: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var215 = area.x;
                                } else {
                                    var rpHit0Relativeto8: Entity;
                                    rpHit0Relativeto8 = area.relativeTo;
                                    rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var266: Bool;
                                if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var241 = area.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity;
                                        rpHit0Relativeto9 = area.relativeTo;
                                        rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx * 0.5;
                                } else {
                                    rpHit0Var266 = false;
                                }
                                var rpHit0Var321: Bool;
                                if (rpHit0Var266) {
                                    var rpHit0Var268: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var268 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto10: Entity;
                                            rpHit0Relativeto10 = area.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto11: Entity;
                                            rpHit0Relativeto11 = area.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.heiPx * 0.5;
                                } else {
                                    rpHit0Var321 = false;
                                }
                                if (rpHit0Var321) {
                                    var rpHit0Var323: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var323 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto12: Entity;
                                            rpHit0Relativeto12 = area.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto13: Entity;
                                            rpHit0Relativeto13 = area.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area.y;
                                        }
                                    }
                                    touched = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.heiPx * 0.5;
                                } else {
                                    touched = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                var rpHit0Var16: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var16 = area.x;
                                } else {
                                    var rpHit0Relativeto14: Entity;
                                    rpHit0Relativeto14 = area.relativeTo;
                                    rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var396: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var396 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto15: Entity;
                                        rpHit0Relativeto15 = area.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto16: Entity;
                                        rpHit0Relativeto16 = area.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area.y;
                                    }
                                }
                                var rpHit0Var438: Float;
                                rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                                var rpHit0Var448: Float;
                                rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                touched = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var rpHit0Var476: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var476 = area.x;
                                } else {
                                    var rpHit0Relativeto17: Entity;
                                    rpHit0Relativeto17 = area.relativeTo;
                                    rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit0Var534: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - e1.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var506 = area.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity;
                                        rpHit0Relativeto18 = area.relativeTo;
                                        rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    rpHit0Var534 = false;
                                }
                                var rpHit0Var592: Bool;
                                if (rpHit0Var534) {
                                    var rpHit0Var537: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var537 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto19: Entity;
                                            rpHit0Relativeto19 = area.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto20: Entity;
                                            rpHit0Relativeto20 = area.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    rpHit0Var592 = false;
                                }
                                if (rpHit0Var592) {
                                    var rpHit0Var595: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var595 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto21: Entity;
                                            rpHit0Relativeto21 = area.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit0Relativeto22: Entity;
                                            rpHit0Relativeto22 = area.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area.y;
                                        }
                                    }
                                    touched = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    touched = false;
                                }
                            }
                        }
                    }
                } else {
                    touched = true;
                }
            }
            if (!touched) {
                continue;
            }
            var atk = tool.atk.AttackUtils.createFromHeroItem(this, this.item, damage);
            atk.setTag(2, e1.affects[127].length > 0);
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item4.kind;
                    var enumParam: String;
                    switch (kind3) {
                        case Weapon(enumParam1699):
                            enumParam = enumParam1699;
                        case Active(enumParam1700):
                            enumParam = enumParam1700;
                        case Talisman(enumParam1701):
                            enumParam = enumParam1701;
                        case BagItem(enumParam1702):
                            enumParam = enumParam1702;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1703):
                            enumParam = enumParam1703;
                        case PreciousLoot(enumParam1704):
                            enumParam = enumParam1704;
                        case Meta(enumParam1705):
                            enumParam = enumParam1705;
                        case Perk(enumParam1706):
                            enumParam = enumParam1706;
                        case Skin(enumParam1707):
                            enumParam = enumParam1707;
                        case Head(enumParam1708):
                            enumParam = enumParam1708;
                        case Aspect(enumParam1709):
                            enumParam = enumParam1709;
                        case BossRushStatueUnlock(enumParam1710):
                            enumParam = enumParam1710;
                    }
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                    item4._itemData = byId2.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            atk.critMul = cast(itemData2.props.bonus, Float);
            tool.atk.AttackUtils.hit(atk, e1);
            if (atk.isSuccess()) {
                if (this._baseInfCache == null) {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
                        var enumParam: String;
                        switch (kind4) {
                            case Weapon(enumParam1711):
                                enumParam = enumParam1711;
                            case Active(enumParam1712):
                                enumParam = enumParam1712;
                            case Talisman(enumParam1713):
                                enumParam = enumParam1713;
                            case BagItem(enumParam1714):
                                enumParam = enumParam1714;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1715):
                                enumParam = enumParam1715;
                            case PreciousLoot(enumParam1716):
                                enumParam = enumParam1716;
                            case Meta(enumParam1717):
                                enumParam = enumParam1717;
                            case Perk(enumParam1718):
                                enumParam = enumParam1718;
                            case Skin(enumParam1719):
                                enumParam = enumParam1719;
                            case Head(enumParam1720):
                                enumParam = enumParam1720;
                            case Aspect(enumParam1721):
                                enumParam = enumParam1721;
                            case BossRushStatueUnlock(enumParam1722):
                                enumParam = enumParam1722;
                        }
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item5._itemData = byId3.get(enumParam);
                    }
                    itemData3 = (cast item5._itemData);
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                e1.bump(cast(itemData3.props.bump, Float) * this.dir, 0.0, null);
                var level2: pr.Level = this._level;
                level2.fx.bloodHit(atk, e1);
                var hasTag: Bool = atk.hasTag(2);
                if (hasTag) {
                    affectInfoToRemove = e1.getShortestAffect(127, null);
                    if (affectInfoToRemove != null) {
                        e1.removeAffects(affectInfoToRemove);
                    }
                    if (!this.item.hasAffix("DurabilityUp")) {
                        if (this._baseInfCache == null) {
                            var item7: tool.InventItem = this.item;
                            if (item7._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = item7.kind;
                                var enumParam: String;
                                switch (kind5) {
                                    case Weapon(enumParam1723):
                                        enumParam = enumParam1723;
                                    case Active(enumParam1724):
                                        enumParam = enumParam1724;
                                    case Talisman(enumParam1725):
                                        enumParam = enumParam1725;
                                    case BagItem(enumParam1726):
                                        enumParam = enumParam1726;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam1727):
                                        enumParam = enumParam1727;
                                    case PreciousLoot(enumParam1728):
                                        enumParam = enumParam1728;
                                    case Meta(enumParam1729):
                                        enumParam = enumParam1729;
                                    case Perk(enumParam1730):
                                        enumParam = enumParam1730;
                                    case Skin(enumParam1731):
                                        enumParam = enumParam1731;
                                    case Head(enumParam1732):
                                        enumParam = enumParam1732;
                                    case Aspect(enumParam1733):
                                        enumParam = enumParam1733;
                                    case BossRushStatueUnlock(enumParam1734):
                                        enumParam = enumParam1734;
                                }
                                var byId4: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                item7._itemData = byId4.get(enumParam);
                            }
                            itemData4 = (cast item7._itemData);
                            this._baseInfCache = itemData4;
                        } else {
                            itemData4 = this._baseInfCache;
                        }
                        props4 = itemData4.props;
                        this.setDepopTimer(cast(props4.duration2, Float));
                    }
                }
                var countAffect: Int = e1.countAffect(126);
                if (this._baseInfCache == null) {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind6: tool.InventItemKind = item8.kind;
                        var enumParam: String;
                        switch (kind6) {
                            case Weapon(enumParam1735):
                                enumParam = enumParam1735;
                            case Active(enumParam1736):
                                enumParam = enumParam1736;
                            case Talisman(enumParam1737):
                                enumParam = enumParam1737;
                            case BagItem(enumParam1738):
                                enumParam = enumParam1738;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1739):
                                enumParam = enumParam1739;
                            case PreciousLoot(enumParam1740):
                                enumParam = enumParam1740;
                            case Meta(enumParam1741):
                                enumParam = enumParam1741;
                            case Perk(enumParam1742):
                                enumParam = enumParam1742;
                            case Skin(enumParam1743):
                                enumParam = enumParam1743;
                            case Head(enumParam1744):
                                enumParam = enumParam1744;
                            case Aspect(enumParam1745):
                                enumParam = enumParam1745;
                            case BossRushStatueUnlock(enumParam1746):
                                enumParam = enumParam1746;
                        }
                        var byId5: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                        item8._itemData = byId5.get(enumParam);
                    }
                    itemData5 = (cast item8._itemData);
                    this._baseInfCache = itemData5;
                } else {
                    itemData5 = this._baseInfCache;
                }
                if (countAffect < cast(itemData5.props.maxNumberOfMarks, Int)) {
                    if (this._baseInfCache == null) {
                        var item9: tool.InventItem = this.item;
                        if (item9._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind7: tool.InventItemKind = item9.kind;
                            var enumParam: String;
                            switch (kind7) {
                                case Weapon(enumParam1747):
                                    enumParam = enumParam1747;
                                case Active(enumParam1748):
                                    enumParam = enumParam1748;
                                case Talisman(enumParam1749):
                                    enumParam = enumParam1749;
                                case BagItem(enumParam1750):
                                    enumParam = enumParam1750;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1751):
                                    enumParam = enumParam1751;
                                case PreciousLoot(enumParam1752):
                                    enumParam = enumParam1752;
                                case Meta(enumParam1753):
                                    enumParam = enumParam1753;
                                case Perk(enumParam1754):
                                    enumParam = enumParam1754;
                                case Skin(enumParam1755):
                                    enumParam = enumParam1755;
                                case Head(enumParam1756):
                                    enumParam = enumParam1756;
                                case Aspect(enumParam1757):
                                    enumParam = enumParam1757;
                                case BossRushStatueUnlock(enumParam1758):
                                    enumParam = enumParam1758;
                            }
                            var byId6: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                            item9._itemData = byId6.get(enumParam);
                        }
                        itemData6 = (cast item9._itemData);
                        this._baseInfCache = itemData6;
                    } else {
                        itemData6 = this._baseInfCache;
                    }
                    e1.setAffectS(126, cast(itemData6.props.duration, Float), 0.0, null);
                }
                var cd2 = this.cd;
            var rpCD = this.cd;
                cd2._setF(1317011456, (1.0 + Math.random()) * rpCD.baseFps, false);
            }
        }
        var flag: Bool;
        if (this._level != null) {
            var rpGen:Null<Int> = null;
            var rpLoot:Null<Int> = null;
            var n: Null<Int> = 5;
            var rpMeta:Null<Int> = null;
            var rpVis:Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (rpGen != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
            } else {
                if (rpLoot != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (rpMeta != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                        } else {
                            if (rpVis != null) {
                                flag = infosFlagsProps.visualFlags & 1 << cast(rpVis, Int) != 0;
                            } else {
                                flag = true;
                            }
                        }
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            for (entity in this._level.listCurrentQuadElements) {
                var e1: Entity = entity;
                var touched = false;
                for (area in areas) {
                    var flag2: Bool;
                    if (e1.life <= 0 || e1.destroyed) {
                    flag2 = false;
                } else {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                var rpHit1Var17: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var17 = area.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = area.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var64 = area.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = area.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var95 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = area.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = area.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var153 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = area.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = area.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + area.y;
                                        }
                                    }
                                    flag2 = rpHit1Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var215 = area.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = area.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var241 = area.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = area.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var268 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = area.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = area.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var323 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = area.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = area.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + area.y;
                                        }
                                    }
                                    flag2 = rpHit1Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.heiPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                var rpHit1Var16: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var16 = area.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = area.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var396 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = area.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = area.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + area.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (e1.cx + e1.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                flag2 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (area.relativeTo == null) {
                                    rpHit1Var476 = area.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = area.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= rpHit1Var476 - area.widPx * 0.5 - e1.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var506 = area.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = area.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (e1.cx + e1.xr) * 24.0 < rpHit1Var506 + area.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var537 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = area.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = area.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + area.y;
                                        }
                                    }
                                    rpHit1Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit1Var537 - area.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var595 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = area.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = area.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + area.y;
                                        }
                                    }
                                    flag2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit1Var595 + area.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            }
                        }
                    }
                    if (flag2) {
                        touched = true;
                        break;
                    }
                }
                if (!touched) { continue; }
                if (touched) {
                var atk = tool.atk.AttackUtils.createFromHeroItem(this, this.item, damage);
                tool.atk.AttackUtils.hit(atk, entity);
                }
            }
        }
        this.target = null;
    }

    public override function get_globalUiX(): Float {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            return (cast this.parent : en.Hero).get_globalUiX();
        }
        return super.get_globalUiX();
    }

    public override function get_globalUiY(): Float {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            return (cast this.parent : en.Hero).get_globalUiY() - 24.0 * this._level.scroller.scaleY;
        }
        return super.get_globalUiY();
    }

    public function onMoveTargetReached(): Void {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            this.move.gotoPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
        } else {
            if (this.isImpatient()) {
                var parent4: Entity;
                parent4 = this.parent;
                var newY: Float;
                newY = (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY;
                newY += 12.0 * (this.backOrForth ? 1 : -1);
                this.move.speed = 0.3;
                var parent5: Entity;
                parent5 = this.parent;
                this.move.gotoPixel((parent5.cx + parent5.xr) * 24.0 - this.parent.dir * this.offsetX, newY);
                var backOrForth2: Bool;
                backOrForth2 = this.backOrForth;
                this.backOrForth = !backOrForth2;
            } else {
                var parent6: Entity;
                parent6 = this.parent;
                var newX: Float;
                newX = (parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX + 12.0 * (this.backOrForth ? 1 : -1);
                this.move.speed = 0.65;
                var parent7: Entity;
                parent7 = this.parent;
                this.move.gotoPixel(newX, (parent7.cy + parent7.yr) * 24.0 - parent7.hei * 0.5 + this.offsetY * (0.75 + Math.random() * 0.5));
                var backOrForth3: Bool;
                backOrForth3 = this.backOrForth;
                this.backOrForth = !backOrForth3;
            }
        }
    }

    public function unsetDepopTimer(): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1268776960);
        }
    }

    public function setDepopTimer(time: Float): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(time * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1268776960);
            if (get2 == null || !(frames < get2.frames)) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(1268776960, frames);
                        cd2.fastCheck.set(1268776960, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function getRemainingTime(): Float {
        var frames: Float;
        if (this.cd != null) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1268776960);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
        } else {
            return 0.0;
        }
        return frames / this.cd.baseFps;
    }

    public function isImpatient(): Bool {
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var flag2: Bool;
        var remainingTime: Float;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        if (!this.item.hasAffix("DurabilityUp")) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam88):
                            enumParam = enumParam88;
                        case Active(enumParam89):
                            enumParam = enumParam89;
                        case Talisman(enumParam90):
                            enumParam = enumParam90;
                        case BagItem(enumParam91):
                            enumParam = enumParam91;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam92):
                            enumParam = enumParam92;
                        case PreciousLoot(enumParam93):
                            enumParam = enumParam93;
                        case Meta(enumParam94):
                            enumParam = enumParam94;
                        case Perk(enumParam95):
                            enumParam = enumParam95;
                        case Skin(enumParam96):
                            enumParam = enumParam96;
                        case Head(enumParam97):
                            enumParam = enumParam97;
                        case Aspect(enumParam98):
                            enumParam = enumParam98;
                        case BossRushStatueUnlock(enumParam99):
                            enumParam = enumParam99;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            flag = itemData != null;
        } else {
            flag = false;
        }
        if (flag) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam100):
                            enumParam = enumParam100;
                        case Active(enumParam101):
                            enumParam = enumParam101;
                        case Talisman(enumParam102):
                            enumParam = enumParam102;
                        case BagItem(enumParam103):
                            enumParam = enumParam103;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam104):
                            enumParam = enumParam104;
                        case PreciousLoot(enumParam105):
                            enumParam = enumParam105;
                        case Meta(enumParam106):
                            enumParam = enumParam106;
                        case Perk(enumParam107):
                            enumParam = enumParam107;
                        case Skin(enumParam108):
                            enumParam = enumParam108;
                        case Head(enumParam109):
                            enumParam = enumParam109;
                        case Aspect(enumParam110):
                            enumParam = enumParam110;
                        case BossRushStatueUnlock(enumParam111):
                            enumParam = enumParam111;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            flag2 = itemData2.props != null;
        } else {
            flag2 = false;
        }
        if (flag2) {
            remainingTime = this.getRemainingTime();
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam112):
                            enumParam = enumParam112;
                        case Active(enumParam113):
                            enumParam = enumParam113;
                        case Talisman(enumParam114):
                            enumParam = enumParam114;
                        case BagItem(enumParam115):
                            enumParam = enumParam115;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam116):
                            enumParam = enumParam116;
                        case PreciousLoot(enumParam117):
                            enumParam = enumParam117;
                        case Meta(enumParam118):
                            enumParam = enumParam118;
                        case Perk(enumParam119):
                            enumParam = enumParam119;
                        case Skin(enumParam120):
                            enumParam = enumParam120;
                        case Head(enumParam121):
                            enumParam = enumParam121;
                        case Aspect(enumParam122):
                            enumParam = enumParam122;
                        case BossRushStatueUnlock(enumParam123):
                            enumParam = enumParam123;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
        } else {
            return true;
        }
        return remainingTime < cast(itemData3.props.lock, Float);
    }

    public function parentHitTarget(crit: Bool, fullMark: Bool): Void {
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var flag2: Bool;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        if (crit) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam85):
                            enumParam = enumParam85;
                        case Active(enumParam86):
                            enumParam = enumParam86;
                        case Talisman(enumParam87):
                            enumParam = enumParam87;
                        case BagItem(enumParam88):
                            enumParam = enumParam88;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam89):
                            enumParam = enumParam89;
                        case PreciousLoot(enumParam90):
                            enumParam = enumParam90;
                        case Meta(enumParam91):
                            enumParam = enumParam91;
                        case Perk(enumParam92):
                            enumParam = enumParam92;
                        case Skin(enumParam93):
                            enumParam = enumParam93;
                        case Head(enumParam94):
                            enumParam = enumParam94;
                        case Aspect(enumParam95):
                            enumParam = enumParam95;
                        case BossRushStatueUnlock(enumParam96):
                            enumParam = enumParam96;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            flag = itemData != null;
        } else {
            flag = false;
        }
        if (flag) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam97):
                            enumParam = enumParam97;
                        case Active(enumParam98):
                            enumParam = enumParam98;
                        case Talisman(enumParam99):
                            enumParam = enumParam99;
                        case BagItem(enumParam100):
                            enumParam = enumParam100;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam101):
                            enumParam = enumParam101;
                        case PreciousLoot(enumParam102):
                            enumParam = enumParam102;
                        case Meta(enumParam103):
                            enumParam = enumParam103;
                        case Perk(enumParam104):
                            enumParam = enumParam104;
                        case Skin(enumParam105):
                            enumParam = enumParam105;
                        case Head(enumParam106):
                            enumParam = enumParam106;
                        case Aspect(enumParam107):
                            enumParam = enumParam107;
                        case BossRushStatueUnlock(enumParam108):
                            enumParam = enumParam108;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            flag2 = itemData2.props != null;
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam109):
                            enumParam = enumParam109;
                        case Active(enumParam110):
                            enumParam = enumParam110;
                        case Talisman(enumParam111):
                            enumParam = enumParam111;
                        case BagItem(enumParam112):
                            enumParam = enumParam112;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam113):
                            enumParam = enumParam113;
                        case PreciousLoot(enumParam114):
                            enumParam = enumParam114;
                        case Meta(enumParam115):
                            enumParam = enumParam115;
                        case Perk(enumParam116):
                            enumParam = enumParam116;
                        case Skin(enumParam117):
                            enumParam = enumParam117;
                        case Head(enumParam118):
                            enumParam = enumParam118;
                        case Aspect(enumParam119):
                            enumParam = enumParam119;
                        case BossRushStatueUnlock(enumParam120):
                            enumParam = enumParam120;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            this.savedDepopCd = cast(itemData3.props.duration2, Float);
        }
    }

    public function swordSay(textDeck: Array<String>, textColor: Int = 16723744, bgColor: Int = 1118481, forced: Bool = false): Void {
        if (this.cd == null || this.cd.fastCheck.exists(1321205760) && !forced) {
            return;
        }
        var text: String = textDeck[Std.random(textDeck.length - 1 + 1)];
        super.closeSay();
        var textColor2: Null<Int> = textColor;
        if (textColor2 == null) {
            textColor2 = 16777215;
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(text, null, null, null);
            if (this.lastSay != null) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd3._setF(226492416, frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(cast(textColor2, Int));
            }
        }
        this.lastSay.forceSfxPlay = true;
        this.lastSay.speechVolume = 0.5;
        this.cd._setS(1317011456, (5.0 + Math.random() * 5.0), false);
    }

    public override function onTargetLost(): Void {
        this.resetAttackQueue();
    }

    public function resetAttackQueue(): Void {
        this.currentAttackId = -1;
        this.nextAttackId = -1;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "aiLocked":
                this.spr.get_anim().stopWithStateAnims();
            case "despawnCD":
                this.depop();
            case "noCombatCD":
                if (this.cd == null || !this.cd.fastCheck.exists(230686720)) {
                    this.swordSay(this.disappearDeck);
                    var parent: en.Hero;
                    parent = (cast this.parent : en.Hero);
                    var dir: Int = (parent == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent.cx + parent.xr) * 24.0 ? -1 : 1));
                    var dir2: Int;
                    dir2 = (dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir2) {
                        this.onDirChange(dir2);
                    }
                    @:bypassAccessor this.dir = dir2;
                    this.move.stop();
                    this.cd._setF(1549795328, 1.5 * this.cd.baseFps, false);
                    this.cd._setF(486539264, 1.5 * this.cd.baseFps, false);
                }
            case "petDie":
                if (this.currentPetToKill.destroyed) {
                    return;
                }
                if (Std.is(this.currentPetToKill, en.Pet)) {
                    (cast this.currentPetToKill : en.Pet).depop();
                } else {
                    if (Std.is(this.currentPetToKill, en.mob.S_ProtectorMushroom)) {
                        (cast this.currentPetToKill : en.mob.S_ProtectorMushroom).mushExplose(5.0);
                    } else {
                        if (Std.is(this.currentPetToKill, en.mob.S_LilStaphy)) {
                            (cast this.currentPetToKill : en.pet.PetMob).restoreItem();
                            this.currentPetToKill.kill();
                            var lAudio: LevelAudio;
                            lAudio = this._level.lAudio;
                            var loadCache: hxd.res.Sound;
                            loadCache = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_zmb_die.wav", hxd.res.Sound); }) : hxd.res.Sound);
                            var currentPetToKill3: Entity;
                            currentPetToKill3 = this.currentPetToKill;
                            var currentPetToKill2: Entity;
                            currentPetToKill2 = this.currentPetToKill;
                            lAudio.playEventAt(loadCache, (currentPetToKill3.cx + currentPetToKill3.xr) * 24.0, (currentPetToKill2.cy + currentPetToKill2.yr) * 24.0 - currentPetToKill2.hei * 0.5, null, null, null);
                        } else {
                            if (Std.is(this.currentPetToKill, en.mob.S_Cat)) {
                                var cat: en.mob.S_Cat;
                                cat = (cast this.currentPetToKill : en.mob.S_Cat);
                                if (cat.attached) {
                                    cat.detach();
                                } else {
                                    var value: Float;
                                    value = 0.2 * this.dir;
                                    if (cat.life > 0 && !cat.destroyed) {
                                        var n: Int;
                                        n = (value > 0.0 ? 1 : -1);
                                        var value2: Float;
                                        value2 = 0.5 + (cat.dx + cat.bdx + (value < 0.0 ? -value : value)) * 5.0;
                                        var value3: Float;
                                        if (cat.get_pf() == null) {
                                            value3 = 0.0;
                                        } else {
                                            var value4: Float;
                                            value4 = cat.cx + cat.xr;
                                            var left: Int;
                                            if (n == -1) {
                                                left = cat.get_pf().left;
                                            } else {
                                                var pf: Platform;
                                                pf = cat.get_pf();
                                                left = pf.left + pf.wid - 1 + 1;
                                            }
                                            var value5: Float;
                                            value5 = value4 - left;
                                            value3 = (value5 < 0.0 ? -value5 : value5);
                                        }
                                        if (value2 < value3) {
                                            cat.bump(value, -0.4, true);
                                        }
                                    }
                                }
                                new FlyingSwordJealousCat(this._level.game.hero, this, cat);
                                return;
                            }
                        }
                    }
                }
                new FlyingSwordJealous(this._level.game.hero, this);
            default:
                return;
        }
    }

    public override function initTarget(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var dhAll: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item5: Dynamic;
        var item4: en.Mob;
        var affects2: Array<Dynamic>;
        var affects3: Array<Dynamic>;
        var flag: Bool;
        var flag2: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement2: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item6: Dynamic;
        var item7: en.Mob;
        var life: Int;
        var flag3: Bool;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll7: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement3: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item8: Dynamic;
        var item9: en.Mob;
        var parent2: Entity;
        var value: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var value2: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var value3: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var value4: Float;
        var hei2: Float;
        var value5: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var value6: Float;
        var hei3: Float;
        var value7: Float;
        var flag4: Bool;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll10: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll11: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement4: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item10: Dynamic;
        var item11: en.Mob;
        var parent3: Entity;
        var is2: Bool;
        var flag5: Bool;
        var levelMap: LevelMap;
        var cx6: Int;
        var cy6: Int;
        var wid2: Int;
        var cx7: Int;
        var n: Int;
        var cy7: Int;
        var tr0_var361_2: Bool;
        var cx8: Int;
        var cx9: Float;
        var xr4: Float;
        var n2: Int;
        var cy8: Int;
        var cy9: Float;
        var yr4: Float;
        var value8: Float;
        var hei4: Float;
        var n3: Int;
        var cx10: Int;
        var cx11: Float;
        var xr5: Float;
        var n4: Int;
        var cy10: Int;
        var cy11: Float;
        var yr5: Float;
        var value9: Float;
        var hei5: Float;
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        var n9: Int;
        var levelMap2: LevelMap;
        var wid3: Int;
        var flag6: Bool;
        var wid5: Int;
        var levelMap3: LevelMap;
        var list: Array<Int>;
        var n10: Int;
        var n11: Int;
        var n12: Int;
        var flag7: Bool;
        var levelMap4: LevelMap;
        var n13: Int;
        var wid6: Int;
        var n14: Int;
        var flag8: Bool;
        var fastSpots2: Array<SpotFlags>;
        var spotFlags: SpotFlags;
        var n15: Int;
        var levelMap5: LevelMap;
        var wid7: Int;
        var flag9: Bool;
        var wid8: Int;
        var levelMap6: LevelMap;
        var list2: Array<Int>;
        var n16: Int;
        var n17: Int;
        var n18: Int;
        var flag10: Bool;
        var levelMap7: LevelMap;
        var n19: Int;
        var wid9: Int;
        var n20: Int;
        var flag11: Bool;
        var fastSpots3: Array<SpotFlags>;
        var spotFlags2: SpotFlags;
        var n21: Int;
        var flag12: Bool;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var flag13: Bool;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var n31: Int;
        var n32: Int;
        var n33: Int;
        var flag14: Bool;
        var n34: Int;
        var levelMap8: LevelMap;
        var wid4: Int;
        var flag15: Bool;
        var wid10: Int;
        var levelMap9: LevelMap;
        var list3: Array<Int>;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var flag16: Bool;
        var levelMap10: LevelMap;
        var n38: Int;
        var wid11: Int;
        var n39: Int;
        var flag17: Bool;
        var fastSpots4: Array<SpotFlags>;
        var spotFlags3: SpotFlags;
        var n40: Int;
        var n41: Int;
        var n42: Int;
        var levelMap11: LevelMap;
        var wid12: Int;
        var flag18: Bool;
        var wid13: Int;
        var levelMap12: LevelMap;
        var list4: Array<Int>;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var flag19: Bool;
        var levelMap13: LevelMap;
        var n46: Int;
        var wid14: Int;
        var n47: Int;
        var flag20: Bool;
        var fastSpots5: Array<SpotFlags>;
        var spotFlags4: SpotFlags;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n54: Int;
        var n55: Int;
        var n56: Int;
        var n57: Int;
        var flag21: Bool;
        var n58: Int;
        var n59: Int;
        var n60: Int;
        var n61: Int;
        var n62: Int;
        var n63: Int;
        var n64: Int;
        var n65: Int;
        var flag22: Bool;
        var n66: Int;
        var flag23: Bool;
        var n67: Int;
        var n68: Int;
        var flag24: Bool;
        var n69: Int;
        var flag25: Bool;
        var dhAll12: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll13: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll14: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement5: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item12: Dynamic;
        var item13: en.Mob;
        var level2: pr.Level;
        var viewport: Viewport;
        var cx12: Int;
        var cx13: Float;
        var xr6: Float;
        var value10: Float;
        var cy12: Int;
        var cy13: Float;
        var yr6: Float;
        var value11: Float;
        var hei6: Float;
        var value12: Float;
        var item14: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId: haxe.ds.StringMap<Dynamic>;
        var itemData2: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var propsLimit: Int;
        var x2: Float;
        var value13: Float;
        var value14: Float;
        var wid15: Int;
        var y2: Float;
        var value15: Float;
        var value16: Float;
        var hei7: Int;
        var flag26: Bool;
        var flag27: Bool;
        var dhAll15: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll16: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll17: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement7: tool.DecisionHelper.DecisionElement<en.Mob>;
        var score2: Float;
        var dhAll18: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement6: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item15: Dynamic;
        var item16: en.Mob;
        var affects4: Array<Dynamic>;
        var dhAll19: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll20: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement8: tool.DecisionHelper.DecisionElement<en.Mob>;
        var score3: Float;
        var dhAll21: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement9: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item17: Dynamic;
        var dhAll22: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var dhAll23: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement10: tool.DecisionHelper.DecisionElement<en.Mob>;
        var item18: Dynamic;
        var dhAll24: Array<tool.DecisionHelper.DecisionElement<en.Mob>>;
        var decisionElement11: tool.DecisionHelper.DecisionElement<en.Mob>;
        super.initTarget();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1009):
                        enumParam = enumParam1009;
                    case Active(enumParam1010):
                        enumParam = enumParam1010;
                    case Talisman(enumParam1011):
                        enumParam = enumParam1011;
                    case BagItem(enumParam1012):
                        enumParam = enumParam1012;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1013):
                        enumParam = enumParam1013;
                    case PreciousLoot(enumParam1014):
                        enumParam = enumParam1014;
                    case Meta(enumParam1015):
                        enumParam = enumParam1015;
                    case Perk(enumParam1016):
                        enumParam = enumParam1016;
                    case Skin(enumParam1017):
                        enumParam = enumParam1017;
                    case Head(enumParam1018):
                        enumParam = enumParam1018;
                    case Aspect(enumParam1019):
                        enumParam = enumParam1019;
                    case BossRushStatueUnlock(enumParam1020):
                        enumParam = enumParam1020;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var range: Null<Float> = itemData.props.range;
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this._level.teamMob.asMobs : Array<en.Mob>));
        dh.remove(function(item4) {
            if (item4.life > 0 && !item4.destroyed && item4.canBeHitBy(this.parent)) {
                if (item4.affects[28].length <= 0) {
                    flag = item4.affects[76].length <= 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            return !flag;
        });
        dh.remove(function(item7) {
            life = item7.life;
            return !(item7.life > 0 && !item7.destroyed);
        });
        dh.remove(function(item9) {
            parent2 = this.parent;
            if (item9 == null) {
                value = 99999.0;
            } else {
                cx3 = parent2.cx;
                cx2 = parent2.cx;
                xr2 = parent2.xr;
                value2 = cx2 + parent2.xr;
                cx4 = item9.cx;
                cx5 = item9.cx;
                xr3 = item9.xr;
                value3 = value2 - (cx5 + item9.xr);
                cy2 = parent2.cy;
                cy3 = parent2.cy;
                yr2 = parent2.yr;
                value4 = cy3 + parent2.yr;
                hei2 = parent2.hei;
                value5 = value4 - 0.020833333333333332 * parent2.hei;
                cy4 = item9.cy;
                cy5 = item9.cy;
                yr3 = item9.yr;
                value6 = cy5 + item9.yr;
                hei3 = item9.hei;
                value7 = value6 - 0.020833333333333332 * item9.hei;
                value = value3 * value3 + (value5 - value7) * (value5 - value7);
            }
            return value > cast(range, Float) * cast(range, Float);
        });
        dh.remove(function(item11) {
            parent3 = this.parent;
            var tr0_var9: level.LevelMap;
            var tr0_var129: level.LevelMap;
            var tr0_var16: level.LevelMap;
            var tr0_var215: level.LevelMap;
            var tr0_var41: level.LevelTypes.SpotFlags;
            var tr0_var231: level.LevelMap;
            var tr0_var35: level.LevelMap;
            var tr0_var322: level.LevelMap;
            var tr0_var332: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var tr0_var364: level.LevelMap;
            var tr0_var397: level.LevelMap;
            var tr0_var451: level.LevelMap;
            var tr0_var461: level.LevelTypes.SpotFlags;
            var tr0_var480: level.LevelMap;
            var tr0_var516: level.LevelMap;
            var tr0_var573: level.LevelMap;
            var tr0_var584: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;

            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = parent3;
            var tr0_var13: Bool;
            if (Std.is(item11, en.inter.Door) || Std.is(item11, en.active.EtheralDoorSocle)) {
                if (parent3._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = parent3._level.map;
                }
                var tr0_eCx: Int = item11.cx;
                var tr0_eCy: Int = item11.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                tr0_var361_2 = parent3.sightCheckCase(item11.cx - 1, item11.cy, (null : Null<Int>)) || parent3.sightCheckCase(item11.cx + 1, item11.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((item11.cx + item11.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((item11.cy + item11.yr) * 24.0 - item11.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    if ((parent3 : Entity)._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = (parent3 : Entity)._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (true) {
                            if ((parent3 : Entity)._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = (parent3 : Entity)._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                    } else {
                                        tr0_var37 = true;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = false;
                        }
                    } else {
                        tr0_var37 = true;
                    }
                    var tr0_var40: Bool;
                    if (!tr0_var37) {
                        if ((parent3 : Entity)._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if ((parent3 : Entity)._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (true) {
                                if ((parent3 : Entity)._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = (parent3 : Entity)._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                        } else {
                                            tr0_var44 = true;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = false;
                            }
                        } else {
                            tr0_var44 = true;
                        }
                        var tr0_var45: Bool;
                        if (!tr0_var44) {
                            if ((parent3 : Entity)._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = (parent3 : Entity)._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        tr0_var361_2 = false;
                    } else {
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = false;
                                    }
                                } else {
                                    tr0_var58 = true;
                                }
                                var tr0_var60: Bool;
                                if (!tr0_var58) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = false;
                                    }
                                } else {
                                    tr0_var571 = true;
                                }
                                var tr0_var581: Bool;
                                if (!tr0_var571) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (true ? parent3.isPositionEmptyWithoutOneWay : parent3.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        tr0_var361_2 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var626;
                    }
                }
            }
            return !tr0_var361_2;
        });
        dh.remove(function(item13) {
            level2 = this._level;
            viewport = this._level.viewport;
            cx12 = item13.cx;
            cx13 = item13.cx;
            xr6 = item13.xr;
            value10 = cx13 + item13.xr;
            cy12 = item13.cy;
            cy13 = item13.cy;
            yr6 = item13.yr;
            value11 = (cy13 + item13.yr) * 24.0;
            hei6 = item13.hei;
            value12 = value11 - item13.hei * 0.5;
            if (this._baseInfCache == null) {
                item14 = this.item;
                if (item14._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item14.kind;
                    switch (kind3) {
                        case Weapon(enumParam1021):
                            enumParam = enumParam1021;
                        case Active(enumParam1022):
                            enumParam = enumParam1022;
                        case Talisman(enumParam1023):
                            enumParam = enumParam1023;
                        case BagItem(enumParam1024):
                            enumParam = enumParam1024;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1025):
                            enumParam = enumParam1025;
                        case PreciousLoot(enumParam1026):
                            enumParam = enumParam1026;
                        case Meta(enumParam1027):
                            enumParam = enumParam1027;
                        case Perk(enumParam1028):
                            enumParam = enumParam1028;
                        case Skin(enumParam1029):
                            enumParam = enumParam1029;
                        case Head(enumParam1030):
                            enumParam = enumParam1030;
                        case Aspect(enumParam1031):
                            enumParam = enumParam1031;
                        case BossRushStatueUnlock(enumParam1032):
                            enumParam = enumParam1032;
                    }
                    byId = dataItem2.byId;
                    item14._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item14._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            props = itemData2.props;
            propsLimit = Std.int(cast(itemData2.props.limit, Float));
            x2 = viewport.x;
            value13 = value10 * 24.0 - viewport.x;
            value14 = (value13 < 0.0 ? -value13 : value13);
            wid15 = viewport.wid;
            if ((viewport.wid >> 1) + propsLimit >= value14) {
                y2 = viewport.y;
                value15 = value12 - viewport.y;
                value16 = (value15 < 0.0 ? -value15 : value15);
                hei7 = viewport.hei;
                flag26 = value16 <= (viewport.hei >> 1) + propsLimit;
            } else {
                flag26 = false;
            }
            return !flag26;
        });
        dh.score(function(item16) return item16.affects[127].length > 0 ? 100.0 : 0.0);
        dh.score(function(item17) return item17.countAffect(126) * -10);
        dh.score(function(item18) return Math.random());
        this.target = dh.getBest();
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            if (this.cd != null) {
                return this.cd.fastCheck.exists(230686720);
            }
            return false;
        }
        return true;
    }

    public override function fixedUpdate(): Void { var impatientDeck: Array<String>; var item3: tool.InventItem; var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>; var kind2: tool.InventItemKind; var enumParam: String; var itemData: Rows.ItemRow2; var flag: Bool; var flag2: Bool; var dist: Float; var value: Float; var value2: Float; var value3: Float; var item4: tool.InventItem; var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>; var kind3: tool.InventItemKind; var itemData2: Rows.ItemRow2; var item5: tool.InventItem; var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>; var kind4: tool.InventItemKind; var itemData3: Rows.ItemRow2; var item6: tool.InventItem; var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>; var kind5: tool.InventItemKind; var itemData4: Rows.ItemRow2; if ((this.cd == null || !this.cd.fastCheck.exists(230686720)) && !this.cd.fastCheck.exists(1317011456)) { if (this.isImpatient() && (this.cd == null || !this.cd.fastCheck.exists(230686720))) { impatientDeck = cast this.impatientDeck; } else { impatientDeck = cast this.smallTalkDeck; } this.swordSay(impatientDeck); } if (this.cd != null && this.cd.fastCheck.exists(230686720)) { var parent2: Entity = this.parent; var parent3: Entity = this.parent; super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5); } super.fixedUpdate(); if (this.aiLocked()) { return; } if (this.target != null) { var countAffect: Int = this.target.countAffect(126); if (this._baseInfCache == null) { item3 = this.item; if (item3._itemData == null) { dataItem = Data.item; kind2 = item3.kind; switch (kind2) { case Weapon(enumParam257): enumParam = enumParam257; case Active(enumParam258): enumParam = enumParam258; case Talisman(enumParam259): enumParam = enumParam259; case BagItem(enumParam260): enumParam = enumParam260; case __D_Passive: enumParam = null; case Consumable(enumParam261): enumParam = enumParam261; case PreciousLoot(enumParam262): enumParam = enumParam262; case Meta(enumParam263): enumParam = enumParam263; case Perk(enumParam264): enumParam = enumParam264; case Skin(enumParam265): enumParam = enumParam265; case Head(enumParam266): enumParam = enumParam266; case Aspect(enumParam267): enumParam = enumParam267; case BossRushStatueUnlock(enumParam268): enumParam = enumParam268; } item3._itemData = dataItem.byId.get(enumParam); } itemData = (cast item3._itemData); this._baseInfCache = itemData; } else { itemData = this._baseInfCache; } flag = countAffect >= cast(itemData.props.maxNumberOfMarks, Int); } else { flag = false; } if (flag) { this.initTarget(); } if (this.target != null) { var target: Entity = this.target; flag2 = target.life > 0 && !target.destroyed; } else { flag2 = false; } if (flag2) { this.updateAttack(); return; } if (this.target == null && (!this.move.hasTarget() || this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0))) { var parent5: Entity = this.parent; if (parent5 == null) { dist = 99999.0; } else { if (parent5 == null) { value = 99999.0; } else { value2 = this.cx + this.xr - (parent5.cx + parent5.xr); value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei); value = value2 * value2 + value3 * value3; } dist = Math.sqrt(value); } if (this._baseInfCache == null) { item4 = this.item; if (item4._itemData == null) { dataItem2 = Data.item; kind3 = item4.kind; switch (kind3) { case Weapon(enumParam269): enumParam = enumParam269; case Active(enumParam270): enumParam = enumParam270; case Talisman(enumParam271): enumParam = enumParam271; case BagItem(enumParam272): enumParam = enumParam272; case __D_Passive: enumParam = null; case Consumable(enumParam273): enumParam = enumParam273; case PreciousLoot(enumParam274): enumParam = enumParam274; case Meta(enumParam275): enumParam = enumParam275; case Perk(enumParam276): enumParam = enumParam276; case Skin(enumParam277): enumParam = enumParam277; case Head(enumParam278): enumParam = enumParam278; case Aspect(enumParam279): enumParam = enumParam279; case BossRushStatueUnlock(enumParam280): enumParam = enumParam280; } item4._itemData = dataItem2.byId.get(enumParam); } itemData2 = (cast item4._itemData); this._baseInfCache = itemData2; } else { itemData2 = this._baseInfCache; } var t: Float = dist / cast(itemData2.props.distance, Float); if (this._baseInfCache == null) { item5 = this.item; if (item5._itemData == null) { dataItem3 = Data.item; kind4 = item5.kind; switch (kind4) { case Weapon(enumParam281): enumParam = enumParam281; case Active(enumParam282): enumParam = enumParam282; case Talisman(enumParam283): enumParam = enumParam283; case BagItem(enumParam284): enumParam = enumParam284; case __D_Passive: enumParam = null; case Consumable(enumParam285): enumParam = enumParam285; case PreciousLoot(enumParam286): enumParam = enumParam286; case Meta(enumParam287): enumParam = enumParam287; case Perk(enumParam288): enumParam = enumParam288; case Skin(enumParam289): enumParam = enumParam289; case Head(enumParam290): enumParam = enumParam290; case Aspect(enumParam291): enumParam = enumParam291; case BossRushStatueUnlock(enumParam292): enumParam = enumParam292; } item5._itemData = dataItem3.byId.get(enumParam); } itemData3 = (cast item5._itemData); this._baseInfCache = itemData3; } else { itemData3 = this._baseInfCache; } var propsSpeed: Float = cast(itemData3.props.speed, Float); if (this._baseInfCache == null) { item6 = this.item; if (item6._itemData == null) { dataItem4 = Data.item; kind5 = item6.kind; switch (kind5) { case Weapon(enumParam293): enumParam = enumParam293; case Active(enumParam294): enumParam = enumParam294; case Talisman(enumParam295): enumParam = enumParam295; case BagItem(enumParam296): enumParam = enumParam296; case __D_Passive: enumParam = null; case Consumable(enumParam297): enumParam = enumParam297; case PreciousLoot(enumParam298): enumParam = enumParam298; case Meta(enumParam299): enumParam = enumParam299; case Perk(enumParam300): enumParam = enumParam300; case Skin(enumParam301): enumParam = enumParam301; case Head(enumParam302): enumParam = enumParam302; case Aspect(enumParam303): enumParam = enumParam303; case BossRushStatueUnlock(enumParam304): enumParam = enumParam304; } item6._itemData = dataItem4.byId.get(enumParam); } itemData4 = (cast item6._itemData); this._baseInfCache = itemData4; } else { itemData4 = this._baseInfCache; } this.move.speed = propsSpeed + (cast(itemData4.props.speed2, Float) - propsSpeed) * t; var parent6: Entity = this.parent; var parent4: Entity = this.parent; this.move.gotoPixel((parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY); } this.move.update(); if (this.dx < 0.0) { var dir: Int = -1; if (this.onDirChange != null && this.dir != dir) { this.onDirChange(dir); } @:bypassAccessor this.dir = dir; } else { if (this.dx > 0.0) { var dir: Int = 1; if (this.onDirChange != null && this.dir != dir) { this.onDirChange(dir); } @:bypassAccessor this.dir = dir; } } }

    public function updateAttack(): Void {
        if (this.currentAttackId < 0) {
            this.currentAttackId = Std.random(this.attackList.length - 1 + 1);
        }
        if (this.nextAttackId < 0) {
            this.nextAttackId = 1 + Std.random(this.attackList.length - 1 - 1 + 1);
            if (this.nextAttackId == this.currentAttackId) {
                this.nextAttackId--;
            }
        }
        if (this.target != null) {
            if (!(0.0 < this.attackList[this.currentAttackId].chargeF) && this.attackList[this.currentAttackId].isReady()) {
                this.attackList[this.currentAttackId].prepare(null);
            }
        }
    }

    public override function postUpdate(): Void {
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        super.postUpdate();
        if (this.cd == null || !this.cd.fastCheck.exists(230686720)) {
            this._level.fx.tailLine(this, this.fxColor, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        }
        if (!this.item.hasAffix("DurabilityUp")) {
            var heroItem: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
            if (heroItem != null && heroItem.getCountdown() == null) {
                heroItem.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var time2: Int;
        var time: Float = (this.cd != null && this.cd.fastCheck.exists(230686720) ? this.savedDepopCd : this.getRemainingTime());
        if (time >= 0.0) {
            time2 = Std.int(time);
        } else {
            var time3: Int = Std.int(time);
            time2 = (time == time3 ? time3 : time3 - 1);
        }
        return { i: time2, max: null };
    };
            }
        }
        if (!this.isImpatient()) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam224):
                            enumParam = enumParam224;
                        case Active(enumParam225):
                            enumParam = enumParam225;
                        case Talisman(enumParam226):
                            enumParam = enumParam226;
                        case BagItem(enumParam227):
                            enumParam = enumParam227;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam228):
                            enumParam = enumParam228;
                        case PreciousLoot(enumParam229):
                            enumParam = enumParam229;
                        case Meta(enumParam230):
                            enumParam = enumParam230;
                        case Perk(enumParam231):
                            enumParam = enumParam231;
                        case Skin(enumParam232):
                            enumParam = enumParam232;
                        case Head(enumParam233):
                            enumParam = enumParam233;
                        case Aspect(enumParam234):
                            enumParam = enumParam234;
                        case BossRushStatueUnlock(enumParam235):
                            enumParam = enumParam235;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            super.setGlowColor(cast(itemData.props.color, Int), null, null, null);
        } else {
            if (this._baseInfCache == null) {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam236):
                            enumParam = enumParam236;
                        case Active(enumParam237):
                            enumParam = enumParam237;
                        case Talisman(enumParam238):
                            enumParam = enumParam238;
                        case BagItem(enumParam239):
                            enumParam = enumParam239;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam240):
                            enumParam = enumParam240;
                        case PreciousLoot(enumParam241):
                            enumParam = enumParam241;
                        case Meta(enumParam242):
                            enumParam = enumParam242;
                        case Perk(enumParam243):
                            enumParam = enumParam243;
                        case Skin(enumParam244):
                            enumParam = enumParam244;
                        case Head(enumParam245):
                            enumParam = enumParam245;
                        case Aspect(enumParam246):
                            enumParam = enumParam246;
                        case BossRushStatueUnlock(enumParam247):
                            enumParam = enumParam247;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            var propsColor2: Int = cast(itemData2.props.color2, Int);
            if (this._baseInfCache == null) {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam248):
                            enumParam = enumParam248;
                        case Active(enumParam249):
                            enumParam = enumParam249;
                        case Talisman(enumParam250):
                            enumParam = enumParam250;
                        case BagItem(enumParam251):
                            enumParam = enumParam251;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam252):
                            enumParam = enumParam252;
                        case PreciousLoot(enumParam253):
                            enumParam = enumParam253;
                        case Meta(enumParam254):
                            enumParam = enumParam254;
                        case Perk(enumParam255):
                            enumParam = enumParam255;
                        case Skin(enumParam256):
                            enumParam = enumParam256;
                        case Head(enumParam257):
                            enumParam = enumParam257;
                        case Aspect(enumParam258):
                            enumParam = enumParam258;
                        case BossRushStatueUnlock(enumParam259):
                            enumParam = enumParam259;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            var propsColor: Int = cast(itemData3.props.color, Int);
            var remainingTime: Float = this.getRemainingTime();
            if (this._baseInfCache == null) {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam260):
                            enumParam = enumParam260;
                        case Active(enumParam261):
                            enumParam = enumParam261;
                        case Talisman(enumParam262):
                            enumParam = enumParam262;
                        case BagItem(enumParam263):
                            enumParam = enumParam263;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam264):
                            enumParam = enumParam264;
                        case PreciousLoot(enumParam265):
                            enumParam = enumParam265;
                        case Meta(enumParam266):
                            enumParam = enumParam266;
                        case Perk(enumParam267):
                            enumParam = enumParam267;
                        case Skin(enumParam268):
                            enumParam = enumParam268;
                        case Head(enumParam269):
                            enumParam = enumParam269;
                        case Aspect(enumParam270):
                            enumParam = enumParam270;
                        case BossRushStatueUnlock(enumParam271):
                            enumParam = enumParam271;
                    }
                    item6._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item6._itemData);
                this._baseInfCache = itemData4;
            } else {
                itemData4 = this._baseInfCache;
            }
            var value: Float = remainingTime / cast(itemData4.props.lock, Float);
            var value2: Float = (((propsColor2 >>> 16) & 255 : UInt)) / (cast 255);
            var value3: Float = (((propsColor2 >>> 8 & 255 : UInt))) / (cast 255);
            var value4: Float = ((propsColor2 & 255 : UInt)) / (cast 255);
            var value5: Float = (((propsColor >>> 16) & 255 : UInt)) / (cast 255);
            var value6: Float = (((propsColor >>> 8 & 255 : UInt))) / (cast 255);
            var value7: Float = ((propsColor & 255 : UInt)) / (cast 255);
            var max2: Float = Math.max(0.0, value);
            var min: Float = Math.min(1.0, max2);
            super.setGlowColor(Std.int((value2 + (value5 - value2) * min) * 255.0) << 16 | Std.int((value3 + (value6 - value3) * min) * 255.0) << 8 | Std.int((value4 + (value7 - value4) * min) * 255.0), null, null, null);
        }
    }

    public override function depop(): Void {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            super.debuff(null);
        }
        super.depop();
        var parent = this.parent;
        this._level.fx.frostExplosion(
            (this.cx + this.xr) * 24.0,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(parent == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent.cx + parent.xr) * 24.0 ? -1 : 1)),
            24.0, this.fxColor);
    }

    public override function buff(buffItem: tool.InventItem): Void {
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(230686720);
            this.onDebuff(buffItem);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(230686720, 99999.0 * this.cd.baseFps, false);
            this.onBuff(buffItem);
        }
    }

    public override function onBuff(buffItem: tool.InventItem): Void {
        super.onBuff(buffItem);
        (cast this.parent : en.Hero).activeSkillsManager.startCooldownForItem(buffItem, 0.5);
        for (skill in this.attackList) {
            skill.interrupt();
        }
        this.visible = false;
        var lAudio: LevelAudio = this._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_sword_grab.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var parent3: Entity = this.parent;
        var parent2: Entity = this.parent;
        lAudio.playEventAt(loadCache, (parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, 0.5, null, null);
        this.overrideEquipedWeapon(true);
        this.savedDepopCd = this.getRemainingTime();
        this.unsetDepopTimer();
        this.swordSay(this.grabDeck);
    }

    public function getStoredWeaponItem(): tool.InventItem {
        return this.replacedWeaponItem;
    }

    public function overrideEquipedWeapon(withFeedbacks: Bool): Void {
        var chosenWeapon: tool.Cooldown.Weapon = this.chooseWeaponToReplace();
        if (chosenWeapon != null && chosenWeapon.wInfos.item != "NotFlyingSword") {
            this.replacedWeaponItem = chosenWeapon.item;
            (cast this.parent : en.Hero).inventory.remove(chosenWeapon.item);
            chosenWeapon.dispose();
        } else {
            this.replacedWeaponItem = null;
        }
        this.equipWeapon();
        this.initReplacedWeapon();
        if (withFeedbacks) {
            (cast this.parent : en.Hero).highlighHudSlotFor(this.weaponItem, 30719, 0.5);
            var tile: h2d.Tile = (cast this.parent : en.Hero).spr.lib.getTile("AtkFlyingSwordC", 11, 0.5, 0.5, null).clone();
            var os: tool.OnionSkin = tool.OnionSkin.fromEntity((cast this.parent : en.Hero), tile, this.fxColor, cast 1, cast 1, false);
            var parent3: Entity = (cast this.parent : en.Hero);
            this._level.fx.shieldParryStart((cast this.parent : en.Hero), this.fxColor, -(parent3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent3.cx + parent3.xr) * 24.0 ? -1 : 1)));
            var parent5: en.Hero = (cast this.parent : en.Hero);
            var parent2: en.Hero = (cast this.parent : en.Hero);
            this._level.fx.tailLineFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (parent5.cx + parent5.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, this.fxColor, 0.5, 2.0, 1.0);
        }
    }

    public function initReplacedWeapon(): Void {
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        if (this.replacedWeaponItem == null) {
            if (this.replacedWeapon != null) {
                this.replacedWeapon.dispose();
                this.replacedWeapon = null;
            }
            return;
        }
        this.replacedWeapon = tool.Cooldown.Weapon.create((cast this.parent : en.Hero), this.replacedWeaponItem);
        this.replacedWeaponItem.removeAllAffixes("ShopRerolled");
        this.replacedWeaponItem.restoreAmmoOnReload(this._level);
        var replacedWeaponItem: tool.InventItem = this.replacedWeaponItem;
        var ammo: Int = replacedWeaponItem.ammo;
        var flag2: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag2 = false;
        } else {
            var kind2: tool.InventItemKind = replacedWeaponItem.kind;
            switch (kind2) {
                case Weapon(enumParam76):
                    enumParam = enumParam76;
                case Active(enumParam77):
                    enumParam = enumParam77;
                case Talisman(enumParam78):
                    enumParam = enumParam78;
                case BagItem(enumParam79):
                    enumParam = enumParam79;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam80):
                    enumParam = enumParam80;
                case PreciousLoot(enumParam81):
                    enumParam = enumParam81;
                case Meta(enumParam82):
                    enumParam = enumParam82;
                case Perk(enumParam83):
                    enumParam = enumParam83;
                case Skin(enumParam84):
                    enumParam = enumParam84;
                case Head(enumParam85):
                    enumParam = enumParam85;
                case Aspect(enumParam86):
                    enumParam = enumParam86;
                case BossRushStatueUnlock(enumParam87):
                    enumParam = enumParam87;
            }
            flag2 = enumParam != null;
        }
        if (flag2) {
            if (replacedWeaponItem._itemData == null) {
                dataItem = Data.item;
                kind3 = replacedWeaponItem.kind;
                switch (kind3) {
                    case Weapon(enumParam88):
                        enumParam = enumParam88;
                    case Active(enumParam89):
                        enumParam = enumParam89;
                    case Talisman(enumParam90):
                        enumParam = enumParam90;
                    case BagItem(enumParam91):
                        enumParam = enumParam91;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam92):
                        enumParam = enumParam92;
                    case PreciousLoot(enumParam93):
                        enumParam = enumParam93;
                    case Meta(enumParam94):
                        enumParam = enumParam94;
                    case Perk(enumParam95):
                        enumParam = enumParam95;
                    case Skin(enumParam96):
                        enumParam = enumParam96;
                    case Head(enumParam97):
                        enumParam = enumParam97;
                    case Aspect(enumParam98):
                        enumParam = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        enumParam = enumParam99;
                }
                replacedWeaponItem._itemData = dataItem.byId.get(enumParam);
            }
            flag = replacedWeaponItem._itemData.commonProps.ammo != null;
        } else {
            flag = false;
        }
        if (flag) {
            var maxAmmo: Int = replacedWeaponItem.getMaxAmmo();
            if (ammo < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < ammo) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = ammo;
                }
            }
            maxAmmo3 = maxAmmo2;
        } else {
            maxAmmo3 = ammo;
        }
        @:bypassAccessor replacedWeaponItem.ammo = maxAmmo3;
    }

    public override function onDebuff(buffItem: tool.InventItem): Void {
        super.onDebuff(buffItem);
        (cast this.parent : en.Hero).activeSkillsManager.startCooldownForItem(buffItem, 0.5);
        this.removeOverrideWeapon(true);
        this.initReplacedWeapon();
        super.setPosCase(this.parent.cx, this.parent.cy, null, null);
        this.visible = true;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
        this._level.fx.petSpawn(this, 15640081);
        this.spr.get_anim().stopWithStateAnims();
        if (!this.item.hasAffix("DurabilityUp")) {
            this.setDepopTimer(Math.max(this.savedDepopCd, 2.0));
        }
        this.swordSay(this.releaseDeck);
    }

    public function removeOverrideWeapon(withFeedback: Bool): Void {
        var flag: Bool;
        if (this.weaponItem != null) {
            var parent: en.Hero = (cast this.parent : en.Hero);
            flag = parent.life > 0 && !parent.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            (cast this.parent : en.Hero).activeSkillsManager.saveItemCooldowns();
            (cast this.parent : en.Hero).inventory.remove(this.weaponItem);
            var oldItem: tool.InventItem = null;
            if (this.replacedWeaponItem != null) {
                oldItem = this.replacedWeaponItem;
                (cast this.parent : en.Hero).inventory.add(this.replacedWeaponItem);
                this.replacedWeaponItem = null;
            }
            (cast this.parent : en.Hero).onEquipedItemsChange(true, false, true);
            if (withFeedback && oldItem != null) {
                (cast this.parent : en.Hero).highlighHudSlotFor(oldItem, 16724736, 0.5);
            }
        }
    }

    public function chooseWeaponToReplace(): tool.Cooldown.Weapon {
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
            if (weapon == null) {
                return null;
            }
        }
        var nbNotFlyingSwords: Int = 0;
        for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
            if (weapon.wInfos.item == "NotFlyingSword") {
                nbNotFlyingSwords++;
            }
        }
        if (nbNotFlyingSwords == (cast this.parent : en.Hero).weaponsManager.mainWeapons.length) {
            if (this.weaponItem == null) {
                return null;
            }
            for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
                if (weapon.item.permanentId == this.weaponItem.permanentId) {
                    return weapon;
                }
            }
            return null;
        }
        if (nbNotFlyingSwords > 0) {
            for (weapon in (cast this.parent : en.Hero).weaponsManager.mainWeapons) {
                if (weapon.wInfos.item != "NotFlyingSword") {
                    return weapon;
                }
            }
            return null;
        }
        var buffItem: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
        if (buffItem == null) {
            return (cast this.parent : en.Hero).weaponsManager.mainWeapons[0];
        }
        return (cast this.parent : en.Hero).weaponsManager.mainWeapons[(cast this.parent : en.Hero).weaponsManager.mainWeapons.length - 1 - buffItem.posID];
    }

    public function generateWeaponItem(): tool.InventItem {
        var clonedItem: tool.InventItem = this.item.clone(false, "NotFlyingSword");
        return clonedItem;
    }

    public function equipWeapon(): Void {
        (cast this.parent : en.Hero).activeSkillsManager.saveItemCooldowns();
        if (this.weaponItem == null) {
            this.weaponItem = this.generateWeaponItem();
        }
        (cast this.parent : en.Hero).inventory.add(this.weaponItem);
        (cast this.parent : en.Hero).onEquipedItemsChange(true, false, true);
        var notFlyingSwordWeapon: tool.Cooldown.Weapon = null;
        for (weapon in cast(this.parent, en.Hero).weaponsManager.mainWeapons) {
            if (weapon != null && weapon.item == this.weaponItem) {
                notFlyingSwordWeapon = weapon;
                break;
            }
        }
        (cast notFlyingSwordWeapon : tool.weap.NotFlyingSword).swordPet = this;
    }

    public override function onBeginLongPress(): Void {
        super.lockAiS(1.0);
    }

    public override function noPetReaction(): Void {
        var inlineL113: String = GetText.inlineL113(Lang.t, "U30_SERENADE_NOPAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(inlineL113, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        this._level.fx.attackAnnounce(this);
        this.cd._setS(1321205760, 2.0, false);
        if (this.petCount == 0) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_1", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var get5: tool.Cooldown.ToolCdInst;
                    get5 = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get5 == null ? 0.0 : get5.frames);
                    cd3._setF(226492416, frames / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this.petCount == 1) {
                var inlineL113_2: String;
                inlineL113_2 = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var get7: tool.Cooldown.ToolCdInst;
                        get7 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get7 == null ? 0.0 : get7.frames);
                        cd5._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var inlineL113_3: String;
                inlineL113_3 = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var get9: tool.Cooldown.ToolCdInst;
                        get9 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get9 == null ? 0.0 : get9.frames);
                        cd7._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                var parent: Entity;
                parent = this.parent;
                var dir: Int = (parent == null ? this.dir : ((parent.cx + parent.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var dir2: Int;
                dir2 = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
                this.spr.get_anim().play("atkB", null, null).onEnd(function() {
        var arg0Cd: tool.Cooldown;
        var arg0Cd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var frames4: Float;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 1, null);
        atk.addTags([3, 7, 8, 9, 6, 10, 11, 12, 16]);
        tool.atk.AttackUtils.hit(atk, (cast this.parent : en.Hero));
        var inlineL113_4: String = GetText.inlineL113(Lang.t, "U30_SERENADE_PAT_4", null);
        if (this.life > 0 && !this.destroyed) {
            this.say(inlineL113_4, null, null, null);
            if (this.lastSay != null) {
                arg0Cd = this.cd;
                arg0Cd2 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    frames4 = 0.0;
                } else {
                    frames4 = get2.frames;
                }
                arg0Cd._setF(226492416, frames4 / this.cd.baseFps * 0.7 * arg0Cd2.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        this.depop();
    });
            }
        }
        this.petCount++;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by)) {
            flag = this.cd != null && this.cd.fastCheck.exists(230686720);
        } else {
            return false;
        }
        return !flag;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.FlyingSword.__eclids;
    }
}
