// From deepnightLibs (dn/heaps/slib/HSprite.hx), Copyright (c) 2019 Sébastien Bénard, MIT License.
// Adapted to the version of Motion Twin's library that Dead Cells was built with.
package libs.heaps.slib;

import h2d.Drawable;
import libs.heaps.slib.*;
import libs.heaps.slib.SpriteLib;
import libs.MLib;
import shader.NormalMap;

#if !heaps
#error "Heaps required"
#end

class HSprite extends h2d.Drawable implements SpriteInterface {
	public var anim(get,never) : AnimManager;
	var _animManager : AnimManager;

	public var lib : SpriteLib;
	public var groupName : Null<String>;
	public var group : Null<LibGroup>;
	public var frame(default,null) : Int;
	public var frameData : Null<FrameData>;
	public var pivot : SpritePivot;
	public var destroyed : Bool;
	@:extern public var animAllocated : Bool;

	public var onAnimManAlloc : Null<AnimManager->Void>;
	public var onFrameChange : Null<Void->Void>;
	public var onPageChange : Null<Void->Void>;
	public var syncOnlyIfVisible : Bool;

	var rawTile  : h2d.Tile;
	var lastPage : Int;
	public var tile(get,never) : h2d.Tile;


	public function new(?l:SpriteLib, ?g:String, f=0, ?parent:h2d.Object) {
		super(parent);
		destroyed = false;

		pivot = new SpritePivot();
		lastPage = -1;
		syncOnlyIfVisible = true;

		if( l!=null )
			set(l, g, f);
		else
			setEmptyTexture();
	}

	override function toString() return "HSprite_"+groupName+"["+frame+"]";

	function get_anim() {
		if( _animManager==null ) {
			_animManager = new libs.heaps.slib.AnimManager(this);
			if( onAnimManAlloc!=null )
				onAnimManAlloc(_animManager);
		}

		return _animManager;
	}


	public inline function disposeAnimManager() {
		if( _animManager!=null ) {
			_animManager.destroy();
			_animManager = null;
		}
	}

	public inline function setPos(x:Float, y:Float) setPosition(x,y);

	public function setTexture(t : h3d.mat.Texture) {
		rawTile = h2d.Tile.fromTexture(t);
	}

	public function setEmptyTexture() {
		rawTile = h2d.Tile.fromColor(0x80FF00,4,4);
	}

	public inline function set( ?l:SpriteLib, ?g:String, frame=0, stopAllAnims=false ) {
		if( l!=null ) {
			// Update internal tile
			if ( l.pages==null || l.pages.length == 0 )
				throw "sprite sheet has no backing texture, please generate one";

			// Reset existing frame data
			if( g==null ) {
				groupName = null;
				group = null;
				frameData = null;
			}

			// Register SpriteLib
			if( allocated && lib != null )
				lib.removeChild(this);
			lib = l;
			if( allocated )
				lib.addChild(this);
			if( pivot.isUndefined )
				setCenterRatio(lib.defaultCenterX, lib.defaultCenterY);
		}

		if( g!=null && g!=groupName )
			groupName = g;

		if( isReady() ) {
			if( stopAllAnims && _animManager!=null )
				anim.stopWithoutStateAnims();

			group = lib.getGroup(groupName);
			frameData = lib.getFrameData(groupName, frame);
			if( frameData==null )
				throw 'Unknown frame: $groupName($frame)';

			if (rawTile == null) rawTile = lib.pages[frameData.page].clone();
			else rawTile.setTexture(lib.pages[frameData.page].getTexture());
			if( lastPage != frameData.page && onPageChange!=null )
				onPageChange();
			lastPage = frameData.page;
			setFrame(frame);
		}
		else
			setEmptyTexture();
	}

	public inline function setRandom(?l:SpriteLib, g:String, rndFunc:Int->Int) {
		set(l, g, lib.getRandomFrame(g, rndFunc));
	}

	public inline function setRandomFrame(?rndFunc:Int->Int) {
		if( isReady() )
			setRandom(groupName, rndFunc==null ? Std.random : rndFunc);
	}

	public inline function isGroup(k) {
		return groupName==k;
	}

	public inline function is(k, ?f=-1) return groupName==k && (f<0 || frame==f);

	public inline function isReady() {
		return !destroyed && lib!=null && groupName!=null;
	}

	public function setFrame(f:Int) {
		var old = frame;
		frame = f;

		if( isReady() ) {
			var prev = frameData;
			frameData = lib.getFrameData(groupName, frame);
			if( frameData==null )
				throw 'Unknown frame: $groupName($frame)';

			if( lastPage != frameData.page ) {
				rawTile.setTexture(lib.pages[frameData.page].getTexture());
				lastPage = frameData.page;
				if( onPageChange!=null )
					onPageChange();
			}

			if( onFrameChange!=null )
				onFrameChange();
		}
	}

	public function fitToBox(w:Float, ?h:Null<Float>, ?useFrameDataRealSize=false) {
		if( useFrameDataRealSize && frameData!=null )
			setScale( MLib.fmin( w/frameData.realWid, (h==null?w:h)/frameData.realHei ) );
		else
			setScale( MLib.fmin( w/tile.width, (h==null?w:h)/tile.height ) );
	}

	public inline function setPivotCoord(x:Float, y:Float) {
		pivot.setCoord(x, y);
	}

	public inline function setCenterRatio(xRatio:Float, yRatio:Float) {
		pivot.setCenterRatio(xRatio, yRatio);
	}

	public inline function totalFrames() {
		return group.frames.length;
	}

	public function addOrUpdateNormalMapTexture(normalMapTexture:h3d.mat.Texture) {
		var normalMapShader = getShader(NormalMap);
		if( normalMapShader==null ) {
			normalMapShader = new NormalMap(normalMapTexture);
			normalMapShader.scale.set(scaleX<0 ? -1 : 1, 1, 1, 1);
			addShader(normalMapShader);
		}
		else if( normalMapShader.texture.id!=normalMapTexture.id )
			normalMapShader.texture = normalMapTexture;
		else
			tool.log.LogUtils.logWarning("Trying to add an already registered normal map texture on sprite " + groupName + ".", cast { fileName: "libs/heaps/slib/HSprite.hx", lineNumber: 218, className: "libs.heaps.slib.HSprite", methodName: "addOrUpdateNormalMapTexture" });
	}

	public inline function colorize(col:UInt, ?alpha=1.0) {
		color.setColor(libs.misc.Color.addAlphaF(col, alpha));
	}
	public inline function uncolorize() {
		color.set(1,1,1,1);
	}

	override function onAdd(){
		super.onAdd();

		destroyed = false;

		if( lib != null )
			lib.addChild( this );
	}

	override function onRemove() {
		super.onRemove();

		destroyed = true;

		if( lib!=null )
			lib.removeChild(this);

		disposeAnimManager();
	}


	override function getBoundsRec( relativeTo, out, forSize ) {
		super.getBoundsRec(relativeTo, out, forSize);
		if( frameData!=null ) {
			var realWid : Float = frameData.realWid;
			var realHei : Float = frameData.realHei;
			var dx = 0;
			var dy = 0;
			if( pivot.isUsingCoord() ) {
				dx = -Std.int(pivot.coordX);
				dy = -Std.int(pivot.coordY);
			}
			else if( pivot.isUsingFactor() ) {
				dx = -Std.int(realWid * pivot.centerFactorX);
				dy = -Std.int(realHei * pivot.centerFactorY);
			}
			addBounds(relativeTo, out, dx, dy, frameData.realWid, frameData.realHei);
		}
		else
			addBounds(relativeTo, out, tile.dx, tile.dy, tile.width, tile.height);
	}

	inline function get_tile() {
		var offset : h2d.col.IPoint;
		if( isReady() && frameData!=null ) {
			var fd = frameData;
			rawTile.setPosition(fd.x, fd.y);
			rawTile.setSize(fd.wid, fd.hei);
			var realX : Float = fd.realX;
			var realY : Float = fd.realY;
			var realWid : Float = fd.realWid;
			var realHei : Float = fd.realHei;

			// Apply pivot
			offset = new h2d.col.IPoint();
			if( pivot.isUsingCoord() ) {
				offset.x = -Std.int(pivot.coordX + realX);
				offset.y = -Std.int(pivot.coordY + realY);
			}
			else if( pivot.isUsingFactor() ) {
				offset.x = -Std.int(realWid*pivot.centerFactorX + realX);
				offset.y = -Std.int(realHei*pivot.centerFactorY + realY);
			}
		} else {
			var rawTileWidth : Float = rawTile.width;
			var rawTileHeight : Float = rawTile.height;
			offset = new h2d.col.IPoint();
			if( pivot.isUsingCoord() ) {
				offset.x = -Std.int(pivot.coordX);
				offset.y = -Std.int(pivot.coordY);
			}
			else if( pivot.isUsingFactor() ) {
				offset.x = -Std.int(rawTileWidth*pivot.centerFactorX);
				offset.y = -Std.int(rawTileHeight*pivot.centerFactorY);
			}
		}
		rawTile.dx = offset.x;
		rawTile.dy = offset.y;
		return rawTile;
	}

	override function draw( ctx : h2d.RenderContext ) {
		emitTile(ctx, tile);
	}

	override function sync(ctx:h2d.RenderContext) {
		if( syncOnlyIfVisible && !visible )
			return;
		super.sync(ctx);
		if( _animManager!=null )
			anim.update( !Math.isNaN(SpriteLib.TMOD) ? SpriteLib.TMOD : ctx.elapsedTime*hxd.Timer.wantedFPS );
	}
}
