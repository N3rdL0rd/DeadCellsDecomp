// This file has been completely decompiled.
package tool.weap.dual;

import level.Platform;
import tool.Weapon;
import en.Active;

class SnakeSwordWeapon extends tool.weap.dual.SnakeSword.SnakeSwordBase {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("Legendary") && !this.item.hasAffix(this.itemInf.legendAffixes[0].affixId.toString())) {
            var rtBatchRecord = Data.item.byId.get("SnakeSwordWeaponAlt");
            var rtAffixes = rtBatchRecord.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                this.item.removeOneAffix(affix.affixId.toString());
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                this.item.addAffix(affix.affixId.toString());
            }
        }
    }

    public override function onSwapCreate(): Void {
        this.isFirstWeapon = true;
        super.onSwapCreate();
    }

    public override function swapWeapon(): Void {
        this.item.altItem = this.item.clone(false, "SnakeSwordWeaponAlt");
        super.swapWeapon();
    }

    public override function onExecute(): Bool {
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var owner3: en.Hero = this.owner;
        var ownerX: Float = (owner3.cx + owner3.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var area: tool.Area;
        if (this.areas != null) {
            area = this.areas[super.get_cycle()];
        } else {
            area = null;
        }
        var hitX: Float = ownerX + ownerDir * area.widPx;
        var owner4: en.Hero = this.owner;
        var hitY: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        return super.onExecute();
    }
}

class SnakeSwordWeaponAlt extends tool.weap.dual.SnakeSword.SnakeSwordBase {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("Legendary") && !this.item.hasAffix(this.itemInf.legendAffixes[0].affixId.toString())) {
            var rtBatchRecord = Data.item.byId.get("SnakeSwordWeapon");
            var rtAffixes = rtBatchRecord.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                this.item.removeOneAffix(affix.affixId.toString());
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                this.item.addAffix(affix.affixId.toString());
            }
        }
    }

    public override function onSwapCreate(): Void {
        this.isFirstWeapon = false;
        super.onSwapCreate();
    }

    public override function swapWeapon(): Void {
        this.item.altItem = this.item.clone(false, "SnakeSwordWeapon");
        super.swapWeapon();
    }

    public override function onCreateAttack(atk: tool.atk.AttackData): tool.atk.AttackData {
        atk.setTag(7, true);
        return atk;
    }

    public override function onExecute(): Bool {
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var owner3: en.Hero = this.owner;
        var ownerX: Float = (owner3.cx + owner3.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var area: tool.Area;
        if (this.areas != null) {
            area = this.areas[super.get_cycle()];
        } else {
            area = null;
        }
        var hitX: Float = ownerX + ownerDir * area.widPx;
        var owner4: en.Hero = this.owner;
        var hitY: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        return super.onExecute();
    }
}

class SnakeSwordSwap extends tool.Weapon {
    public var isFirstWeapon: Bool;
    public var nextIsAttack: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.nextIsAttack = false;
        this.isFirstWeapon = true;
        super(o, i);
        for (s in this.skills) {
            s.dynOnChargeStart = function() {
        if (this.cycleIsAttack()) {
            this.nextIsAttack = true;
        } else {
            this.nextIsAttack = false;
        }
    };
        }
        var otherWeapon: tool.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.itemId == Data.ItemKind.SnakeSwordWeapon || otherWeapon.wInfos.itemId == Data.ItemKind.SnakeSwordWeaponAlt)) {
            this.isFirstWeapon = (cast otherWeapon : tool.weap.dual.SnakeSword.SnakeSwordBase).isFirstWeapon;
        }
    }

    public override function get_cycle(): Int {
        return (!this.getPerfectTiming() && !this.nextIsAttack ? 0 : 2) + (this.isFirstWeapon ? 0 : 1);
    }

    public function cycleIsAttack(): Bool {
        return this.get_cycle() > 1;
    }

    public override function incrementCycle(): Void {
    }

    public function getOtherWeapon(): tool.Weapon {
        var wp: tool.Weapon = null;
        var item3: tool.InventItem = this.item;
        var searchWp2: String;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var str: String;
            switch (kind2) {
                case Weapon(var9):
                    searchWp2 = var9;
                    str = var9;
                case Active(var23):
                    searchWp2 = var23;
                    str = var23;
                case Talisman(var24):
                    searchWp2 = var24;
                    str = var24;
                case BagItem(var25):
                    searchWp2 = var25;
                    str = var25;
                case __D_Passive:
                    str = null;
                case Consumable(var27):
                    searchWp2 = var27;
                    str = var27;
                case PreciousLoot(var28):
                    searchWp2 = var28;
                    str = var28;
                case Meta(var29):
                    searchWp2 = var29;
                    str = var29;
                case Perk(var30):
                    searchWp2 = var30;
                    str = var30;
                case Skin(var31):
                    searchWp2 = var31;
                    str = var31;
                case Head(var32):
                    searchWp2 = var32;
                    str = var32;
                case Aspect(var33):
                    searchWp2 = var33;
                    str = var33;
                case BossRushStatueUnlock(var34):
                    searchWp2 = var34;
                    str = var34;
            }
            item3._itemData = dataItem.byId.get(str);
        }
        var searchWp: String = item3._itemData.commonProps.itemId.toString();
        var weapon: tool.Weapon = null;
        for (weapon2 in this.owner.weaponsManager.mainWeapons) {
            weapon = weapon2;
            if (weapon != null) {
                var wInfosItem: String;
                wInfosItem = weapon.wInfos.itemId.toString();
                searchWp2 = searchWp;
                if (wInfosItem == searchWp) {
                    wp = weapon;
                    break;
                }
            }
        }
        if (wp == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(id):
                        searchWp2 = id;
                    case Active(id):
                        searchWp2 = id;
                    case Talisman(id):
                        searchWp2 = id;
                    case BagItem(id):
                        searchWp2 = id;
                    case __D_Passive:
                        searchWp2 = null;
                    case Consumable(id):
                        searchWp2 = id;
                    case PreciousLoot(id):
                        searchWp2 = id;
                    case Meta(id):
                        searchWp2 = id;
                    case Perk(id):
                        searchWp2 = id;
                    case Skin(id):
                        searchWp2 = id;
                    case Head(id):
                        searchWp2 = id;
                    case Aspect(id):
                        searchWp2 = id;
                    case BossRushStatueUnlock(id):
                        searchWp2 = id;
                }
                item4._itemData = dataItem2.byId.get(searchWp2);
            }
            searchWp = item4._itemData.props.item2Id.toString();
            for (weapon in this.owner.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.wInfos.itemId.toString() == searchWp) {
                    wp = weapon;
                    break;
                }
            }
        }
        return wp;
    }

    public function getPerfectTiming(): Bool {
        var otherWeapon: tool.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.itemId == Data.ItemKind.SnakeSwordWeapon || otherWeapon.wInfos.itemId == Data.ItemKind.SnakeSwordWeaponAlt)) {
            return otherWeapon.cd.has("swapCrit");
        }
        return false;
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.nextIsAttack = false;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        var anyHit: Bool;
        var e: tool.Team.TeamIterator;
        if (this.nextIsAttack) {
            anyHit = false;
            this.owner._level.viewport.shakeS(0.45, 0.7, 0.3);
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            var owner: en.Hero = this.owner;
            if (owner._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner._team;
                e = team.opponentsIterator.reset(team);
            }
        } else {
            this.swapWeapon();
            return false;
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        this.nextIsAttack = false;
        this.swapWeapon();
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, true);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function swapWeapon(): Void {
        var otherWeapon: tool.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.itemId == Data.ItemKind.SnakeSwordWeapon || otherWeapon.wInfos.itemId == Data.ItemKind.SnakeSwordWeaponAlt)) {
            (cast otherWeapon : tool.weap.dual.SnakeSword.SnakeSwordBase).swapWeapon();
            this.item.setPairedItem(this.getOtherWeapon().item);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isPlayingAttackAnim()) {
            this.anticipateNext = false;
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}

class SnakeSwordBase extends tool.Weapon {
    public var isFirstWeapon: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.isFirstWeapon = true;
        super(o, i);
        if (this.owner.cd == null) {
            return;
        }
        this.onSwapCreate();
        if (this.owner.cd.has("snakeSwordCritTime")) {
            var frames: Float = this.owner.cd.getF("snakeSwordCritTime");
            super.setCritFeedback(frames / this.owner.cd.baseFps);
        }
    }

    public function getOtherWeapon(): tool.Weapon {
        var item: tool.InventItem = this.item;
        var k: String = item.getItemData().commonProps.itemId.toString();
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon.wInfos.itemId.toString() == k) {
                return weapon;
            }
        }
        return null;
    }

    public override function incrementCycle(): Void {
        var self = this;
        if (super.isLastCycle()) {
            super.set_cycle(0);
        } else {
            self.set_cycle(self.get_cycle() + 1);
        }
    }

    public function swapWeapon(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var n: Int = 1310720000 | (super.get_cycle() & 2097151);
        ownerCd._setF(n, 99999.0 * this.owner.cd.baseFps, false);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.setF("snakeSwordCritTime", cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
        this.owner.transformInventoryItem(this.item, this.item.altItem);
        this.item.altItem.setPairedItem(this.item.get_pairedItem());
    }

    public function onSwapCreate(): Void {
        super.setCycleLossCD();
        super.set_cycle(this.getLastWeaponCycle());
    }

    public function getLastWeaponCycle(): Int {
        var skillsLength: Int = this.skills.length;
        for (i in 0...skillsLength) {
            if (this.owner.cd.has("snakeSwordCycle" + i)) {
                this.owner.cd.unset("snakeSwordCycle" + i);
                return i;
            }
        }
        return 0;
    }

    public override function onExecute(): Bool {
        super.playReleaseSfx(null, null);
        var otherWeapon: tool.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && otherWeapon.anticipateNext) {
            super.get_curSkill().lockControlsAfterUseS = 0.0;
        } else {
            var lockCtrlAfter: Float = super.get_curSkillInf().lockCtrlAfter;
            super.get_curSkill().lockControlsAfterUseS = lockCtrlAfter;
        }
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var duration: Null<Float> = (this.item.hasAffix("LongerCrit") ? Data.affix.byId.get("LongerCrit").props.duration : super.get_curSkillInf().props.duration);
        var critDuration: Float = cast(duration, Float) + super.get_curSkillInf().lockCtrlAfter;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("swapCrit", critDuration * this.cd.baseFps, false);
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk = this.onCreateAttack(atk);
        atk.setTag(2, this.owner.cd.has("snakeSwordCritTime"));
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function onCreateAttack(atk: tool.atk.AttackData): tool.atk.AttackData {
        return atk;
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
