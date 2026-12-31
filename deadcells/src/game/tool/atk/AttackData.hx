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
    public var tags: Array<Bool>;
    public var disableOneWayProtection: Bool;
    public var onHit: ((Entity, Entity) -> Void);
    public var sourceTier: Int;

    public function new() {
    }

    public static function initPool(n: Int): Void {
        var pool: Array<tool.atk.AttackData> = [];
        if (n > 0) {
            pool[n - 1] = cast null;
        }
        tool.atk.AttackData.POOL = pool;
        for (i in 0...n) {
            tool.atk.AttackData.POOL[i] = new tool.atk.AttackData();
        }
    }

    public static function _create(source: Entity, baseDmg: Dynamic, tier: Null<Int>): tool.atk.AttackData {
        var a: tool.atk.AttackData = tool.atk.AttackData.POOL[tool.atk.AttackData.CURIDX];
        tool.atk.AttackData.CURIDX++;
        var curidx: Int = tool.atk.AttackData.CURIDX;
        if (curidx >= tool.atk.AttackData.POOL.length) {
            tool.atk.AttackData.CURIDX = 0;
        }
        a.init(source, baseDmg);
        if (tier != null) {
            a.sourceTier = cast(tier, Int);
        }
        return a;
    }

    public function init(s: Entity, baseDmg: Dynamic): tool.atk.AttackData {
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
        var sourceTier: Int = (s != null ? Std.int((s.brutalityTier + s.survivalTier + s.tacticTier) / 3.0) : 1);
        this.sourceTier = sourceTier;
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
        var baseDmg: Dynamic = this.baseDmg;
        var baseDmg3: Float;
        if (baseDmg == null) {
            baseDmg3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(baseDmg);
            switch (typeof) {
                case TInt, TFloat:
                    baseDmg3 = cast(baseDmg, Float);
                case TBool:
                    baseDmg3 = (cast(baseDmg, Bool) == true ? 1.0 : 0.0);
                case TClass(var8):
                    if (var8 != hl.types.ArrayBase) {
                        if (var8 != String) {
                            baseDmg3 = 0.0;
                        } else {
                            var baseDmg4: String = (baseDmg == null ? null : Std.string(baseDmg));
                            baseDmg3 = cast(Std.parseInt("0x" + baseDmg4.substr(1, 999)), Int);
                        }
                    } else {
                        var baseDmg5: Array<Float>;
                        baseDmg5 = baseDmg;
                        if (baseDmg5.length == 1) {
                            baseDmg3 = baseDmg5[0];
                        } else {
                            baseDmg3 = (baseDmg5[0] + baseDmg5[1]) * 0.5;
                        }
                    }
                default:
                    baseDmg3 = 0.0;
            }
        }
        return baseDmg3 <= 0.0;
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
        var enumIndex: Int = Type.enumIndex(this.hitResult);
        switch (enumIndex) {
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
        if (this.lastHitTarget == null) {
            return 1;
        }
        var carrier: Entity = (this.carrier != null ? this.carrier : this.source);
        if (carrier != null) {
            var carrier2: Entity = (this.carrier != null ? this.carrier : this.source);
            var lastHitTarget2: Entity = this.lastHitTarget;
            if (lastHitTarget2 == null) {
                return carrier2.dir;
            }
            return ((lastHitTarget2.cx + lastHitTarget2.xr) * 24.0 < (carrier2.cx + carrier2.xr) * 24.0 ? -1 : 1);
        }
        if (this.source != null) {
            var source: Entity = this.source;
            var lastHitTarget3: Entity = this.lastHitTarget;
            if (lastHitTarget3 == null) {
                return source.dir;
            }
            return ((lastHitTarget3.cx + lastHitTarget3.xr) * 24.0 < (source.cx + source.xr) * 24.0 ? -1 : 1);
        }
        return -this.lastHitTarget.dir;
    }

    public function getFromX(): Null<Float> {
        var carrier: Entity = (this.carrier != null ? this.carrier : this.source);
        if (carrier != null) {
            var carrier2: Entity = (this.carrier != null ? this.carrier : this.source);
            return (carrier2.cx + carrier2.xr) * 24.0;
        }
        if (this.source != null) {
            var source: Entity = this.source;
            return (source.cx + source.xr) * 24.0;
        }
        return null;
    }

    public function getFromY(): Null<Float> {
        var carrier: Entity = (this.carrier != null ? this.carrier : this.source);
        if (carrier != null) {
            var carrier2: Entity = (this.carrier != null ? this.carrier : this.source);
            return (carrier2.cy + carrier2.yr) * 24.0 - carrier2.hei * 0.5;
        }
        if (this.source != null) {
            var source: Entity = this.source;
            return (source.cy + source.yr) * 24.0 - source.hei * 0.5;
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
        var className: String = (this.source == null ? null : Type.getClassName(Type.getClass(this.source)));
        var str: String = "Atk " + className + "->";
        var className2: String = (this.lastHitTarget == null ? null : Type.getClassName(Type.getClass(this.lastHitTarget)));
        var str2: String = str + className2;
        var str3: String = (this.carrier == null ? "" : " " + Type.getClassName(Type.getClass(this.carrier)));
        return str2 + str3 + ": " + this.finalDmg + " (" + Std.string(this.hitResult) + ", raw=" + this.rawFinalDmg + ", type=" + Std.string(this.dmgType) + ")";
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
