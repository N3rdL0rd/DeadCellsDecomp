// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class OilSword extends tool.Cooldown.Weapon {
    public var wasHot: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(cinf2: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.owner._level.fx.playWeaponAnim(this.owner, super.get_curSkillInf(), super.get_curSkill().getCastSpeed(), null, (this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151)) ? super.get_curSkillInf().props.color : null), null);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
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
        this.owner._level.addAreaAffectS(this.owner.cx + this.owner.dir * 3, this.owner.cy, 5.0, 94, cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
        this.owner.addTickAreaAffectInFront(94, null, cast(super.get_curSkillInf().props.duration, Float), 0.0);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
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
        atk.setTag(2, this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151)));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            e.setAffectS(94, cast(super.get_curSkillInf().props.duration, Float), cast 0, null);
        }
        if (atk.isSuccess()) {
            if (this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
                this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_fire.wav", hxd.res.Sound); }) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, null, null, null);
            }
            if (e.affects[88].length > 0) {
                var ownerCd: tool.Cooldown;
                ownerCd = this.owner.cd;
                var n: Int;
                n = 1329594368 | (this.item.permanentId & 2097151);
                ownerCd._setF(n, cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
                super.setCritFeedback(this.itemInf.props.duration);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.wasHot && !this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
            this.owner.onBuffEnds();
        }
        this.wasHot = this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151));
    }

    public override function setWeaponGlow(): Void {
        if (this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: cast(this.itemInf.props.color, Int) });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
