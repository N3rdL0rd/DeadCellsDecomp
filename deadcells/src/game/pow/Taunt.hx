// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.StdUtils.ArrayStd;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class Taunt extends Power {
    public static var VOLTEDIVIDER: Float = 4.0;
    public static var SPEEDMULTIPLIER: Float = 1.5;
    public static var TPCHARGE: Float = 0.25;
    public static var CASTSPEEDMULT: Float = 1.5;
    public static var COOLDOWNSPEEDMULT: Float = 2.0;
    public static var DMGMULT: Float = 0.5;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam336):
                        enumParam = enumParam336;
                    case Active(enumParam337):
                        enumParam = enumParam337;
                    case Talisman(enumParam338):
                        enumParam = enumParam338;
                    case BagItem(enumParam339):
                        enumParam = enumParam339;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam340):
                        enumParam = enumParam340;
                    case PreciousLoot(enumParam341):
                        enumParam = enumParam341;
                    case Meta(enumParam342):
                        enumParam = enumParam342;
                    case Perk(enumParam343):
                        enumParam = enumParam343;
                    case Skin(enumParam344):
                        enumParam = enumParam344;
                    case Head(enumParam345):
                        enumParam = enumParam345;
                    case Aspect(enumParam346):
                        enumParam = enumParam346;
                    case BossRushStatueUnlock(enumParam347):
                        enumParam = enumParam347;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        owner2.setAffectS(63, cast(itemData.props.duration, Float));
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam348):
                        enumParam = enumParam348;
                    case Active(enumParam349):
                        enumParam = enumParam349;
                    case Talisman(enumParam350):
                        enumParam = enumParam350;
                    case BagItem(enumParam351):
                        enumParam = enumParam351;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam352):
                        enumParam = enumParam352;
                    case PreciousLoot(enumParam353):
                        enumParam = enumParam353;
                    case Meta(enumParam354):
                        enumParam = enumParam354;
                    case Perk(enumParam355):
                        enumParam = enumParam355;
                    case Skin(enumParam356):
                        enumParam = enumParam356;
                    case Head(enumParam357):
                        enumParam = enumParam357;
                    case Aspect(enumParam358):
                        enumParam = enumParam358;
                    case BossRushStatueUnlock(enumParam359):
                        enumParam = enumParam359;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        pow.Taunt.VOLTEDIVIDER = cast(itemData2.props.speed2, Float);
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam360):
                        enumParam = enumParam360;
                    case Active(enumParam361):
                        enumParam = enumParam361;
                    case Talisman(enumParam362):
                        enumParam = enumParam362;
                    case BagItem(enumParam363):
                        enumParam = enumParam363;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam364):
                        enumParam = enumParam364;
                    case PreciousLoot(enumParam365):
                        enumParam = enumParam365;
                    case Meta(enumParam366):
                        enumParam = enumParam366;
                    case Perk(enumParam367):
                        enumParam = enumParam367;
                    case Skin(enumParam368):
                        enumParam = enumParam368;
                    case Head(enumParam369):
                        enumParam = enumParam369;
                    case Aspect(enumParam370):
                        enumParam = enumParam370;
                    case BossRushStatueUnlock(enumParam371):
                        enumParam = enumParam371;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        pow.Taunt.SPEEDMULTIPLIER = cast(itemData3.props.speed, Float);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam372):
                        enumParam = enumParam372;
                    case Active(enumParam373):
                        enumParam = enumParam373;
                    case Talisman(enumParam374):
                        enumParam = enumParam374;
                    case BagItem(enumParam375):
                        enumParam = enumParam375;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam376):
                        enumParam = enumParam376;
                    case PreciousLoot(enumParam377):
                        enumParam = enumParam377;
                    case Meta(enumParam378):
                        enumParam = enumParam378;
                    case Perk(enumParam379):
                        enumParam = enumParam379;
                    case Skin(enumParam380):
                        enumParam = enumParam380;
                    case Head(enumParam381):
                        enumParam = enumParam381;
                    case Aspect(enumParam382):
                        enumParam = enumParam382;
                    case BossRushStatueUnlock(enumParam383):
                        enumParam = enumParam383;
                }
                item6._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item6._itemData);
        }
        pow.Taunt.TPCHARGE = cast(itemData4.props.duration3, Float);
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam384):
                        enumParam = enumParam384;
                    case Active(enumParam385):
                        enumParam = enumParam385;
                    case Talisman(enumParam386):
                        enumParam = enumParam386;
                    case BagItem(enumParam387):
                        enumParam = enumParam387;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam388):
                        enumParam = enumParam388;
                    case PreciousLoot(enumParam389):
                        enumParam = enumParam389;
                    case Meta(enumParam390):
                        enumParam = enumParam390;
                    case Perk(enumParam391):
                        enumParam = enumParam391;
                    case Skin(enumParam392):
                        enumParam = enumParam392;
                    case Head(enumParam393):
                        enumParam = enumParam393;
                    case Aspect(enumParam394):
                        enumParam = enumParam394;
                    case BossRushStatueUnlock(enumParam395):
                        enumParam = enumParam395;
                }
                item7._itemData = dataItem5.byId.get(enumParam);
            }
            itemData5 = (cast item7._itemData);
        }
        pow.Taunt.CASTSPEEDMULT = cast(itemData5.props.castTime, Float);
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam396):
                        enumParam = enumParam396;
                    case Active(enumParam397):
                        enumParam = enumParam397;
                    case Talisman(enumParam398):
                        enumParam = enumParam398;
                    case BagItem(enumParam399):
                        enumParam = enumParam399;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam400):
                        enumParam = enumParam400;
                    case PreciousLoot(enumParam401):
                        enumParam = enumParam401;
                    case Meta(enumParam402):
                        enumParam = enumParam402;
                    case Perk(enumParam403):
                        enumParam = enumParam403;
                    case Skin(enumParam404):
                        enumParam = enumParam404;
                    case Head(enumParam405):
                        enumParam = enumParam405;
                    case Aspect(enumParam406):
                        enumParam = enumParam406;
                    case BossRushStatueUnlock(enumParam407):
                        enumParam = enumParam407;
                }
                item8._itemData = dataItem6.byId.get(enumParam);
            }
            itemData6 = (cast item8._itemData);
        }
        pow.Taunt.COOLDOWNSPEEDMULT = cast(itemData6.props.cooldown, Float);
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item9.kind;
                switch (kind8) {
                    case Weapon(enumParam408):
                        enumParam = enumParam408;
                    case Active(enumParam409):
                        enumParam = enumParam409;
                    case Talisman(enumParam410):
                        enumParam = enumParam410;
                    case BagItem(enumParam411):
                        enumParam = enumParam411;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam412):
                        enumParam = enumParam412;
                    case PreciousLoot(enumParam413):
                        enumParam = enumParam413;
                    case Meta(enumParam414):
                        enumParam = enumParam414;
                    case Perk(enumParam415):
                        enumParam = enumParam415;
                    case Skin(enumParam416):
                        enumParam = enumParam416;
                    case Head(enumParam417):
                        enumParam = enumParam417;
                    case Aspect(enumParam418):
                        enumParam = enumParam418;
                    case BossRushStatueUnlock(enumParam419):
                        enumParam = enumParam419;
                }
                item9._itemData = dataItem7.byId.get(enumParam);
            }
            itemData7 = (cast item9._itemData);
        }
        pow.Taunt.DMGMULT = cast(itemData7.props.prct, Float);
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(10);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "POW_TAUNT_1 || Taunt pow 1", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "POW_TAUNT_2 || Taunt pow 2", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "POW_TAUNT_3 || Taunt pow 3", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "POW_TAUNT_4 || Taunt pow 4", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "POW_TAUNT_5 || Taunt pow 5", null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = GetText.inlineL113(langT6, "POW_TAUNT_6 || Taunt pow 6", null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = GetText.inlineL113(langT7, "POW_TAUNT_7 || Taunt pow 7", null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = GetText.inlineL113(langT8, "POW_TAUNT_8 || Taunt pow 8", null);
        var langT9: GetText = Lang.t;
        nativeArray[8] = GetText.inlineL113(langT9, "POW_TAUNT_9 || Taunt pow 9", null);
        var langT10: GetText = Lang.t;
        nativeArray[9] = GetText.inlineL113(langT10, "POW_TAUNT_10 || Taunt pow 10", null);
        var taunts: Array<String> = cast hl.types.ArrayObj.alloc(nativeArray);
        var owner3: Entity = this.owner;
        var random: Int = Std.random(taunts.length - 1 + 1);
        var n: Null<Int> = 13369344;
        if (n == null) {
            n = 16777215;
        }
        if (owner3.life > 0 && !owner3.destroyed) {
            owner3.say(taunts[random], null, null, null);
            if (owner3.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = owner3.cd;
                var cd3: tool.Cooldown;
                cd3 = owner3.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = owner3.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                var value: Float;
                cd2._setF(226492416, frames / owner3.cd.baseFps * 0.7 * cd3.baseFps, false);
                owner3.lastSay.hideBg();
                owner3.lastSay.tf.set_textColor(cast(n, Int));
            }
        }
        this.startPrepare();
    }

    public function startPrepare(): Void {
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam145):
                        enumParam = enumParam145;
                    case Active(enumParam146):
                        enumParam = enumParam146;
                    case Talisman(enumParam147):
                        enumParam = enumParam147;
                    case BagItem(enumParam148):
                        enumParam = enumParam148;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam149):
                        enumParam = enumParam149;
                    case PreciousLoot(enumParam150):
                        enumParam = enumParam150;
                    case Meta(enumParam151):
                        enumParam = enumParam151;
                    case Perk(enumParam152):
                        enumParam = enumParam152;
                    case Skin(enumParam153):
                        enumParam = enumParam153;
                    case Head(enumParam154):
                        enumParam = enumParam154;
                    case Aspect(enumParam155):
                        enumParam = enumParam155;
                    case BossRushStatueUnlock(enumParam156):
                        enumParam = enumParam156;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        super.setDurationS(cast(itemData.props.duration, Float) + 0.1);
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam157):
                        enumParam = enumParam157;
                    case Active(enumParam158):
                        enumParam = enumParam158;
                    case Talisman(enumParam159):
                        enumParam = enumParam159;
                    case BagItem(enumParam160):
                        enumParam = enumParam160;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam161):
                        enumParam = enumParam161;
                    case PreciousLoot(enumParam162):
                        enumParam = enumParam162;
                    case Meta(enumParam163):
                        enumParam = enumParam163;
                    case Perk(enumParam164):
                        enumParam = enumParam164;
                    case Skin(enumParam165):
                        enumParam = enumParam165;
                    case Head(enumParam166):
                        enumParam = enumParam166;
                    case Aspect(enumParam167):
                        enumParam = enumParam167;
                    case BossRushStatueUnlock(enumParam168):
                        enumParam = enumParam168;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        owner.lockControlsS(cast(itemData2.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam169):
                        enumParam = enumParam169;
                    case Active(enumParam170):
                        enumParam = enumParam170;
                    case Talisman(enumParam171):
                        enumParam = enumParam171;
                    case BagItem(enumParam172):
                        enumParam = enumParam172;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam173):
                        enumParam = enumParam173;
                    case PreciousLoot(enumParam174):
                        enumParam = enumParam174;
                    case Meta(enumParam175):
                        enumParam = enumParam175;
                    case Perk(enumParam176):
                        enumParam = enumParam176;
                    case Skin(enumParam177):
                        enumParam = enumParam177;
                    case Head(enumParam178):
                        enumParam = enumParam178;
                    case Aspect(enumParam179):
                        enumParam = enumParam179;
                    case BossRushStatueUnlock(enumParam180):
                        enumParam = enumParam180;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        var frames: Float = Math.ffloor(cast(itemData3.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-2017460224);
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
                    cdInst = new tool.Cooldown.ToolCdInst(-2017460224, frames);
                    cd2.fastCheck.set(-2017460224, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item.hasAffix("Grenade")) {
            (cast this.owner : en.Hero).createGrenadeFromAffix(this.item);
        }
        var anims: Array<String> = ["fuckOffFast", "grimace", "spanking", "mockery"];
        (cast this.owner : en.Hero).spr.get_anim().play(ArrayStd.getRandom((cast anims : Array<Dynamic>), null), null, null);
    }

    public function playEffect(): Void {
        for (m in this.getAllTauntedEnnemies()) {
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem;
                item = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam127):
                            enumParam = enumParam127;
                        case Active(enumParam128):
                            enumParam = enumParam128;
                        case Talisman(enumParam129):
                            enumParam = enumParam129;
                        case BagItem(enumParam130):
                            enumParam = enumParam130;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam131):
                            enumParam = enumParam131;
                        case PreciousLoot(enumParam132):
                            enumParam = enumParam132;
                        case Meta(enumParam133):
                            enumParam = enumParam133;
                        case Perk(enumParam134):
                            enumParam = enumParam134;
                        case Skin(enumParam135):
                            enumParam = enumParam135;
                        case Head(enumParam136):
                            enumParam = enumParam136;
                        case Aspect(enumParam137):
                            enumParam = enumParam137;
                        case BossRushStatueUnlock(enumParam138):
                            enumParam = enumParam138;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
            }
            var duration: Float;
            duration = super.getModifiedDuration(cast(itemData.props.duration2, Float));
            m.setAffectS(85, duration);
            m.addAllAffixesFrom(this.item, duration);
            var mCd: tool.Cooldown;
            mCd = m.cd;
            var frames: Float;
            frames = Math.ffloor(duration * m.cd.baseFps * 1000.0) / 1000.0;
            var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
            fastCheck = mCd.fastCheck;
            var get2: tool.Cooldown.ToolCdInst;
            get2 = mCd.fastCheck.get(58720256);
            if (get2 != null && frames < get2.frames && false) {
            } else {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        mCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        mCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(58720256, frames);
                        mCd.fastCheck.set(58720256, cdInst);
                        mCd.cdList.push(cdInst);
                    }
                }
            }
            m.setNemesisTarget(this.owner);
            this.owner._level.fx.eliteWakeUp((m.cx + m.xr) * 24.0, (m.cy + m.yr) * 24.0 - m.hei * 0.5, null, null);
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_flask_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var owner3: en.Hero = (cast this.owner : en.Hero);
        lAudio.playEventAt(loadCache, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, null, null, null);
    }

    public function getAllTauntedEnnemies(): Array<en.Mob> {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
        var troll: Bool = this.item.hasAffix("Troll");
        for (m in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var flag: Bool;
            if (m.life > 0 && !m.destroyed && this.owner.isOpponent(m)) {
                var owner2: Entity;
                owner2 = this.owner;
                var value: Float;
                if (m == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (m == null) {
                        value2 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = owner2.cx;
                        var cx2: Float;
                        cx2 = owner2.cx;
                        var xr2: Float;
                        xr2 = owner2.xr;
                        var value3: Float;
                        value3 = cx2 + owner2.xr;
                        var mCx: Int;
                        mCx = m.cx;
                        var mCx2: Float;
                        mCx2 = m.cx;
                        var mXr: Float;
                        mXr = m.xr;
                        var value4: Float;
                        value4 = value3 - (mCx2 + m.xr);
                        var cy2: Int;
                        cy2 = owner2.cy;
                        var cy3: Float;
                        cy3 = owner2.cy;
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var value5: Float;
                        value5 = cy3 + owner2.yr;
                        var hei2: Float;
                        hei2 = owner2.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * owner2.hei;
                        var mCy: Int;
                        mCy = m.cy;
                        var mCy2: Float;
                        mCy2 = m.cy;
                        var mYr: Float;
                        mYr = m.yr;
                        var value7: Float;
                        value7 = mCy2 + m.yr;
                        var mHei: Float;
                        mHei = m.hei;
                        var value8: Float;
                        value8 = value7 - 0.020833333333333332 * m.hei;
                        value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    value = Math.sqrt(value2);
                }
                var radius: Float;
                if (troll) {
                    var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataAffix = Data.affix;
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataAffix.byId;
                    var get2: Rows.AffixRow;
                    get2 = dataAffix.byId.get("Troll");
                    var props2: Rows.AffixRowProps;
                    props2 = get2.props;
                    radius = cast(get2.props.radius, Float);
                } else {
                    var itemData: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        var item: tool.InventItem;
                        item = this.item;
                        if (item._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind: tool.InventItemKind;
                            kind = item.kind;
                            var enumParam: String;
                            switch (kind) {
                                case Weapon(enumParam798):
                                    enumParam = enumParam798;
                                case Active(enumParam799):
                                    enumParam = enumParam799;
                                case Talisman(enumParam800):
                                    enumParam = enumParam800;
                                case BagItem(enumParam801):
                                    enumParam = enumParam801;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam802):
                                    enumParam = enumParam802;
                                case PreciousLoot(enumParam803):
                                    enumParam = enumParam803;
                                case Meta(enumParam804):
                                    enumParam = enumParam804;
                                case Perk(enumParam805):
                                    enumParam = enumParam805;
                                case Skin(enumParam806):
                                    enumParam = enumParam806;
                                case Head(enumParam807):
                                    enumParam = enumParam807;
                                case Aspect(enumParam808):
                                    enumParam = enumParam808;
                                case BossRushStatueUnlock(enumParam809):
                                    enumParam = enumParam809;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem.byId;
                            item._itemData = dataItem.byId.get(enumParam);
                        }
                        itemData = (cast item._itemData);
                    }
                    var props3: Rows.ItemRowProps;
                    props3 = itemData.props;
                    radius = cast(itemData.props.range, Float);
                }
                flag = value < radius;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var owner3: Entity;
                owner3 = this.owner;
                var dir: Int;
                if (m == null) {
                    dir = owner3.dir;
                } else {
                    var cx4: Int;
                    cx4 = owner3.cx;
                    var cx5: Float;
                    cx5 = owner3.cx;
                    var xr3: Float;
                    xr3 = owner3.xr;
                    var value9: Float;
                    value9 = cx5 + owner3.xr;
                    var mCx3: Int;
                    mCx3 = m.cx;
                    var mCx4: Float;
                    mCx4 = m.cx;
                    var mXr2: Float;
                    mXr2 = m.xr;
                    if ((mCx4 + m.xr) * 24.0 < value9 * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                flag2 = dir == this.owner.dir || troll;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2 && m.canBeDetected()) {
                var owner4: Entity;
                owner4 = this.owner;
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var mCx5: Int;
                mCx5 = m.cx;
                var mCx6: Float;
                mCx6 = m.cx;
                var mXr3: Float;
                mXr3 = m.xr;
                var value10: Float;
                value10 = (mCx6 + m.xr) * 24.0;
                var x2: Float;
                x2 = viewport.x;
                var value11: Float;
                value11 = value10 - viewport.x;
                var value12: Float;
                value12 = (value11 < 0.0 ? -value11 : value11);
                var wid5: Int;
                wid5 = viewport.wid;
                if (viewport.wid >> 1 >= value12) {
                    var mCy3: Int;
                    mCy3 = m.cy;
                    var mCy4: Float;
                    mCy4 = m.cy;
                    var mYr2: Float;
                    mYr2 = m.yr;
                    var value13: Float;
                    value13 = (mCy4 + m.yr) * 24.0;
                    var mHei2: Float;
                    mHei2 = m.hei;
                    var value14: Float;
                    value14 = value13 - m.hei * 0.5;
                    var y2: Float;
                    y2 = viewport.y;
                    var value15: Float;
                    value15 = value14 - viewport.y;
                    var value16: Float;
                    value16 = (value15 < 0.0 ? -value15 : value15);
                    var hei3: Int;
                    hei3 = viewport.hei;
                    flag3 = value16 <= viewport.hei >> 1;
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var owner5: Entity;
                owner5 = this.owner;
                var flag5: Bool;
                if (!Std.is(m, en.inter.Door) && !Std.is(m, en.active.EtheralDoorSocle)) {
                    flag5 = false;
                } else {
                    var levelMap: LevelMap = (owner5._level == null ? null : owner5._level.map);
                    var mCx7: Int;
                    mCx7 = m.cx;
                    var mCy5: Int;
                    mCy5 = m.cy;
                    if (mCx7 >= 0 && mCx7 < levelMap.wid && mCy5 >= 0 && mCy5 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag5 = levelMap.collisions[mCx7 + mCy5 * levelMap.wid] & 1 != 0;
                    } else {
                        flag5 = true;
                    }
                }
                if (flag5) {
                    var mCx8: Int;
                    mCx8 = m.cx;
                    var n: Int;
                    n = m.cx - 1;
                    var mCy6: Int;
                    mCy6 = m.cy;
                    flag4 = owner5.sightCheckCase(n, m.cy, (null : Null<Int>)) || owner5.sightCheckCase(m.cx + 1, m.cy, (null : Null<Int>));
                } else {
                    var cx6: Int;
                    cx6 = owner5.cx;
                    var cx7: Float;
                    cx7 = owner5.cx;
                    var xr4: Float;
                    xr4 = owner5.xr;
                    var n2: Int;
                    n2 = Std.int((cx7 + owner5.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner5.cy;
                    var cy5: Float;
                    cy5 = owner5.cy;
                    var yr3: Float;
                    yr3 = owner5.yr;
                    var value17: Float;
                    value17 = (cy5 + owner5.yr) * 24.0;
                    var hei4: Float;
                    hei4 = owner5.hei;
                    var n3: Int;
                    n3 = Std.int((value17 - owner5.hei * 0.5) / 24.0);
                    var mCx9: Int;
                    mCx9 = m.cx;
                    var mCx10: Float;
                    mCx10 = m.cx;
                    var mXr4: Float;
                    mXr4 = m.xr;
                    var n4: Int;
                    n4 = Std.int((mCx10 + m.xr) * 24.0 / 24.0);
                    var mCy7: Int;
                    mCy7 = m.cy;
                    var mCy8: Float;
                    mCy8 = m.cy;
                    var mYr3: Float;
                    mYr3 = m.yr;
                    var value18: Float;
                    value18 = (mCy8 + m.yr) * 24.0;
                    var mHei3: Float;
                    mHei3 = m.hei;
                    var n5: Int;
                    n5 = Std.int((value18 - m.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var levelMap2: LevelMap = (owner5._level == null ? null : owner5._level.map);
                        var levelMap3: LevelMap;
                        var flag6: Bool;
                        if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                            var flag7: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag7 = levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag7 = true;
                            }
                            if (flag7) {
                                var wid6: Int;
                                wid6 = levelMap2.wid;
                                if (levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (owner5._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = owner5._level.map;
                                        }
                                        if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                                flag6 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag6 = true;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = true;
                                }
                            } else {
                                flag6 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (owner5._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner5._level.map;
                                }
                                if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        flag6 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        }
                        var flag8: Bool;
                        if (!flag6) {
                            var levelMap4: LevelMap = (owner5._level == null ? null : owner5._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid7: Int;
                            wid7 = levelMap4.wid;
                            var n10: Int;
                            n10 = n2 + n3 * levelMap4.wid;
                            if (n10 >= levelMap4.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast levelMap4.fastSpots;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n10];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag9: Bool;
                        if (flag8) {
                            var levelMap5: LevelMap = (owner5._level == null ? null : owner5._level.map);
                            var levelMap6: LevelMap;
                            var flag10: Bool;
                            if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                var flag11: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    flag11 = levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag11 = true;
                                }
                                if (flag11) {
                                    var wid9: Int;
                                    wid9 = levelMap5.wid;
                                    if (levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = owner5._level.map;
                                            }
                                            if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                                    flag10 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner5._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner5._level.map;
                                    }
                                    if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            flag10 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            }
                            var flag12: Bool;
                            if (!flag10) {
                                var levelMap7: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid10: Int;
                                wid10 = levelMap7.wid;
                                var n11: Int;
                                n11 = n4 + n5 * levelMap7.wid;
                                if (n11 >= levelMap7.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n11];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            flag9 = !flag12;
                        } else {
                            flag9 = true;
                        }
                        if (flag9) {
                            flag4 = false;
                        } else {
                            var n12: Int;
                            n12 = n5 - n3;
                            var n13: Int;
                            n13 = n4 - n2;
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var flag13: Bool;
                            flag13 = n14 > n15;
                            if (flag13) {
                                n6 = n3;
                                n7 = n2;
                                n8 = n5;
                                n9 = n4;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            var n21: Int = (n19 < 0 ? -n19 : n19);
                            n20 = Math.floor(n21);
                            var n22: Int;
                            n22 = Math.floor(n18 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag14: Bool;
                            flag14 = true;
                            if (flag13) {
                                var n25: Int;
                                n25 = n8 + 1;
                                for (i in n6...n25) {
                                    var levelMap8: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                    var levelMap9: LevelMap;
                                    var flag15: Bool;
                                    if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag16: Bool;
                                        if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag16 = levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag16 = true;
                                        }
                                        if (flag16) {
                                            var wid11: Int;
                                            wid11 = levelMap8.wid;
                                            if (levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner5._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = owner5._level.map;
                                                    }
                                                    if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n23, i + 1)) {
                                                            flag15 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag15 = true;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = owner5._level.map;
                                            }
                                            if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    flag15 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag15 = true;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    }
                                    var flag17: Bool;
                                    if (!flag15) {
                                        var levelMap10: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid12: Int;
                                        wid12 = levelMap10.wid;
                                        var n26: Int;
                                        n26 = n23 + i * levelMap10.wid;
                                        if (n26 >= levelMap10.fastSpots.length) {
                                            flag17 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n26];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag17 = true; } else { flag17 = false; }
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        flag14 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n22 - n20;
                                    n22 = n27;
                                    if (n27 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            } else {
                                var n28: Int;
                                n28 = n8 + 1;
                                for (i2 in n6...n28) {
                                    var levelMap11: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                    var levelMap12: LevelMap;
                                    var flag18: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                        var flag19: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            flag19 = levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag19 = true;
                                        }
                                        if (flag19) {
                                            var wid14: Int;
                                            wid14 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner5._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = owner5._level.map;
                                                    }
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n23 + 1)) {
                                                            flag18 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag18 = true;
                                                        }
                                                    } else {
                                                        flag18 = false;
                                                    }
                                                } else {
                                                    flag18 = false;
                                                }
                                            } else {
                                                flag18 = true;
                                            }
                                        } else {
                                            flag18 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = owner5._level.map;
                                            }
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    flag18 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag18 = true;
                                                }
                                            } else {
                                                flag18 = false;
                                            }
                                        } else {
                                            flag18 = false;
                                        }
                                    }
                                    var flag20: Bool;
                                    if (!flag18) {
                                        var levelMap13: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid15: Int;
                                        wid15 = levelMap13.wid;
                                        var n29: Int;
                                        n29 = i2 + n23 * levelMap13.wid;
                                        if (n29 >= levelMap13.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n29];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        flag14 = false;
                                        break;
                                    }
                                    var n30: Int;
                                    n30 = n22 - n20;
                                    n22 = n30;
                                    if (n30 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            }
                            flag4 = flag14;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner5.isPositionEmptyWithoutOneWay : owner5.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5)) {
                            var n35: Int;
                            n35 = n5 - n3;
                            var n36: Int;
                            n36 = n4 - n2;
                            var n37: Int;
                            n37 = (n35 < 0 ? -n35 : n35);
                            var n38: Int;
                            n38 = (n36 < 0 ? -n36 : n36);
                            var flag21: Bool;
                            flag21 = n37 > n38;
                            if (flag21) {
                                n31 = n3;
                                n32 = n2;
                                n33 = n5;
                                n34 = n4;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var n41: Int;
                            n41 = n33 - n31;
                            var n42: Int;
                            n42 = n34 - n32;
                            var n43: Int;
                            var n44: Int = (n42 < 0 ? -n42 : n42);
                            n43 = Math.floor(n44);
                            var n45: Int;
                            n45 = Math.floor(n41 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag22: Bool;
                            flag22 = true;
                            if (flag21) {
                                var n48: Int;
                                n48 = n33 + 1;
                                for (i3 in n31...n48) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag22 = false;
                                        break;
                                    }
                                    var n49: Int;
                                    n49 = n45 - n43;
                                    n45 = n49;
                                    if (n49 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            } else {
                                var n50: Int;
                                n50 = n33 + 1;
                                for (i4 in n31...n50) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag22 = false;
                                        break;
                                    }
                                    var n51: Int;
                                    n51 = n45 - n43;
                                    n45 = n51;
                                    if (n51 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            }
                            flag4 = flag22;
                        } else {
                            flag4 = false;
                        }
                    }
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                mobs.push(m);
            }
        }
        return mobs;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare") {
            this.playEffect();
        }
    }
}
