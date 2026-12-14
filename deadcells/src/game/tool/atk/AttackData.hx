// This file has been completely decompiled.
package tool.atk;

class AttackData {
    public static var POOL: Array<tool.atk.AttackData>;
    public static var CURIDX: Int = 0;

    public var baseDmg: Dynamic;
    public var rawFinalDmg: Float;
    public var dmgScaledAdd: Float;
    public var dmgBonusMul: Float;
    public var finalDmg: Int;
    public var dmgMultiplier: Float;
    public var finalMissedDmg: Float;
    public var source: Entity;
    public var sourceWeapon: tool.Cooldown.Weapon;
    public var sourceItem: tool.InventItem;
    public var carrier: Entity;
    public var targetFreezeCast: Float;
    public var breachBonus: Float;
    public var dmgType: DamageType;
    public var hitResult: HitResult;
    public var critMul: Float;
    public var affixes: Array<String>;
    public var lastHitTarget: Entity;
    public var useHeroScaling: Bool;
    public var volleyDmg: Int;
    public var inflictedDmg: Int;
    public var tags: Array<Null<Bool>>;
    public var disableOneWayProtection: Bool;
    public var onHit: ((Entity, Entity) -> Void);
    public var sourceTier: Int;

    public function new() {
    }

    public static function _create(source: Entity, baseDmg: Dynamic, tier: Null<Int>): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackData.POOL[tool.atk.AttackData.CURIDX];
        tool.atk.AttackData.CURIDX++;
        var var16: Int = tool.atk.AttackData.CURIDX;
        if (var16 >= tool.atk.AttackData.POOL.length) {
            tool.atk.AttackData.CURIDX = 0;
        }
        a.init(source, baseDmg);
        if (tier != null) {
            a.sourceTier = cast(tier, Int);
        }
        return a;
    }

    public static function initPool(n: Int): Void {
        var var7: Array<tool.atk.AttackData>;
        var attackData: tool.atk.AttackData;
        var var1: Array<tool.atk.AttackData> = ([] : Array<tool.atk.AttackData>);
        if (n > 0) {
            var1[n - 1] = cast null;
        }
        tool.atk.AttackData.POOL = var1;
        for (i in 0...n) {
            var7 = cast tool.atk.AttackData.POOL;
            attackData = new tool.atk.AttackData();
            var7[i] = attackData;
        }
    }

    public function init(s: Entity, baseDmg: Dynamic): tool.atk.AttackData {
        var var34: Int;
        this.source = s;
        this.carrier = null;
        this.lastHitTarget = null;
        this.baseDmg = baseDmg;
        this.rawFinalDmg = 0.0;
        this.dmgBonusMul = 0.0;
        this.dmgScaledAdd = 0.0;
        this.breachBonus = 0.0;
        this.targetFreezeCast = 0.0;
        this.dmgMultiplier = 1.0;
        this.useHeroScaling = s != null && s._team == s._level.teamHero;
        this.critMul = cast 2;
        this.hitResult = HitResult.Normal;
        this.dmgType = DamageType.Physical;
        this.affixes = null;
        if (s != null) {
            var34 = Std.int((s.brutalityTier + s.survivalTier + s.tacticTier) / 3.0);
        } else {
            var34 = 1;
        }
        this.sourceTier = var34;
        this.sourceItem = null;
        this.onHit = null;
        this.volleyDmg = 0;
        this.inflictedDmg = 0;
        this.sourceWeapon = null;
        this.tags = [];
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        this.tags.push(false);
        return this;
    }

    public function addTag(tag: Int): Void {
        this.tags[tag] = true;
    }

    public function addTags(tagList: Array<Int>): Void {
        for (tag in tagList) {
            this.addTag(tag);
        }
    }

    public function removeTag(tag: Int): Void {
        this.tags[tag] = false;
    }

    public function setTag(tag: Int, value: Bool): Void {
        this.tags[tag] = value;
    }

    public function hasTag(tag: Int): Bool {
        return this.tags[tag];
    }

    public function hasAnyTag(tagList: Array<Int>): Bool {
        for (tag in tagList) {
            if (this.hasTag(tag)) {
                return true;
            }
        }
        return false;
    }

    public function overrideBaseDamage(v: Dynamic): Void {
        this.baseDmg = v;
    }

    public function hasNoBaseDamage(): Bool {
        var var3: Float;
        var var17: String;
        var var11: Array<Float>;
        var baseDmg2: Dynamic = this.baseDmg;
        if (baseDmg2 == null) {
            var3 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(baseDmg2);
            switch (typeof2) {
                case TInt, TFloat:
                    var3 = cast(baseDmg2, Float);
                case TBool:
                    var3 = (cast(baseDmg2, Bool) == true ? 1.0 : 0.0);
                case TClass(var8):
                    if (var8 != hl.types.ArrayBase) {
                        if (var8 != String) {
                            var3 = 0.0;
                        } else {
                            if (baseDmg2 == null) {
                                var17 = null;
                            } else {
                                var17 = Std.string(baseDmg2);
                            }
                            var3 = cast(Std.parseInt("0x" + var17.substr(1, 999)), Int);
                        }
                    } else {
                        var11 = baseDmg2;
                        if (var11.length == 1) {
                            var3 = var11[0];
                        } else {
                            var3 = (var11[0] + var11[1]) * 0.5;
                        }
                    }
                default:
                    var3 = 0.0;
            }
        }
        return var3 <= 0.0;
    }

    public function useItemAffixes(i: tool.InventItem): Void {
        if (this.affixes == null) {
            this.affixes = i.affixes.copy();
        } else {
            this.affixes = this.affixes.concat(cast i.affixes);
        }
    }

    public function addAffix(affx: String): Void {
        if (this.affixes != null) {
            this.affixes.push(affx);
        } else {
            this.affixes = [affx];
        }
    }

    public function addAffixes(aff: Array<String>): Void {
        if (this.affixes == null) {
            this.affixes = aff;
        } else {
            this.affixes = this.affixes.concat(aff);
        }
    }

    public function isSuccess(): Bool {
        var var1: Int = Type.enumIndex(this.hitResult);
        switch (var1) {
            case 0, 1, 2:
            case 3, 4:
                return false;
            default:
                return false;
        }
        return this.rawFinalDmg > 0.0;
    }

    public function isBlocked(): Bool {
        return this.hitResult == HitResult.Partial || this.hitResult == HitResult.Block;
    }

    public function hasAffix(a: String): Bool {
        if (this.affixes == null) {
            return false;
        }
        for (k in this.affixes) {
            if (a == k) {
                return true;
            }
        }
        return false;
    }

    public function countAffix(a: String): Int {
        if (this.affixes == null) {
            return 0;
        }
        var n: Int = 0;
        for (k in this.affixes) {
            if (a == k) {
                n++;
            }
        }
        return n;
    }

    public function dirSourceToTarget(): Int {
        var var8: Entity;
        var var10: Entity;
        if (this.lastHitTarget == null) {
            return 1;
        }
        if (this.carrier != null) {
            var8 = this.carrier;
        } else {
            var8 = this.source;
        }
        if (var8 != null) {
            if (this.carrier != null) {
                var10 = this.carrier;
            } else {
                var10 = this.source;
            }
            var lastHitTarget2: Entity = this.lastHitTarget;
            if (lastHitTarget2 == null) {
                return var10.dir;
            }
            return ((lastHitTarget2.cx + lastHitTarget2.xr) * 24.0 < (var10.cx + var10.xr) * 24.0 ? -1 : 1);
        }
        if (this.source != null) {
            var source2: Entity = this.source;
            var lastHitTarget3: Entity = this.lastHitTarget;
            if (lastHitTarget3 == null) {
                return source2.dir;
            }
            return ((lastHitTarget3.cx + lastHitTarget3.xr) * 24.0 < (source2.cx + source2.xr) * 24.0 ? -1 : 1);
        }
        return -this.lastHitTarget.dir;
    }

    public function getFromX(): Null<Float> {
        var var6: Entity;
        var var8: Entity;
        if (this.carrier != null) {
            var6 = this.carrier;
        } else {
            var6 = this.source;
        }
        if (var6 != null) {
            if (this.carrier != null) {
                var8 = this.carrier;
            } else {
                var8 = this.source;
            }
            return (var8.cx + var8.xr) * 24.0;
        }
        if (this.source != null) {
            var source2: Entity = this.source;
            return (source2.cx + source2.xr) * 24.0;
        }
        return null;
    }

    public function getFromY(): Null<Float> {
        var var7: Entity;
        var var9: Entity;
        if (this.carrier != null) {
            var7 = this.carrier;
        } else {
            var7 = this.source;
        }
        if (var7 != null) {
            if (this.carrier != null) {
                var9 = this.carrier;
            } else {
                var9 = this.source;
            }
            return (var9.cy + var9.yr) * 24.0 - var9.hei * 0.5;
        }
        if (this.source != null) {
            var source2: Entity = this.source;
            return (source2.cy + source2.yr) * 24.0 - source2.hei * 0.5;
        }
        return null;
    }

    public function getHitX(): Float {
        var fx: Null<Float> = this.getFromX();
        var fy: Null<Float> = this.getFromY();
        if (fx == null) {
            var lastHitTarget2: Entity = this.lastHitTarget;
            return (lastHitTarget2.cx + lastHitTarget2.xr) * 24.0;
        }
        var lastHitTarget5: Entity = this.lastHitTarget;
        var lastHitTarget3: Entity = this.lastHitTarget;
        var a: Float = Math.atan2(cast(fy, Float) - ((lastHitTarget5.cy + lastHitTarget5.yr) * 24.0 - lastHitTarget5.hei * 0.5), cast(fx, Float) - (lastHitTarget3.cx + lastHitTarget3.xr) * 24.0);
        var lastHitTarget4: Entity = this.lastHitTarget;
        return (lastHitTarget4.cx + lastHitTarget4.xr) * 24.0 + Math.cos(a) * this.lastHitTarget.radius * 0.8;
    }

    public function getHitY(): Float {
        var fx: Null<Float> = this.getFromX();
        var fy: Null<Float> = this.getFromY();
        if (fx == null) {
            var lastHitTarget2: Entity = this.lastHitTarget;
            return (lastHitTarget2.cy + lastHitTarget2.yr) * 24.0 - lastHitTarget2.hei * 0.5;
        }
        var lastHitTarget5: Entity = this.lastHitTarget;
        var lastHitTarget3: Entity = this.lastHitTarget;
        var a: Float = Math.atan2(cast(fy, Float) - ((lastHitTarget5.cy + lastHitTarget5.yr) * 24.0 - lastHitTarget5.hei * 0.5), cast(fx, Float) - (lastHitTarget3.cx + lastHitTarget3.xr) * 24.0);
        var lastHitTarget4: Entity = this.lastHitTarget;
        return (lastHitTarget4.cy + lastHitTarget4.yr) * 24.0 - lastHitTarget4.hei * 0.5 + Math.sin(a) * this.lastHitTarget.radius * 0.8;
    }

    public function getHitOppositeX(): Float {
        var fx: Null<Float> = this.getFromX();
        var fy: Null<Float> = this.getFromY();
        if (fx == null) {
            var lastHitTarget2: Entity = this.lastHitTarget;
            return (lastHitTarget2.cx + lastHitTarget2.xr) * 24.0;
        }
        var lastHitTarget5: Entity = this.lastHitTarget;
        var lastHitTarget3: Entity = this.lastHitTarget;
        var a: Float = Math.atan2((lastHitTarget5.cy + lastHitTarget5.yr) * 24.0 - lastHitTarget5.hei * 0.5 - cast(fy, Float), (lastHitTarget3.cx + lastHitTarget3.xr) * 24.0 - cast(fx, Float));
        var lastHitTarget4: Entity = this.lastHitTarget;
        return (lastHitTarget4.cx + lastHitTarget4.xr) * 24.0 + Math.cos(a) * this.lastHitTarget.radius * 0.8;
    }

    public function getHitOppositeY(): Float {
        var fx: Null<Float> = this.getFromX();
        var fy: Null<Float> = this.getFromY();
        if (fx == null) {
            var lastHitTarget2: Entity = this.lastHitTarget;
            return (lastHitTarget2.cx + lastHitTarget2.xr) * 24.0;
        }
        var lastHitTarget5: Entity = this.lastHitTarget;
        var lastHitTarget3: Entity = this.lastHitTarget;
        var a: Float = Math.atan2((lastHitTarget5.cy + lastHitTarget5.yr) * 24.0 - lastHitTarget5.hei * 0.5 - cast(fy, Float), (lastHitTarget3.cx + lastHitTarget3.xr) * 24.0 - cast(fx, Float));
        var lastHitTarget4: Entity = this.lastHitTarget;
        return (lastHitTarget4.cy + lastHitTarget4.yr) * 24.0 - lastHitTarget4.hei * 0.5 + Math.sin(a) * this.lastHitTarget.radius * 0.8;
    }

    public function toString(): String {
        var var2: String;
        var var17: String;
        var var22: String;
        if (this.source == null) {
            var2 = null;
        } else {
            var2 = Type.getClassName(Type.getClass(this.source));
        }
        var var15: String = "Atk " + var2 + "->";
        if (this.lastHitTarget == null) {
            var17 = null;
        } else {
            var17 = Type.getClassName(Type.getClass(this.lastHitTarget));
        }
        var var20: String = var15 + var17;
        if (this.carrier == null) {
            var22 = "";
        } else {
            var22 = " " + Type.getClassName(Type.getClass(this.carrier));
        }
        return var20 + var22 + ": " + this.finalDmg + " (" + Std.string(this.hitResult) + ", raw=" + this.rawFinalDmg + ", type=" + Std.string(this.dmgType) + ")";
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
