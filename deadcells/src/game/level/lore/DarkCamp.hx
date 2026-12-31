// This file has been completely decompiled.
package level.lore;

import level.LevelAudio;
import level.LoreManager;
import level.Room;
import libs.Rand;
import libs.RandList;

class DarkCamp extends LoreManager {
    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        super.onCustomEvent(id, e);
        if (id == "fx") {
            var value: Null<Float> = 0.35;
            var value2: Null<Float> = 1.5;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this.get_fx().customMask(7099060, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            this.get_viewport().shakeS(0.4, 0.6, 5.0);
            var levelLAudio: LevelAudio = this.level.lAudio;
            var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/lore_room_quake.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var hero2: en.Hero = pr.Game.ME.hero;
            var hero3: en.Hero = pr.Game.ME.hero;
            levelLAudio.playEventAt(loadCache, (hero2.cx + hero2.xr) * 24.0 + 120.0, (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5, null, null, null);
        }
        if (id == "repop") {
            var rseed: Rand = new Rand(this.get_lMap().seed);
            var rlist: RandList = new RandList(rseed.random, cast null);
            rlist.add("Archer", 3);
            rlist.add("WormZombie", 4);
            rlist.add("Zombie", 10);
            var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
            for (pf in this.get_lMap().platforms) {
                if (pf.wid < 6) {
                    continue;
                }
                var n: Int = pf.left + 1;
                var n2: Int = pf.left + pf.wid - 1 - 1;
                var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed;
                var cx: Int = n + ((Std.int(seed) & 1073741823) : Int) % ((n2 - n + 1) : Int);
                var viewport: Viewport = this.get_viewport();
                var margin: Int = 100;
                var value3: Float = (cx + 0.5) * 24.0;
                var value4: Float = value3 - viewport.x;
                var value5: Float = (value4 < 0.0 ? -value4 : value4);
                var flag: Bool;
                if ((viewport.wid >> 1) + margin >= value5) {
                    var value6: Float = (pf.walkY : Int) * 24 - viewport.y;
                    flag = (value6 < 0.0 ? -value6 : value6) <= ((viewport.hei >> 1) + margin : Float);
                } else {
                    flag = false;
                }
                if (flag) {
                    continue;
                }
                mobs.push(en.Mob.create(rlist.draw(null), this.level, cx, pf.walkY, this.get_lMap().mobDmgTier));
            }
            if (mobs.length > 0) {
                var i: Int = 0;
                var seed2: Float = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed2;
                var n3: Int = 50 + ((Std.int(seed2) & 1073741823) : Int) % 26;
                while (i < n3) {
                    i++;
                    (rseed.arrayPick((cast mobs : Array<Dynamic>)) : en.Mob).addToLoot(LootType.GenericCell);
                }
            }
        }
    }
}
