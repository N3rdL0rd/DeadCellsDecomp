// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import light.PointLight;

class SuspendedLight extends en.deco.SuspendedCage {
    public static var __eclids: Array<Int> = [43312, 8152, 23585, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.SuspendedLight);

    public var m_LightKind: String;
    public var m_Light: PointLight;
    public var m_Point: h2d.col.Point;
    public var glowName: String;
    public var glowSprite: HSprite;

    public function new(lvl: pr.Level, posX: Float, posY: Float, lightKind: String, glowName: String, chainName: String = "chainTile", botName: String = "chainBot", flipX: Bool = false, frame: Null<Int>) {
        super(lvl, posX, posY, chainName, botName, flipX, frame);
        this.m_LightKind = lightKind;
        this.m_Point = new h2d.col.Point();
        this.glowName = glowName;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.m_Light = this._level.lDisp.addDecoLight(this.posX, this.posY, this.m_LightKind);
        if (this.glowName != null) {
            var hSprite: HSprite = new HSprite(this._level.slib, this.glowName, 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.glowSprite = hSprite;
            var glowSpritePivot: SpritePivot = this.glowSprite.pivot;
            glowSpritePivot.centerFactorX = 0.5;
            glowSpritePivot.centerFactorY = 0.5;
            glowSpritePivot.usingFactor = true;
            glowSpritePivot.isUndefined = false;
            this.glowSprite.blendMode = h2d.BlendMode.Add;
            var glowSpriteColor: h3d.Vector = this.glowSprite.color;
            var m_LightColor: h3d.Vector = this.m_Light.color;
            glowSpriteColor.x = m_LightColor.x;
            glowSpriteColor.y = m_LightColor.y;
            glowSpriteColor.z = m_LightColor.z;
            glowSpriteColor.w = m_LightColor.w;
            this.dc.addChild(this.glowSprite);
            var loop2: AnimManager = this.glowSprite.get_anim().play(this.glowName, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.1;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var m_Point2: h2d.col.Point = this.m_Point;
        m_Point2.x = 0.0;
        m_Point2.y = 0.0;
        this.m_Point = this.dc.localToGlobal(this.m_Point);
        this.m_Point = this.m_Light.parent.globalToLocal(this.m_Point);
        var m_Light2: PointLight = this.m_Light;
        m_Light2.posChanged = true;
        m_Light2.x = this.m_Point.x;
        m_Light2.posChanged = true;
        m_Light2.y = this.m_Point.y;
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(Std.int(-12.0 + offset));
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.SuspendedLight.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.SuspendedLight.__clid;
    }
}
