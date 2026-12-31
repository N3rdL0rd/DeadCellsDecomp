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
import libs.heaps.slib.SpriteLib;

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
        var itemData: Rows.ItemRow2;
        var item4: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsFrict: Null<Float> = itemData.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("atkLock", 0.5 * this.cd.baseFps, false);
        if (!this.item.hasAffix("DurabilityUp")) {
            if (this._baseInfCache == null) {
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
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
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var buffedInfCache: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var item7: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        var item8: tool.InventItem;
        var itemData5: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/FlyingSword.atlas");
        var dpRoomMainBack: Int = Const.DP_ROOM_MAIN_BACK;
        var enumParam: String = "atlas/FlyingSword0_n.png";
        super.initSprite(lib, "idle", 0.5, 0.5, dpRoomMainBack, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.FlyingSword0_n));
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        if (!this.aiLocked()) {
            return this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0) || this.isImpatient();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> this.target == null);
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsColor: Null<Int> = itemData.props.color;
        if (this._baseInfCache == null) {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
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
                itemData3 = (cast item5.getItemData());
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            var commonProps2: Rows.ItemRowCommonProps = itemData3.commonProps;
            var item6: Rows.ItemRow2 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
            if (item6 == null) {
                if (this._baseInfCache == null) {
                    item7 = this.item;
                    itemData4 = (cast item7.getItemData());
                    this._baseInfCache = itemData4;
                    buffedInfCache = itemData4;
                } else {
                    buffedInfCache = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item8 = this.item;
                    itemData5 = (cast item8.getItemData());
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
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword8);
        this.speechSfxDeck.shuffle();
    }

    public function initSayDeck(): Void {
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT.get("I hope you have food for me. || Flying sword voiceline: When invoked.",null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2.get("*yawn* ... Why did you wake me up for? || Flying sword voiceline: When invoked.",null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3.get("We're fighting? Who? Ah, doesn't matter! || Flying sword voiceline: When invoked.",null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4.get("Où tu étais ? Et avec qui ? || Flying sword voiceline: When invoked.",null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5.get("I missed you so much. || Flying sword voiceline: When invoked.",null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6.get("I’m not letting you out of my sight ever again. || Flying sword voiceline: When invoked.",null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7.get("It’s just me and you from now on. || Flying sword voiceline: When invoked.",null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8.get("It’s so much better when we’re together. || Flying sword voiceline: When invoked.",null);
        this.appearDeck = cast hl.types.ArrayObj.alloc(nativeArray);
        var nativeArray2: hl.NativeArray<String> = new hl.NativeArray<String>(1);
        var langT9: GetText = Lang.t;
        nativeArray2[0] = langT9.get("DLC3 Jealous FlyingSword just killed a pet : Is there something wrong ?",null);
        this.killedPetDeck = cast hl.types.ArrayObj.alloc(nativeArray2);
        var nativeArray3: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT10: GetText = Lang.t;
        nativeArray3[0] = langT10.get("I feel like the island changed a bit... No, I must be imagining things. || Flying sword voiceline: Small talk.",null);
        var langT11: GetText = Lang.t;
        nativeArray3[1] = langT11.get("The last monster was kinda spicy... || Flying sword voiceline: Small talk.",null);
        var langT12: GetText = Lang.t;
        nativeArray3[2] = langT12.get("At least the landscape is pretty. || Flying sword voiceline: Small talk.",null);
        var langT13: GetText = Lang.t;
        nativeArray3[3] = langT13.get("I'm glad I don't have a sense of smell. || Flying sword voiceline: Small talk.",null);
        this.smallTalkDeck = cast hl.types.ArrayObj.alloc(nativeArray3);
        var nativeArray4: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT14: GetText = Lang.t;
        nativeArray4[0] = langT14.get("Come on, hit something! || Flying sword voiceline: Will soon disappeared because it's bored.",null);
        var langT15: GetText = Lang.t;
        nativeArray4[1] = langT15.get("I'm boooored... || Flying sword voiceline: Will soon disappeared because it's bored.",null);
        var langT16: GetText = Lang.t;
        nativeArray4[2] = langT16.get("Give me monsters!!! || Flying sword voiceline: Will soon disappeared because it's bored.",null);
        var langT17: GetText = Lang.t;
        nativeArray4[3] = langT17.get("Where's the fight ? || Flying sword voiceline: Will soon disappeared because it's bored.",null);
        this.impatientDeck = cast hl.types.ArrayObj.alloc(nativeArray4);
        var nativeArray5: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT18: GetText = Lang.t;
        nativeArray5[0] = langT18.get("You never use me anyway! I'm off. || Flying sword voiceline: When disappearing.",null);
        var langT19: GetText = Lang.t;
        nativeArray5[1] = langT19.get("You're boring, ciao! || Flying sword voiceline: When disappearing.",null);
        var langT20: GetText = Lang.t;
        nativeArray5[2] = langT20.get("Wake me up when there's some action. || Flying sword voiceline: When disappearing.",null);
        var langT21: GetText = Lang.t;
        nativeArray5[3] = langT21.get("You’re always busy! || Flying sword voiceline: When disappearing.",null);
        var langT22: GetText = Lang.t;
        nativeArray5[4] = langT22.get("Pourquoi on ne peut pas tuer ensemble !? || Flying sword voiceline: When disappearing.",null);
        var langT23: GetText = Lang.t;
        nativeArray5[5] = langT23.get("On ne massacre plus comme avant... || Flying sword voiceline: When disappearing.",null);
        this.disappearDeck = cast hl.types.ArrayObj.alloc(nativeArray5);
        var nativeArray6: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT24: GetText = Lang.t;
        nativeArray6[0] = langT24.get("Yes! Let's kill them! || Flying sword voiceline: When grabbed by the Hero.",null);
        var langT25: GetText = Lang.t;
        nativeArray6[1] = langT25.get("Come on! Kill them! || Flying sword voiceline: When grabbed by the Hero.",null);
        var langT26: GetText = Lang.t;
        nativeArray6[2] = langT26.get("Nobody handles me like you do. || Flying sword voiceline: When grabbed by the Hero.",null);
        this.grabDeck = cast hl.types.ArrayObj.alloc(nativeArray6);
        var nativeArray7: hl.NativeArray<String> = new hl.NativeArray<String>(1);
        var langT27: GetText = Lang.t;
        nativeArray7[0] = langT27.get("Let's go hunt some more! || Flying sword voiceline: When released by the Hero.",null);
        this.releaseDeck = cast hl.types.ArrayObj.alloc(nativeArray7);
        var nativeArray8: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT28: GetText = Lang.t;
        nativeArray8[0] = langT28.get("I'm preparing this one! || Flying sword voiceline: When attacking an unmarked target.",null);
        var langT29: GetText = Lang.t;
        nativeArray8[1] = langT29.get("Hey oh~ hey oh~ ! || Flying sword voiceline: When attacking an unmarked target.",null);
        var langT30: GetText = Lang.t;
        nativeArray8[2] = langT30.get("Tayauuh! || Flying sword voiceline: When attacking an unmarked target.",null);
        this.attackUnmarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray8);
        var nativeArray9: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT31: GetText = Lang.t;
        nativeArray9[0] = langT31.get("Your blood is mine! || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).",null);
        var langT32: GetText = Lang.t;
        nativeArray9[1] = langT32.get("Yummi! || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).",null);
        var langT33: GetText = Lang.t;
        nativeArray9[2] = langT33.get("Feels good, doesn't it? || Flying sword voiceline: When attacking marked target (consuming the mark and hitting a crit).",null);
        this.attackConsumeDeck = cast hl.types.ArrayObj.alloc(nativeArray9);
        var nativeArray10: hl.NativeArray<String> = new hl.NativeArray<String>(2);
        var langT34: GetText = Lang.t;
        nativeArray10[0] = langT34.get("This one is ready, let's kill it! || Flying sword voiceline: When a target has max number of marks.",null);
        var langT35: GetText = Lang.t;
        nativeArray10[1] = langT35.get("Consume the marks! || Flying sword voiceline: When a target has max number of marks.",null);
        this.attackFullMarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray10);
        var nativeArray11: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT36: GetText = Lang.t;
        nativeArray11[0] = langT36.get("Yes! || Flying sword voiceline: When the Hero consumes a mark.",null);
        var langT37: GetText = Lang.t;
        nativeArray11[1] = langT37.get("Hit them! || Flying sword voiceline: When the Hero consumes a mark.",null);
        var langT38: GetText = Lang.t;
        nativeArray11[2] = langT38.get("More! || Flying sword voiceline: When the Hero consumes a mark.",null);
        var langT39: GetText = Lang.t;
        nativeArray11[3] = langT39.get("Ahaha! || Flying sword voiceline: When the Hero consumes a mark.",null);
        this.parentHitMarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray11);
        var nativeArray12: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT40: GetText = Lang.t;
        nativeArray12[0] = langT40.get("Focus on the marked ones! || Flying sword voiceline: When the Hero hit an unmarked target.",null);
        var langT41: GetText = Lang.t;
        nativeArray12[1] = langT41.get("I didn't mark this one! || Flying sword voiceline: When the Hero hit an unmarked target.",null);
        var langT42: GetText = Lang.t;
        nativeArray12[2] = langT42.get("Wrong target! || Flying sword voiceline: When the Hero hit an unmarked target.",null);
        var langT43: GetText = Lang.t;
        nativeArray12[3] = langT43.get("Lemme mark them first! || Flying sword voiceline: When the Hero hit an unmarked target.",null);
        this.parentHitNoMarkedDeck = cast hl.types.ArrayObj.alloc(nativeArray12);
        var nativeArray13: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT44: GetText = Lang.t;
        nativeArray13[0] = langT44.get("Let me at it! || Flying sword voiceline: When the Hero has fully marked a target.",null);
        var langT45: GetText = Lang.t;
        nativeArray13[1] = langT45.get("I wanna eat it! || Flying sword voiceline: When the Hero has fully marked a target.",null);
        var langT46: GetText = Lang.t;
        nativeArray13[2] = langT46.get("Release me now! || Flying sword voiceline: When the Hero has fully marked a target.",null);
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
        var cd2: tool.Cooldown;
        super.init();
        this.initAreas();
        this.initSayDeck();
        this.initReplacedWeapon();
        this.attackList = ([] : Array<OldSkill>);
        this.currentAttackId = -1;
        this.nextAttackId = -1;
        this.weaponInfos = Cdb.getWeapon(this.item.getKindId());
        var i: Int = 0;
        for (skillInfo in this.weaponInfos.strikeChain) {
            this.initSkill(skillInfo, i);
            i++;
        }
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_sword_pop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
        this.move = new tool.mv.MvFly(this);
        this.move.onTargetReached = this.onMoveTargetReached;
        this.onMoveTargetReached();
        var petKiller: Bool = false;
        if (this._level.map.infos.group == 1) {
            for (pet in (cast this._level.entitiesByClass.get(38538) : Array<Entity>)) {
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
                    cd2.setF("petDie", 0.5 * this.cd.baseFps, false);
                }
                break;
            }
        }
        if (petKiller == false) {
            this.swordSay(this.appearDeck);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("noTalking", 10.0 * this.cd.baseFps, false);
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
            var cellX: Float = this.cx + this.xr;
            dir = ((target2.cx + target2.xr) * 24.0 < cellX * 24.0 ? -1 : 1);
        }
        var dir4: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir4) {
            this.onDirChange(dir4);
        }
        @:bypassAccessor this.dir = dir4;
        return;
    };
        attack.dynOnCharging = function(t: Float): Void {
            var itemData: Rows.ItemRow2;
            var itemData2: Rows.ItemRow2;
            if (this.target == null) {
                attack.interrupt();
                return;
            }
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var target3: Entity = this.target;
            var targetCellX: Float = target3.cx + target3.xr;
            var dir2: Int = this.dir;
            if (this._baseInfCache == null) {
                var item3: tool.InventItem = this.item;
                item3.getItemData();
                var this2: en.pet.FlyingSword = this;
                itemData = (cast item3._itemData);
                this2._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var newX2: Array<Float> = newX;
            newX2[0] = xPx + (targetCellX * 24.0 + dir2 * cast(itemData.props.offsetX, Float) * 24.0 - xPx) * t;
            var yPx: Float = (this.cy + this.yr) * 24.0;
            var target2: Entity = this.target;
            var targetCenterY: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var dir3: Int = this.dir;
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
                item4.getItemData();
                var this3: en.pet.FlyingSword = this;
                itemData2 = (cast item4._itemData);
                this3._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            var newY2: Array<Float> = newY;
            newY2[0] = yPx + (targetCenterY + dir3 * cast(itemData2.props.offsetY, Float) * 24.0 - yPx) * t;
            this.setPosPixel(newX[0], newY[0]);
        };
        attack.dynOnExecute = function(t: Float): Void {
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
        (cast this.parent : en.Hero).onInvisibilityBreakingAction();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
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
            var e = e.next();
            var touched = false;
            for (area in areas) {
                if (!touched) {
                    if (e.life <= 0 || e.destroyed) {
                    touched = false;
                } else {
                        if (e.useRectHitbox) {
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
                                if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var64 = area.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity;
                                        rpHit0Relativeto3 = area.relativeTo;
                                        rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var22 = rpHit0Var64 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                    rpHit0Var26 = rpHit0Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                    touched = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var241 = area.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity;
                                        rpHit0Relativeto9 = area.relativeTo;
                                        rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var266 = rpHit0Var241 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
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
                                    rpHit0Var321 = rpHit0Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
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
                                    touched = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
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
                                rpHit0Var438 = (e.cx + e.xr) * 24.0;
                                var rpHit0Var448: Float;
                                rpHit0Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                                touched = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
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
                                if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - e.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (area.relativeTo == null) {
                                        rpHit0Var506 = area.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity;
                                        rpHit0Relativeto18 = area.relativeTo;
                                        rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit0Var534 = (e.cx + e.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + e.radius * 0.75;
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
                                    rpHit0Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - e.radius * 0.75;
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
                                    touched = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + e.radius * 0.75;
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
            atk.setTag(2, e.affects[127].length > 0);
            if (this._baseInfCache == null) {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item4.kind;
                    var kindId: String;
                    switch (kind3) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                    item4._itemData = byId2.get(kindId);
                }
                itemData2 = (cast item4._itemData);
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            atk.critMul = cast(itemData2.props.bonus, Float);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                if (this._baseInfCache == null) {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
                        var kindId: String;
                        switch (kind4) {
                            case Weapon(id):
                                kindId = id;
                            case Active(id):
                                kindId = id;
                            case Talisman(id):
                                kindId = id;
                            case BagItem(id):
                                kindId = id;
                            case __D_Passive:
                                kindId = null;
                            case Consumable(id):
                                kindId = id;
                            case PreciousLoot(id):
                                kindId = id;
                            case Meta(id):
                                kindId = id;
                            case Perk(id):
                                kindId = id;
                            case Skin(id):
                                kindId = id;
                            case Head(id):
                                kindId = id;
                            case Aspect(id):
                                kindId = id;
                            case BossRushStatueUnlock(id):
                                kindId = id;
                        }
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item5._itemData = byId3.get(kindId);
                    }
                    itemData3 = (cast item5._itemData);
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                e.bump(cast(itemData3.props.bump, Float) * this.dir, 0.0, null);
                var level2: pr.Level = this._level;
                level2.fx.bloodHit(atk, e);
                var hasTag: Bool = atk.hasTag(2);
                if (hasTag) {
                    affectInfoToRemove = e.getShortestAffect(127, null);
                    if (affectInfoToRemove != null) {
                        e.removeAffects(affectInfoToRemove);
                    }
                    if (!this.item.hasAffix("DurabilityUp")) {
                        if (this._baseInfCache == null) {
                            var item7: tool.InventItem = this.item;
                            if (item7._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = item7.kind;
                                var kindId: String;
                                switch (kind5) {
                                    case Weapon(id):
                                        kindId = id;
                                    case Active(id):
                                        kindId = id;
                                    case Talisman(id):
                                        kindId = id;
                                    case BagItem(id):
                                        kindId = id;
                                    case __D_Passive:
                                        kindId = null;
                                    case Consumable(id):
                                        kindId = id;
                                    case PreciousLoot(id):
                                        kindId = id;
                                    case Meta(id):
                                        kindId = id;
                                    case Perk(id):
                                        kindId = id;
                                    case Skin(id):
                                        kindId = id;
                                    case Head(id):
                                        kindId = id;
                                    case Aspect(id):
                                        kindId = id;
                                    case BossRushStatueUnlock(id):
                                        kindId = id;
                                }
                                var byId4: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                                item7._itemData = byId4.get(kindId);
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
                var countAffect: Int = e.countAffect(126);
                if (this._baseInfCache == null) {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind6: tool.InventItemKind = item8.kind;
                        var kindId: String;
                        switch (kind6) {
                            case Weapon(id):
                                kindId = id;
                            case Active(id):
                                kindId = id;
                            case Talisman(id):
                                kindId = id;
                            case BagItem(id):
                                kindId = id;
                            case __D_Passive:
                                kindId = null;
                            case Consumable(id):
                                kindId = id;
                            case PreciousLoot(id):
                                kindId = id;
                            case Meta(id):
                                kindId = id;
                            case Perk(id):
                                kindId = id;
                            case Skin(id):
                                kindId = id;
                            case Head(id):
                                kindId = id;
                            case Aspect(id):
                                kindId = id;
                            case BossRushStatueUnlock(id):
                                kindId = id;
                        }
                        var byId5: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                        item8._itemData = byId5.get(kindId);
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
                            var kindId: String;
                            switch (kind7) {
                                case Weapon(id):
                                    kindId = id;
                                case Active(id):
                                    kindId = id;
                                case Talisman(id):
                                    kindId = id;
                                case BagItem(id):
                                    kindId = id;
                                case __D_Passive:
                                    kindId = null;
                                case Consumable(id):
                                    kindId = id;
                                case PreciousLoot(id):
                                    kindId = id;
                                case Meta(id):
                                    kindId = id;
                                case Perk(id):
                                    kindId = id;
                                case Skin(id):
                                    kindId = id;
                                case Head(id):
                                    kindId = id;
                                case Aspect(id):
                                    kindId = id;
                                case BossRushStatueUnlock(id):
                                    kindId = id;
                            }
                            var byId6: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                            item9._itemData = byId6.get(kindId);
                        }
                        itemData6 = (cast item9._itemData);
                        this._baseInfCache = itemData6;
                    } else {
                        itemData6 = this._baseInfCache;
                    }
                    e.setAffectS(126, cast(itemData6.props.duration, Float), 0.0, null);
                }
                var cd2 = this.cd;
            var rpCD = this.cd;
                cd2.setF("punchlineCD", (1.0 + Math.random()) * rpCD.baseFps, false);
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
                var e: Entity = entity;
                var touched = false;
                for (area in areas) {
                    var flag2: Bool;
                    if (e.life <= 0 || e.destroyed) {
                    flag2 = false;
                } else {
                        if (e.useRectHitbox) {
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
                                if (rpHit1Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var64 = area.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = area.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                    rpHit1Var26 = rpHit1Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                    flag2 = rpHit1Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                if (rpHit1Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var241 = area.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = area.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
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
                                    rpHit1Var321 = rpHit1Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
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
                                    flag2 = rpHit1Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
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
                                rpHit1Var438 = (e.cx + e.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                                flag2 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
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
                                if ((e.cx + e.xr) * 24.0 >= rpHit1Var476 - area.widPx * 0.5 - e.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var506 = area.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = area.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (e.cx + e.xr) * 24.0 < rpHit1Var506 + area.widPx * 0.5 + e.radius * 0.75;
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
                                    rpHit1Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit1Var537 - area.heiPx * 0.5 - e.radius * 0.75;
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
                                    flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit1Var595 + area.heiPx * 0.5 + e.radius * 0.75;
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
        if (this.cd != null && this.cd.has("buffed")) {
            return (cast this.parent : en.Hero).get_globalUiX();
        }
        return super.get_globalUiX();
    }

    public override function get_globalUiY(): Float {
        if (this.cd != null && this.cd.has("buffed")) {
            return (cast this.parent : en.Hero).get_globalUiY() - 24.0 * this._level.scroller.scaleY;
        }
        return super.get_globalUiY();
    }

    public function onMoveTargetReached(): Void {
        if (this.cd != null && this.cd.has("buffed")) {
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
            cd2.unset("noCombatCD");
        }
    }

    public function setDepopTimer(time: Float): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(time * this.cd.baseFps * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("noCombatCD"));
            if (toolCdInst == null || !(frames < toolCdInst.frames)) {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd2.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd2.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(1268776960, frames);
                        cd2.fastCheck.set(cd2.key("noCombatCD"), cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function getRemainingTime(): Float {
        var frames: Float;
        if (this.cd != null) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("noCombatCD"));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
            }
        } else {
            return 0.0;
        }
        return frames / this.cd.baseFps;
    }

    public function isImpatient(): Bool {
        var item3: tool.InventItem;
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var item4: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var flag2: Bool;
        var remainingTime: Float;
        var item5: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        if (!this.item.hasAffix("DurabilityUp")) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                itemData = (cast item3.getItemData());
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
                itemData2 = (cast item4.getItemData());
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
                itemData3 = (cast item5.getItemData());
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
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var item4: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var flag2: Bool;
        var item5: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        if (crit) {
            if (this._baseInfCache == null) {
                item3 = this.item;
                itemData = (cast item3.getItemData());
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
                itemData2 = (cast item4.getItemData());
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
                itemData3 = (cast item5.getItemData());
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            this.savedDepopCd = cast(itemData3.props.duration2, Float);
        }
    }

    public function swordSay(textDeck: Array<String>, textColor: Int = 16723744, bgColor: Int = 1118481, forced: Bool = false): Void {
        if (this.cd == null || this.cd.has("noTalking") && !forced) {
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
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(cast(textColor2, Int));
            }
        }
        this.lastSay.forceSfxPlay = true;
        this.lastSay.speechVolume = 0.5;
        this.cd.setS("punchlineCD", (5.0 + Math.random() * 5.0), false);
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
                if (this.cd == null || !this.cd.has("buffed")) {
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
                    this.cd.setS("despawnCD", 1.5, false);
                    this.cd.setS("aiLocked", 1.5, false);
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
                            loadCache = hxd.Res.sfx.enm.enm_zmb_die;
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
                                        var absDiff: Float;
                                        if (cat.get_pf() == null) {
                                            absDiff = 0.0;
                                        } else {
                                            var catCellX: Float;
                                            catCellX = cat.cx + cat.xr;
                                            var left: Int;
                                            if (n == -1) {
                                                left = cat.get_pf().left;
                                            } else {
                                                var pf: Platform;
                                                pf = cat.get_pf();
                                                left = pf.left + pf.wid - 1 + 1;
                                            }
                                            var diff: Float;
                                            diff = catCellX - left;
                                            absDiff = (diff < 0.0 ? -diff : diff);
                                        }
                                        if (value2 < absDiff) {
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
        var kindId: String;
        var itemData: Rows.ItemRow2;
        var item4: en.Mob;
        var flag: Bool;
        var item7: en.Mob;
        var life: Int;
        var item9: en.Mob;
        var parent2: Entity;
        var distSq: Float;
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
        var item11: en.Mob;
        var parent3: Entity;
        var tr0_var361_2: Bool;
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
        var byId: haxe.ds.StringMap<Dynamic>;
        var itemData2: Rows.ItemRow2;
        var props: Rows.ItemRowProps;
        var propsLimit: Int;
        var x2: Float;
        var value13: Float;
        var value14: Float;
        var wid15: Int;
        var y2: Float;
        var diff: Float;
        var absDiff: Float;
        var hei7: Int;
        var flag26: Bool;
        var item16: en.Mob;
        var item17: Dynamic;
        var item18: Dynamic;
        super.initTarget();
        if (this._baseInfCache == null) {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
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
                distSq = 99999.0;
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
                distSq = value3 * value3 + (value5 - value7) * (value5 - value7);
            }
            return distSq > cast(range, Float) * cast(range, Float);
        });
        dh.remove(function(item11) {
            parent3 = this.parent;
            var levelMap: level.LevelMap;
            var levelMap2: level.LevelMap;
            var levelMap3: level.LevelMap;
            var levelMap4: level.LevelMap;
            var fastSpot: level.LevelTypes.SpotFlags;
            var levelMap5: level.LevelMap;
            var levelMap6: level.LevelMap;
            var levelMap7: level.LevelMap;
            var fastSpot2: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var levelMap8: level.LevelMap;
            var levelMap9: level.LevelMap;
            var levelMap10: level.LevelMap;
            var fastSpot3: level.LevelTypes.SpotFlags;
            var levelMap11: level.LevelMap;
            var levelMap12: level.LevelMap;
            var levelMap13: level.LevelMap;
            var fastSpot4: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;

            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = parent3;
            var hasColl: Bool;
            if (Std.is(item11, en.inter.Door) || Std.is(item11, en.active.EtheralDoorSocle)) {
                if (parent3._level == null) {
                    levelMap = null;
                } else {
                    levelMap = parent3._level.map;
                }
                var tr0_eCx: Int = item11.cx;
                var tr0_eCy: Int = item11.cy;
                hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                tr0_var361_2 = parent3.sightCheckCase(item11.cx - 1, item11.cy, (null : Null<Int>)) || parent3.sightCheckCase(item11.cx + 1, item11.cy, (null : Null<Int>));
            } else {
                var parentCx: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
                var parentCenterCy: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
                var targetCx: Int = Std.int((item11.cx + item11.xr) * 24.0 / 24.0);
                var targetCenterCy: Int = Std.int(((item11.cy + item11.yr) * 24.0 - item11.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = parentCx;
                    var tr0_var29: Int = parentCenterCy;
                    var tr0_var30: Int = targetCx;
                    var tr0_var31: Int = targetCenterCy;
                    if ((parent3 : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (parent3 : Entity)._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(parentCx >= 0 && parentCx < levelMap2.wid && parentCenterCy >= 0 && parentCenterCy < levelMap2.hei) || levelMap2.hasColl(parentCx, parentCenterCy) && levelMap2.collisions[parentCx + parentCenterCy * levelMap2.wid] & 4 == 0) {
                        if (true) {
                            if ((parent3 : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (parent3 : Entity)._level.map;
                            }
                            if (parentCx >= 0 && parentCx < levelMap3.wid && parentCenterCy >= 0 && parentCenterCy < levelMap3.hei) {
                                if (levelMap3.collisions[parentCx + parentCenterCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(parentCx, parentCenterCy + 1)) {
                                        var tr0_rtIndex = parentCenterCy - 1;
                                        tr0_var37 = parentCx >= 0 && parentCx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[parentCx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                            levelMap4 = null;
                        } else {
                            levelMap4 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var cellIdx: Int = parentCx + parentCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if ((parent3 : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (parent3 : Entity)._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(targetCx >= 0 && targetCx < levelMap5.wid && targetCenterCy >= 0 && targetCenterCy < levelMap5.hei) || levelMap5.hasColl(targetCx, targetCenterCy) && levelMap5.collisions[targetCx + targetCenterCy * levelMap5.wid] & 4 == 0) {
                            if (true) {
                                if ((parent3 : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (parent3 : Entity)._level.map;
                                }
                                if (targetCx >= 0 && targetCx < levelMap6.wid && targetCenterCy >= 0 && targetCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[targetCx + targetCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(targetCx, targetCenterCy + 1)) {
                                            var tr0_rtIndex = targetCenterCy - 1;
                                            tr0_var44 = targetCx >= 0 && targetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[targetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                levelMap7 = null;
                            } else {
                                levelMap7 = (parent3 : Entity)._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = targetCx + targetCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                        var diff: Int = targetCenterCy - parentCenterCy;
                        var diff2: Int = targetCx - parentCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var350: Bool = absDiff > absDiff2;
                        if (tr0_var350) {
                            tr0_var127 = parentCenterCy;
                            tr0_var29 = parentCx;
                            tr0_var30 = targetCenterCy;
                            tr0_var31 = targetCx;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var diff3: Int = tr0_var30 - tr0_var127;
                        var diff4: Int = tr0_var31 - tr0_var29;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr0_var360: Int = Math.floor(diff3 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (i in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                    var tr0_rtIndex = i - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var diff: Int = tr0_var360 - absDiff4;
                                tr0_var360 = diff;
                                if (diff < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += diff3;
                                }
                            }
                        } else {
                            for (i in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                    if (true) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = tr0_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                            if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var diff: Int = tr0_var360 - absDiff4;
                                tr0_var360 = diff;
                                if (diff < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += diff3;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = parentCx;
                    var tr0_var599: Int = parentCenterCy;
                    var tr0_var600: Int = targetCx;
                    var tr0_var601: Int = targetCenterCy;
                    var tr0_var61: ((Int, Int) -> Bool) = (true ? parent3.isPositionEmptyWithoutOneWay : parent3.isPositionEmpty);
                    if (!(tr0_var61(parentCx, parentCenterCy) && tr0_var61(targetCx, targetCenterCy))) {
                        tr0_var361_2 = false;
                    } else {
                        var diff: Int = targetCenterCy - parentCenterCy;
                        var diff2: Int = targetCx - parentCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var611: Bool = absDiff > absDiff2;
                        if (tr0_var611) {
                            tr0_var598 = parentCenterCy;
                            tr0_var599 = parentCx;
                            tr0_var600 = targetCenterCy;
                            tr0_var601 = targetCx;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var diff3: Int = tr0_var600 - tr0_var598;
                        var diff4: Int = tr0_var601 - tr0_var599;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr0_var623: Int = Math.floor(diff3 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (i in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, i)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var diff: Int = tr0_var623 - absDiff4;
                                tr0_var623 = diff;
                                if (diff < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += diff3;
                                }
                            }
                        } else {
                            for (i in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(i, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var diff: Int = tr0_var623 - absDiff4;
                                tr0_var623 = diff;
                                if (diff < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += diff3;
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
                    kindId = item14.getKindId();
                    byId = dataItem2.byId;
                    item14._itemData = dataItem2.byId.get(kindId);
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
                diff = value12 - viewport.y;
                absDiff = (diff < 0.0 ? -diff : diff);
                hei7 = viewport.hei;
                flag26 = absDiff <= (viewport.hei >> 1) + propsLimit;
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
                return this.cd.has("buffed");
            }
            return false;
        }
        return true;
    }

    public override function fixedUpdate(): Void { var impatientDeck: Array<String>; var item3: tool.InventItem; var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>; var kind2: tool.InventItemKind; var enumParam: String; var itemData: Rows.ItemRow2; var flag: Bool; var flag2: Bool; var dist: Float; var distSq: Float; var dx: Float; var centerY: Float; var item4: tool.InventItem; var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>; var kind3: tool.InventItemKind; var itemData2: Rows.ItemRow2; var item5: tool.InventItem; var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>; var kind4: tool.InventItemKind; var itemData3: Rows.ItemRow2; var item6: tool.InventItem; var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>; var kind5: tool.InventItemKind; var itemData4: Rows.ItemRow2; if ((this.cd == null || !this.cd.has("buffed")) && !this.cd.has("punchlineCD")) { if (this.isImpatient() && (this.cd == null || !this.cd.has("buffed"))) { impatientDeck = cast this.impatientDeck; } else { impatientDeck = cast this.smallTalkDeck; } this.swordSay(impatientDeck); } if (this.cd != null && this.cd.has("buffed")) { var parent2: Entity = this.parent; var parent3: Entity = this.parent; super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5); } super.fixedUpdate(); if (this.aiLocked()) { return; } if (this.target != null) { var countAffect: Int = this.target.countAffect(126); if (this._baseInfCache == null) { item3 = this.item; itemData = (cast item3.getItemData()); this._baseInfCache = itemData; } else { itemData = this._baseInfCache; } flag = countAffect >= cast(itemData.props.maxNumberOfMarks, Int); } else { flag = false; } if (flag) { this.initTarget(); } if (this.target != null) { var target: Entity = this.target; flag2 = target.life > 0 && !target.destroyed; } else { flag2 = false; } if (flag2) { this.updateAttack(); return; } if (this.target == null && (!this.move.hasTarget() || this.target == null && (this.parent.dx != 0.0 || this.parent.dy != 0.0))) { var parent5: Entity = this.parent; if (parent5 == null) { dist = 99999.0; } else { if (parent5 == null) { distSq = 99999.0; } else { dx = this.cx + this.xr - (parent5.cx + parent5.xr); centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei); distSq = dx * dx + centerY * centerY; } dist = Math.sqrt(distSq); } if (this._baseInfCache == null) { item4 = this.item; itemData2 = (cast item4.getItemData()); this._baseInfCache = itemData2; } else { itemData2 = this._baseInfCache; } var t: Float = dist / cast(itemData2.props.distance, Float); if (this._baseInfCache == null) { item5 = this.item; itemData3 = (cast item5.getItemData()); this._baseInfCache = itemData3; } else { itemData3 = this._baseInfCache; } var propsSpeed: Float = cast(itemData3.props.speed, Float); if (this._baseInfCache == null) { item6 = this.item; itemData4 = (cast item6.getItemData()); this._baseInfCache = itemData4; } else { itemData4 = this._baseInfCache; } this.move.speed = propsSpeed + (cast(itemData4.props.speed2, Float) - propsSpeed) * t; var parent6: Entity = this.parent; var parent4: Entity = this.parent; this.move.gotoPixel((parent6.cx + parent6.xr) * 24.0 - this.parent.dir * this.offsetX, (parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 + this.offsetY); } this.move.update(); if (this.dx < 0.0) { var dir: Int = -1; if (this.onDirChange != null && this.dir != dir) { this.onDirChange(dir); } @:bypassAccessor this.dir = dir; } else { if (this.dx > 0.0) { var dir: Int = 1; if (this.onDirChange != null && this.dir != dir) { this.onDirChange(dir); } @:bypassAccessor this.dir = dir; } } }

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
        var itemData: Rows.ItemRow2;
        var item4: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        super.postUpdate();
        if (this.cd == null || !this.cd.has("buffed")) {
            this._level.fx.tailLine(this, this.fxColor, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        }
        if (!this.item.hasAffix("DurabilityUp")) {
            var heroItem: tool.InventItem = (cast this.parent : en.Hero).inventory.getByPermanentId(this.item.permanentId);
            if (heroItem != null && heroItem.getCountdown() == null) {
                heroItem.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var time2: Int;
        var time: Float = (this.cd != null && this.cd.has("buffed") ? this.savedDepopCd : this.getRemainingTime());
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
                itemData = (cast item3.getItemData());
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            super.setGlowColor(cast(itemData.props.color, Int), null, null, null);
        } else {
            if (this._baseInfCache == null) {
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
                this._baseInfCache = itemData2;
            } else {
                itemData2 = this._baseInfCache;
            }
            var propsColor2: Int = cast(itemData2.props.color2, Int);
            if (this._baseInfCache == null) {
                item5 = this.item;
                itemData3 = (cast item5.getItemData());
                this._baseInfCache = itemData3;
            } else {
                itemData3 = this._baseInfCache;
            }
            var propsColor: Int = cast(itemData3.props.color, Int);
            var remainingTime: Float = this.getRemainingTime();
            if (this._baseInfCache == null) {
                item6 = this.item;
                itemData4 = (cast item6.getItemData());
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
        if (this.cd != null && this.cd.has("buffed")) {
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
        if (this.cd != null && this.cd.has("buffed")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("buffed");
            this.onDebuff(buffItem);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("buffed", 99999.0 * this.cd.baseFps, false);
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
        var loadCache: hxd.res.Sound = hxd.Res.sfx.active.active_sword_grab;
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
        var hasAmmo: Bool;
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
            flag2 = replacedWeaponItem.getKindId() != null;
        }
        if (flag2) {
            hasAmmo = replacedWeaponItem.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (hasAmmo) {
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
        la.playEventAt(hxd.Res.sfx.active.active_sword_pop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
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
        var text: String = Lang.t.get("U30_SERENADE_NOPAT",null);
        if (this.life > 0 && !this.destroyed) {
            super.say(text, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        this._level.fx.attackAnnounce(this);
        this.cd.setS("noTalking", 2.0, false);
        if (this.petCount == 0) {
            var text: String = Lang.t.get("U30_SERENADE_PAT_1",null);
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this.petCount == 1) {
                var text: String;
                text = Lang.t.get("U30_SERENADE_PAT_2",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd5.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var text: String;
                text = Lang.t.get("U30_SERENADE_PAT_3",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd7.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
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
        var toolCdInst: tool.Cooldown.ToolCdInst;
        var frames4: Float;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 1, null);
        atk.addTags([3, 7, 8, 9, 6, 10, 11, 12, 16]);
        tool.atk.AttackUtils.hit(atk, (cast this.parent : en.Hero));
        var text: String = Lang.t.get("U30_SERENADE_PAT_4",null);
        if (this.life > 0 && !this.destroyed) {
            this.say(text, null, null, null);
            if (this.lastSay != null) {
                arg0Cd = this.cd;
                arg0Cd2 = this.cd;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                if (toolCdInst == null) {
                    frames4 = 0.0;
                } else {
                    frames4 = toolCdInst.frames;
                }
                arg0Cd.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * arg0Cd2.baseFps, false);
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
            flag = this.cd != null && this.cd.has("buffed");
        } else {
            return false;
        }
        return !flag;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.FlyingSword.__eclids;
    }
}
