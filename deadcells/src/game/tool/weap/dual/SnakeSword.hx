// This file has been completely decompiled.
package tool.weap.dual;

import level.Platform;

class SnakeSwordWeapon extends tool.weap.dual.SnakeSwordBase {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("Legendary") && !this.item.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var rtBatchRecord: Rows.ItemRow2 = cast Data.item.byId.get("SnakeSwordWeaponAlt");
            var rtAffixes = (cast rtBatchRecord.legendAffixes : Array<{ var affix: String; }>);
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                this.item.removeOneAffix(affix.affix);
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                this.item.addAffix(affix.affix);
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
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var owner3: en.Hero = this.owner;
        var value6: Float = (owner3.cx + owner3.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var area: tool.Area;
        if (this.areas != null) {
            area = this.areas[super.get_cycle()];
        } else {
            area = null;
        }
        var hitX: Float = value6 + ownerDir * area.widPx;
        var owner4: en.Hero = this.owner;
        var hitY: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        return super.onExecute();
    }
}

class SnakeSwordWeaponAlt extends tool.weap.dual.SnakeSwordBase {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("Legendary") && !this.item.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var rtBatchRecord: Rows.ItemRow2 = cast Data.item.byId.get("SnakeSwordWeapon");
            var rtAffixes = (cast rtBatchRecord.legendAffixes : Array<{ var affix: String; }>);
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                this.item.removeOneAffix(affix.affix);
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                this.item.addAffix(affix.affix);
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
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var owner3: en.Hero = this.owner;
        var value6: Float = (owner3.cx + owner3.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var area: tool.Area;
        if (this.areas != null) {
            area = this.areas[super.get_cycle()];
        } else {
            area = null;
        }
        var hitX: Float = value6 + ownerDir * area.widPx;
        var owner4: en.Hero = this.owner;
        var hitY: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        return super.onExecute();
    }
}

class SnakeSwordSwap extends tool.Cooldown.Weapon {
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
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.item == "SnakeSwordWeapon" || otherWeapon.wInfos.item == "SnakeSwordWeaponAlt")) {
            this.isFirstWeapon = (cast otherWeapon : tool.weap.dual.SnakeSwordBase).isFirstWeapon;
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

    public function getOtherWeapon(): tool.Cooldown.Weapon {
        var wp: tool.Cooldown.Weapon = null;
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
        var searchWp: String = item3._itemData.commonProps.item;
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon_it in this.owner.weaponsManager.mainWeapons) {
            weapon = weapon_it;
            if (weapon != null) {
                var wInfosItem: String;
                wInfosItem = weapon.wInfos.item;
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
                    case Weapon(enumParam75):
                        searchWp2 = enumParam75;
                    case Active(enumParam76):
                        searchWp2 = enumParam76;
                    case Talisman(enumParam77):
                        searchWp2 = enumParam77;
                    case BagItem(enumParam78):
                        searchWp2 = enumParam78;
                    case __D_Passive:
                        searchWp2 = null;
                    case Consumable(enumParam79):
                        searchWp2 = enumParam79;
                    case PreciousLoot(enumParam80):
                        searchWp2 = enumParam80;
                    case Meta(enumParam81):
                        searchWp2 = enumParam81;
                    case Perk(enumParam82):
                        searchWp2 = enumParam82;
                    case Skin(enumParam83):
                        searchWp2 = enumParam83;
                    case Head(enumParam84):
                        searchWp2 = enumParam84;
                    case Aspect(enumParam85):
                        searchWp2 = enumParam85;
                    case BossRushStatueUnlock(enumParam86):
                        searchWp2 = enumParam86;
                }
                item4._itemData = dataItem2.byId.get(searchWp2);
            }
            searchWp = item4._itemData.props.item2;
            for (weapon in this.owner.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.wInfos.item == searchWp) {
                    wp = weapon;
                    break;
                }
            }
        }
        return wp;
    }

    public function getPerfectTiming(): Bool {
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.item == "SnakeSwordWeapon" || otherWeapon.wInfos.item == "SnakeSwordWeaponAlt")) {
            return otherWeapon.cd.fastCheck.exists(1350565888);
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
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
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
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.item == "SnakeSwordWeapon" || otherWeapon.wInfos.item == "SnakeSwordWeaponAlt")) {
            (cast otherWeapon : tool.weap.dual.SnakeSwordBase).swapWeapon();
            this.item.setPairedItem(this.getOtherWeapon().item);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isPlayingAttackAnim()) {
            this.anticipateNext = false;
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
