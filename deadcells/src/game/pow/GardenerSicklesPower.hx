// This file has been completely decompiled.
package pow;

import ui.HUD;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class GardenerSicklesPower extends Power {
    @:s public var leftSickle: en.bu.GardenerSickleBullet;
    @:s public var rightSickle: en.bu.GardenerSickleBullet;
    @:s public var leftSickle2: en.bu.GardenerSickleBullet;
    @:s public var rightSickle2: en.bu.GardenerSickleBullet;
    public var delayer: Delayer;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        this.delayer = new Delayer(60.0);
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var cdInst: tool.Cooldown.ToolCdInst;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam128):
                        enumParam = enumParam128;
                    case Active(enumParam129):
                        enumParam = enumParam129;
                    case Talisman(enumParam130):
                        enumParam = enumParam130;
                    case BagItem(enumParam131):
                        enumParam = enumParam131;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam132):
                        enumParam = enumParam132;
                    case PreciousLoot(enumParam133):
                        enumParam = enumParam133;
                    case Meta(enumParam134):
                        enumParam = enumParam134;
                    case Perk(enumParam135):
                        enumParam = enumParam135;
                    case Skin(enumParam136):
                        enumParam = enumParam136;
                    case Head(enumParam137):
                        enumParam = enumParam137;
                    case Aspect(enumParam138):
                        enumParam = enumParam138;
                    case BossRushStatueUnlock(enumParam139):
                        enumParam = enumParam139;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        var castTime: Null<Float> = itemData.props.castTime;
        this.owner.spr.get_anim().play("smokeBombAtk", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var speed: Float = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
        }
        this.owner.setAffectS(5, cast(castTime, Float));
        this.owner.setAffectS(4, cast(castTime, Float));
        (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-2000683008, cast(castTime, Float) * this.cd.baseFps, false);
        super.setDurationS(99999.0);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_sickle_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        HUD.ME.setSkillFade(this.item, true);
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!pr.Game.ME.hasCinematic()) {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        }
        HUD.ME.setSkillFade(this.item, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "cast") {
            this.finishCast();
        }
    }

    public function throwSickle(dir: Int): en.bu.GardenerSickleBullet {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam137):
                        enumParam = enumParam137;
                    case Active(enumParam138):
                        enumParam = enumParam138;
                    case Talisman(enumParam139):
                        enumParam = enumParam139;
                    case BagItem(enumParam140):
                        enumParam = enumParam140;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam141):
                        enumParam = enumParam141;
                    case PreciousLoot(enumParam142):
                        enumParam = enumParam142;
                    case Meta(enumParam143):
                        enumParam = enumParam143;
                    case Perk(enumParam144):
                        enumParam = enumParam144;
                    case Skin(enumParam145):
                        enumParam = enumParam145;
                    case Head(enumParam146):
                        enumParam = enumParam146;
                    case Aspect(enumParam147):
                        enumParam = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        enumParam = enumParam148;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, itemData.props.power);
        atk.addTag(14);
        atk.addTag(7);
        var ang: Float = Math.PI * 0.5 + dir * Math.PI * 0.25;
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item5.kind;
                switch (kind3) {
                    case Weapon(enumParam149):
                        enumParam = enumParam149;
                    case Active(enumParam150):
                        enumParam = enumParam150;
                    case Talisman(enumParam151):
                        enumParam = enumParam151;
                    case BagItem(enumParam152):
                        enumParam = enumParam152;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam153):
                        enumParam = enumParam153;
                    case PreciousLoot(enumParam154):
                        enumParam = enumParam154;
                    case Meta(enumParam155):
                        enumParam = enumParam155;
                    case Perk(enumParam156):
                        enumParam = enumParam156;
                    case Skin(enumParam157):
                        enumParam = enumParam157;
                    case Head(enumParam158):
                        enumParam = enumParam158;
                    case Aspect(enumParam159):
                        enumParam = enumParam159;
                    case BossRushStatueUnlock(enumParam160):
                        enumParam = enumParam160;
                }
                item5._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item5._itemData);
        }
        var b: en.bu.GardenerSickleBullet = new en.bu.GardenerSickleBullet(owner3, atk, ang, cast(itemData2.props.bonus, Float), dir);
        b.init();
        b.pierceCount += 99999;
        b.ignoreWalls = true;
        b.maxDist = 2399976.0;
        var bCd: tool.Cooldown = b.cd;
        var bCd2: tool.Cooldown = b.cd;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam161):
                        enumParam = enumParam161;
                    case Active(enumParam162):
                        enumParam = enumParam162;
                    case Talisman(enumParam163):
                        enumParam = enumParam163;
                    case BagItem(enumParam164):
                        enumParam = enumParam164;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam165):
                        enumParam = enumParam165;
                    case PreciousLoot(enumParam166):
                        enumParam = enumParam166;
                    case Meta(enumParam167):
                        enumParam = enumParam167;
                    case Perk(enumParam168):
                        enumParam = enumParam168;
                    case Skin(enumParam169):
                        enumParam = enumParam169;
                    case Head(enumParam170):
                        enumParam = enumParam170;
                    case Aspect(enumParam171):
                        enumParam = enumParam171;
                    case BossRushStatueUnlock(enumParam172):
                        enumParam = enumParam172;
                }
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item6._itemData);
        }
        bCd._setF(-1998585856, cast(itemData3.props.lock, Float) * bCd2.baseFps, false);
        return b;
    }

    public function finishCast(): Void {
        this.leftSickle = this.throwSickle(-1);
        this.rightSickle = this.throwSickle(1);
        this.leftSickle.setOtherSickle(this.rightSickle);
        this.rightSickle.setOtherSickle(this.leftSickle);
        if (this.item.hasAffix("DoubleBullets")) {
            this.delayer.addS(null, function() {
        this.leftSickle2 = this.throwSickle(-1);
        this.rightSickle2 = this.throwSickle(1);
        this.leftSickle2.setOtherSickle(this.rightSickle2);
        this.rightSickle2.setOtherSickle(this.leftSickle2);
    }, 0.15);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null) {
            this.delayer.update(this.owner._level.tmod);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd != null && this.cd.fastCheck.exists(-2000683008)) {
            return;
        }
        if ((this.leftSickle == null || this.leftSickle.destroyed) && (this.rightSickle == null || this.rightSickle.destroyed) && (this.leftSickle2 == null || this.leftSickle2.destroyed) && (this.rightSickle2 == null || this.rightSickle2.destroyed) && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }
}
