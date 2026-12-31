// From deepnightLibs (dn/heaps/HParticle.hx), Copyright (c) 2019 Sébastien Bénard, MIT License.
// Adapted to the version of Motion Twin's library that Dead Cells was built with.
package libs.heaps;

#if !heaps
#error "heaps is required for HParticle"
#end

import libs.MLib;
import h2d.Tile;
import h2d.SpriteBatch;
import libs.misc.Lib;
import libs.heaps.slib.SpriteLib;

@:native("libs.heaps._HParticle.HParticleNode")
class HParticleNode {
	public var p: HParticle;
	public var prev: HParticleNode;
	public var next: HParticleNode;

	public function new(p: HParticle) {
		this.next = null;
		this.prev = null;
		this.p = p;
	}

	public function unlink(): Void {
		this.prev.next = this.next;
		this.next.prev = this.prev;
		this.prev = null;
		this.next = null;
	}

	public function insertBefore(newNext: HParticleNode): Void {
		var newPrev: HParticleNode = newNext.prev;
		newNext.prev = this;
		newPrev.next = this;
		this.prev = newPrev;
		this.next = newNext;
	}
}


@:native("libs.heaps._HParticle.HParticleList")
class HParticleList {
	public var head: HParticleNode;
	public var tail: HParticleNode;

	public function new() {
		this.head = new HParticleNode(null);
		this.tail = new HParticleNode(null);
		this.head.next = this.tail;
		this.tail.prev = this.head;
	}

	public function first(): HParticleNode {
		return this.head.next;
	}

	public function last(): HParticleNode {
		return this.tail.prev;
	}

	public function isEmpty(): Bool {
		return this.head.next == this.tail;
	}
}

class ParticlePool {
	public var size: Int;
	public var nalloc: Int;
	public var busyList_DontKillEarly: HParticleList;
	public var busyList_Killable: HParticleList;
	public var freeList: HParticleList;
	public var excessAllocs: Int;
	public var oldAllocId: Null<Int>;
	public var particleLimiterPass: Int;
	public var particleLimiterBlock: Int;
	public var particleLimiterCount: Int;

	public function new(tile: h2d.Tile, count: Int, fps: Int) {
		this.particleLimiterCount = 0;
		this.size = count;
		this.nalloc = 0;
		this.busyList_DontKillEarly = new HParticleList();
		this.busyList_Killable = new HParticleList();
		this.freeList = new HParticleList();
		var size2: Int = this.size;
		for (i in 0...size2) {
			var p: HParticle;
			p = @:privateAccess new HParticle(this, tile.clone(), fps);
			var pPoolNode: HParticleNode;
			pPoolNode = p.poolNode;
			p.poolNode.insertBefore(this.freeList.tail);
			p.poolIdx = i;
		}
		this.excessAllocs = 0;
	}

	public function alloc(sb: h2d.SpriteBatch, fxTile: tool.FxTileCache.FxTile, x: Float, y: Float, bDontKillEarly: Bool = false, pos: { var __alloc: Int; }, emptyTile: tool.FxTileCache.FxTile, ignoreParticleLimit: Bool = false, gravityFactor: Float = 1.0): HParticle {
		var node: HParticleNode;
		var t: h2d.Tile = fxTile.tile;
		this.particleLimiterPass = Main.ME.options.particleLimiterPass;
		this.particleLimiterBlock = Main.ME.options.particleLimiterBlock;
		if (this.particleLimiterBlock > 0 && emptyTile != null && fxTile.id >= 0 && !ignoreParticleLimit) {
			if (this.particleLimiterPass <= 0) {
				t = emptyTile.tile;
			} else {
				this.particleLimiterCount++;
				if (this.oldAllocId != null && this.oldAllocId == fxTile.id) {
					if (this.particleLimiterPass < this.particleLimiterCount) {
						t = emptyTile.tile;
					}
					if (this.particleLimiterCount >= this.particleLimiterPass + this.particleLimiterBlock) {
						this.oldAllocId = null;
					}
				} else {
					this.oldAllocId = fxTile.id;
					this.particleLimiterCount = 0;
				}
			}
		}
		if (this.nalloc < this.size) {
			node = this.freeList.last();
			this.nalloc++;
		} else {
			if (this.busyList_Killable.isEmpty()) {
				node = this.busyList_DontKillEarly.first();
			} else {
				node = this.busyList_Killable.first();
			}
			if (node.p.onKill != null) {
				node.p.onKill();
			}
			this.excessAllocs++;
		}
		node.unlink();
		if (bDontKillEarly) {
			node.insertBefore(this.busyList_DontKillEarly.tail);
		} else {
			node.insertBefore(this.busyList_Killable.tail);
		}
		@:privateAccess node.p.reset(sb, t, x, y, gravityFactor);
		return node.p;
	}

	public function free(p: HParticle): Void {
		if (this.size <= 0) {
			return;
		}
		var node: HParticleNode = p.poolNode;
		node.unlink();
		node.insertBefore(this.freeList.tail);
		this.nalloc--;
	}

	public inline function getAllocateds(): Int {
		return this.nalloc;
	}

	public function killAll(): Void {
		var l: HParticleList = this.busyList_DontKillEarly;
		var p: HParticle;
		while (!l.isEmpty()) {
			p = l.first().p;
			if (p.onKill != null) {
				p.onKill();
			}
			@:privateAccess p.reset(null, null);
			p.visible = false;
			this.free(p);
		}
		l = this.busyList_Killable;
		while (!l.isEmpty()) {
			p = l.first().p;
			if (p.onKill != null) {
				p.onKill();
			}
			@:privateAccess p.reset(null, null);
			p.visible = false;
			this.free(p);
		}
	}

	public function dispose(): Void {
		var disposeList: ((HParticleList) -> Void) = function(L: HParticleList) {
		while (!L.isEmpty()) {
			var node: HParticleNode = L.first();
			@:privateAccess node.p.dispose();
			node.unlink();
			this.size--;
		}
	};
		disposeList(this.busyList_DontKillEarly);
		disposeList(this.busyList_Killable);
		disposeList(this.freeList);
		this.nalloc = 0;
	}

	public function update(tmod:Float, ?updateCb:HParticle->Void) {
		var l = busyList_DontKillEarly;
		var node = l.first();
		while( node != l.tail ) {
			var next = node.next;
			var p = node.p;
			@:privateAccess p.updatePart(tmod);
			if( !p.killed && updateCb!=null )
				updateCb( p );
			node = next;
		}

		l = busyList_Killable;
		node = l.first();
		while( node != l.tail ) {
			var next = node.next;
			var p = node.p;
			@:privateAccess p.updatePart(tmod);
			if( !p.killed && updateCb!=null )
				updateCb( p );
			node = next;
		}

		excessAllocs = 0;
	}
}


class Emitter {
	public var id : Null<String>;
	public var x : Float;
	public var y : Float;
	public var wid : Float;
	public var hei : Float;
	public var cd : libs.Cooldown;
	public var delayer : libs.Delayer;
	public var activeCond : Null<Void->Bool>;
	public var active(default,set) : Bool;
	public var dt : Float;
	public var destroyed(default,null) : Bool;
	public var tickS : Float;
	public var padding : Int;

	public var top(get,never) : Float;  inline function get_top() return y;
	public var bottom(get,never) : Float;  inline function get_bottom() return y+hei-1;
	public var left(get,never) : Float;  inline function get_left() return x;
	public var right(get,never) : Float;  inline function get_right() return x+wid-1;
	var permanent = true;

	public function new(?id:String, fps:Int) {
		tickS = 0;
		this.id = id;
		destroyed = false;
		x = y = 0;
		wid = hei = 0;
		padding = 0;
		active = true;

		delayer = new libs.Delayer(fps);
		cd = new libs.Cooldown(fps);
	}

	public inline function setPosition(x,y, ?w, ?h) {
		this.x = x;
		this.y = y;
		if( w!=null ) wid = w;
		if( h!=null ) hei = h;
		if( h==null && w!=null ) hei = w;
	}

	public inline function setSize(w, h) {
		wid = w;
		hei = h;
	}

	public inline function setDurationS(t:Float) {
		cd.setS("emitterLife", t);
		permanent = false;
	}

	public dynamic function onActivate() {}
	public dynamic function onDeactivate() {}
	public dynamic function onUpdate() {}
	public dynamic function onDispose() {}

	inline function set_active(v:Bool) {
		if( v==active || destroyed )
			return active;

		active = v;
		if( active )
			onActivate();
		else
			onDeactivate();
		return active;
	}

	public function dispose() {
		if( destroyed )
			return;

		destroyed = true;
		cd.destroy();
		delayer.destroy();
		onDispose();
		activeCond = null;
		cd = null;
	}

	public function update(tmod:Float) {
		if( activeCond!=null )
			active = activeCond();
		if( !active || destroyed )
			return;

		dt = tmod;
		cd.update(tmod);
		delayer.update(tmod);

		if( tickS<=0 || !cd.hasSetS("emitterTick", tickS) )
			onUpdate();

		if( !permanent && !cd.has("emitterLife") )
			dispose();
	}
}


class HParticle extends BatchElement {
	public static var DEFAULT_BOUNDS : h2d.col.Bounds = null;

	var pool					: ParticlePool;
	var poolNode				: HParticleNode;
	public var poolIdx(default,null)	: Int;
	public var dx				: Float;
	public var dy				: Float;
	public var da				: Float; // alpha
	public var ds				: Float; // scale
	public var dsX				: Float; // scale
	public var dsY				: Float; // scale
	public var dsFrict			: Float;
	public var scaleMul			: Float;
	public var scaleXMul		: Float;
	public var scaleYMul		: Float;
	public var dr				: Float;
	public var frict(get,set)	: Float;
	public var frictX			: Float;
	public var frictY			: Float;
	public var gx				: Float;
	public var gy				: Float;
	public var bounceMul		: Float;
	public var bounds			: Null<h2d.col.Bounds>;
	public var groundY			: Float;
	public var groupId			: Null<String>;
	public var fadeOutSpeed		: Float;
	public var maxAlpha(default,set): Float;
	public var alphaFlicker		: Float;
	public var gravityFactor	: Float = 1.0;

	public var lifeS(never,set)	: Float;
	public var lifeF(never,set)	: Float;
	var rLifeF					: Float;
	var maxLifeF				: Float;
	public var remainingLifeS(get,never)	: Float;
	public var curLifeRatio(get,never)		: Float; // 0(start) -> 1(end)

	public var delayS(get, set)		: Float;
	public var delayF(default, set)	: Float;

	public var onStart			: Null<Void->Void>;
	public var onBounce			: Null<Void->Void>;
	public var onUpdate			: Null<HParticle->Void>;
	public var onKill			: Null<Void->Void>;

	public var pixel			: Bool;
	public var killOnLifeOut	: Bool;
	public var killed			: Bool;

	public var userData : Dynamic;

	var fromColor : Int;
	var toColor : Int;
	var dColor : Float;
	var rColor : Float;

	public var data0 : Float;
	public var data1 : Float;
	public var data2 : Float;
	public var data3 : Float;
	public var data4 : Float;
	public var data5 : Float;
	public var data6 : Float;
	public var data7 : Float;

	var fps : Int;
	public var batchGroup : SpriteBatchGroup = null;

	private function new(p:ParticlePool, tile:Tile, fps:Int, x:Float=0., y:Float=0.) {
		super(tile);
		this.fps = fps;
		pool = p;
		poolNode = new HParticleNode(this);
		poolIdx = -1;
		reset(null, null, x,y);
		initAsKilled();
	}


	var animLib : Null<SpriteLib>;
	var animId : Null<String>;
	var animCursor : Float;
	var animXr : Float;
	var animYr : Float;
	var animLoop : Bool;
	var animStop : Bool;
	public var animSpd : Float;
	public function playAnimAndKill(lib:SpriteLib, k:String, spd=1.0) {
		animLib = lib;
		animId = k;
		animCursor = 0;
		animLoop = false;
		animStop = false;
		animSpd = spd;
		applyAnimFrame();
	}
	public function playAnimLoop(lib:SpriteLib, k:String, spd=1.0) {
		animLib = lib;
		animId = k;
		animCursor = 0;
		animLoop = true;
		animStop = false;
		animSpd = spd;
		applyAnimFrame();
	}
	public function playAnimAndStop(lib:SpriteLib, k:String, spd=1.0) {
		animLib = lib;
		animId = k;
		animCursor = 0;
		animLoop = false;
		animStop = true;
		animSpd = spd;
		applyAnimFrame();
	}


	public function setAnimSpeed(spd:Float) {
		animSpd = spd;
		return this;
	}

	public function setAnimDuration(d:Float) {
		var frame = 0;
		if( animLib!=null )
			animSpd = animLib.countFrames(animId) * (1.0 / d / 30.0);
		return this;
	}

	public inline function setScale(v:Float) scale = v;
	public inline function setPosition(x:Float, y:Float) {
		this.x = x;
		this.y = y;
	}


	function reset(sb:Null<SpriteBatch>, ?tile:Tile, x:Float=0., y:Float=0., gravityFactor:Float=1.0) {
		if( tile!=null ) @:access(h2d.Tile) {
			this.t.x = tile.x;
			this.t.y = tile.y;
			this.t.width = tile.width;
			this.t.height = tile.height;
			this.t.dx = tile.dx;
			this.t.dy = tile.dy;
			this.t.innerTex = tile.innerTex;
			this.t.u = tile.u;
			this.t.u2 = tile.u2;
			this.t.v = tile.v;
			this.t.v2 = tile.v2;
		}

		setPosition(x,y);

		if( batch!=sb ) {
			if( batch!=null )
				remove();
			if( sb!=null )
				sb.add(this);
		}

		data0 = data1 = data2 = data3 = data4 = data5 = data6 = data7 = Math.NaN;
		animId = null;
		animLib = null;
		uncolorize();
		visible = true;
		rotation = 0;
		scale = 1;
		alpha = 1;
		scaleMul = 1;
		scaleXMul = scaleYMul = 1;
		dsFrict = 1;
		alphaFlicker = 0;
		fromColor = 0x0;
		dColor = rColor = Math.NaN;

		setCenterRatio(0.5, 0.5);
		killed = false;
		maxAlpha = 1;
		dx = dy = da = dr = ds = dsX = dsY = 0;
		gx = gy = 0;
		frictX = frictY = 1;
		fadeOutSpeed = 0.1;
		bounceMul = 0.85;
		delayS = 0;
		lifeS = 1;
		pixel = false;
		bounds = DEFAULT_BOUNDS;
		killOnLifeOut = false;
		groundY = Math.NaN;
		groupId = null;
		this.gravityFactor = gravityFactor;

		onStart = null;
		onKill = null;
		onBounce = null;
		onUpdate = null;
	}



	public function colorAnimS(from:Int, to:Int, t:Float) {
		fromColor = from;
		toColor = to;
		dColor = 1/(t*fps);
		rColor = 0;
	}


	public inline function rnd(min,max,sign=false) return Lib.rnd(min,max,sign);
	public inline function irnd(min,max,sign=false) return Lib.irnd(min,max,sign);

	inline function set_maxAlpha(v) {
		if( alpha>v )
			alpha = v;
		maxAlpha = v;
		return v;
	}

	public inline function setCenterRatio(xr:Float, yr:Float) {
		t.setCenterRatio(xr,yr);
		animXr = xr;
		animYr = yr;
	}
	inline function set_frict(v) return frictX = frictY = v;
	inline function get_frict() return ( frictX + frictY ) * 0.5;


	public inline function uncolorize() r = g = b = 1;

	public inline function colorize(c:UInt, ratio=1.0) {
		libs.misc.Color.colorizeBatchElement(this, c, ratio);
	}

	public function fade(targetAlpha:Float, fadeInSpd=1.0, fadeOutSpd=1.0) {
		this.alpha = 0;
		maxAlpha = targetAlpha;
		da = targetAlpha*0.1*fadeInSpd;
		fadeOutSpeed = targetAlpha*0.1*fadeOutSpd;
	}

	public function setFadeS(targetAlpha:Float, fadeInDurationS:Float, fadeOutDurationS:Float) {
		this.alpha = 0;
		maxAlpha = targetAlpha;
		if( fadeInDurationS<=0 )
			alpha = maxAlpha;
		else
			da = targetAlpha / (fadeInDurationS*fps);
		if( fadeOutDurationS<=0 )
			fadeOutSpeed = 99;
		else
			fadeOutSpeed = targetAlpha / (fadeOutDurationS*fps);
	}

	public function fadeIn(alpha:Float, spd:Float) {
		this.alpha = 0;
		maxAlpha = alpha;
		da = spd;
	}

	function toString() {
		return 'HPart@$x,$y (lifeS=$remainingLifeS)';
	}

	public function clone() : HParticle {
		var s = new haxe.Serializer();
		s.useCache = true;
		s.serialize(this);
		return haxe.Unserializer.run( s.toString() );
	}

	inline function set_delayS(d:Float):Float {
		delayF = d*fps;
		return d;
	}
	inline function get_delayS() return delayF/fps;

	inline function set_delayF(d:Float):Float {
		d = MLib.fmax(0,d);
		visible = !killed && d <= 0;
		return delayF = d;
	}

	function set_lifeS(v:Float) {
		rLifeF = maxLifeF = MLib.fmax(fps*v,0);
		return v;
	}

	function set_lifeF(v:Float) {
		rLifeF = maxLifeF = MLib.fmax(v,0);
		return v;
	}


	public inline function mulLife(f:Float) {
		rLifeF*=f;
	}

	inline function get_remainingLifeS() return rLifeF/fps;
	inline function get_curLifeRatio() return 1-rLifeF/maxLifeF; // 0(start) -> 1(end)

	function initAsKilled() {
		if( killed )
			return;

		alpha = 0;
		lifeS = 0;
		delayS = 0;
		killed = true;
		visible = false;
	}

	public function kill() {
		if( killed )
			return;

		if( onKill!=null ) {
			var cb = onKill;
			onKill = null;
			cb();
		}

		initAsKilled();

		if( pool!=null )
			@:privateAccess pool.free(this);
	}

	function dispose() {
		remove();
		bounds = null;
		pool = null;
		poolNode = null;
	}

	public inline function isAlive() {
		return rLifeF>0;
	}

	public inline function getSpeed() {
		return Math.sqrt( dx*dx + dy*dy );
	}

	public inline function sign() {
		return Std.random(2)*2-1;
	}

	public inline function randFloat(f:Float) {
		return Std.random( Std.int(f*10000) ) / 10000;
	}

	public inline function moveAng(a:Float, spd:Float) {
		dx = Math.cos(a)*spd;
		dy = Math.sin(a)*spd;
	}

	public inline function moveTo(x:Float,y:Float, spd:Float) {
		var a = Math.atan2(y-this.y, x-this.x);
		dx = Math.cos(a)*spd;
		dy = Math.sin(a)*spd;
	}

	public inline function moveAwayFrom(x:Float,y:Float, spd:Float) {
		var a = Math.atan2(y-this.y, x-this.x);
		dx = -Math.cos(a)*spd;
		dy = -Math.sin(a)*spd;
	}

	public inline function getMoveAng() {
		return Math.atan2(dy,dx);
	}


	inline function applyAnimFrame() {
		var f = animLib.getAnim(animId)[Std.int(animCursor)];
		var fd = animLib.getFrameData(animId, f);
		var tile = animLib.getTile( animId, f );
		if( batchGroup!=null && t.getTexture()!=tile.getTexture() ) {
			var currentFrameSpriteBatch = batchGroup.getObjectFromTile(tile);
			if( currentFrameSpriteBatch!=null ) {
				if( batch!=null )
					remove();
				currentFrameSpriteBatch.add(this);
				t.setTexture(tile.getTexture());
			}
		}
		t.setPosition(tile.x, tile.y);
		t.setSize(tile.width, tile.height);
		t.dx = -Std.int(fd.realWid * animXr + fd.realX);
		t.dy = -Std.int(fd.realHei * animYr + fd.realY);
	}

	public function resetAnimCursor() animCursor = 0;

	public inline function optimPow(v:Float, p:Float) {
		return (p==1||v==0||v==1) ? v : Math.pow(v,p);
	}

	inline function updatePart(tmod:Float) {
		delayF -= tmod;
		if( delayF<=0 && !killed ) {
			if( onStart!=null ) {
				var cb = onStart;
				onStart = null;
				cb();
			}

			// Anim
			if( animId!=null ) {
				applyAnimFrame();
				animCursor+=animSpd*tmod;
				if( animCursor>=animLib.getAnim(animId).length ) {
					if( animLoop )
						animCursor-=animLib.getAnim(animId).length;
					else if (animStop) {
						animId = null;
						animLib = null;
					} else {
						animId = null;
						animLib = null;
						animCursor = 0;
						kill();
					}
				}
			}

			if( !killed ) {
				// gravité
				dx += gx * tmod;
				dy += gy * tmod * gravityFactor;

				// mouvement
				x += dx * tmod;
				y += dy * tmod;

				// friction
				if( frictX==frictY ){
					var frictTmod = optimPow(frictX, tmod);
					dx *= frictTmod;
					dy *= frictTmod;
				}else{
					dx *= optimPow(frictX, tmod);
					dy *= optimPow(frictY, tmod);
				}

				// Ground
				if( !Math.isNaN(groundY) && dy>0 && y>=groundY ) {
					dy = -dy*bounceMul;
					y = groundY-1;
					if( onBounce!=null )
						onBounce();
				}

				if( !killed ) { // can be killed in onBounce
					rotation += dr * tmod;
					scaleX += (ds+dsX) * tmod;
					scaleY += (ds+dsY) * tmod;
					var scaleMulTmod = optimPow(scaleMul, tmod);
					scaleX *= scaleMulTmod;
					scaleX *= optimPow(scaleXMul, tmod);
					scaleY *= scaleMulTmod;
					scaleY *= optimPow(scaleYMul, tmod);
					ds     *= optimPow(dsFrict, tmod);
					dsX    *= optimPow(dsFrict, tmod);
					dsY    *= optimPow(dsFrict, tmod);

					// Color animation
					if( !Math.isNaN(rColor) ) {
						rColor = MLib.fclamp(rColor+dColor*tmod, 0, 1);
						colorize( libs.misc.Color.interpolateInt(fromColor, toColor, rColor) );
					}

					// Fade in
					if ( rLifeF > 0 && da != 0 ) {
						alpha += da * tmod;
						if( alpha>maxAlpha ) {
							da = 0;
							alpha = maxAlpha;
						}
					}

					rLifeF -= tmod;

					// Fade out (life)
					if( rLifeF <= 0 )
						alpha -= fadeOutSpeed * tmod;
					else if( alphaFlicker>0 )
						alpha = MLib.fclamp( alpha + rnd(0, alphaFlicker, true), 0, maxAlpha );

					// Death
					if( rLifeF <= 0 && (alpha <= 0 || killOnLifeOut) ||
					  bounds != null && !(x >= bounds.xMin && x < bounds.xMax && y >= bounds.yMin && y < bounds.yMax) )
						kill();
					else if( onUpdate!=null )
						onUpdate(this);
				}
			}

		}
	}

	public function setBatchGroup(spriteBatchGroup:SpriteBatchGroup) {
		batchGroup = spriteBatchGroup;
	}
}
