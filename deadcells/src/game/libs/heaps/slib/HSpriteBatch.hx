// From deepnightLibs (dn/heaps/slib/HSpriteBatch.hx), Copyright (c) 2019 Sébastien Bénard, MIT License.
// Adapted to the version of Motion Twin's library that Dead Cells was built with.
package libs.heaps.slib;
import h2d.SpriteBatch.BatchElement;

@:access(h2d.BatchElement)
class HSpriteBatch extends h2d.SpriteBatch {
	public var syncOnlyIfVisible : Bool;

	public function new(t:h2d.Tile, ?parent:h2d.Object) {
		super(t, parent);
		syncOnlyIfVisible = true;
	}

	override function onAdd(){
		super.onAdd();
		var c = first;
		while( c != null ){
			if( Std.is(c,HSpriteBE) )
				(cast c:HSpriteBE).onAdd();
			c = c.next;
		}
	}

	override function onRemove(){
		super.onRemove();
		var c = first;
		while( c != null ){
			if( Std.is(c,HSpriteBE) )
				(cast c:HSpriteBE).onRemove();
			c = c.next;
		}
	}

	override function add( e : BatchElement, before=false ){
		e = super.add(e,before);
		if( allocated && Std.is(e,HSpriteBE) )
			(cast e:HSpriteBE).onAdd();
		return e;
	}

	override function delete( e : BatchElement ){
		super.delete(e);
		if( allocated && Std.is(e,HSpriteBE) )
			(cast e:HSpriteBE).onRemove();
	}

	override function sync(ctx:h2d.RenderContext) {
		if( syncOnlyIfVisible && !visible )
			return;
		super.sync(ctx);
	}

}