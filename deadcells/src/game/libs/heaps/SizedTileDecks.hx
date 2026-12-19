// This file has been completely decompiled.
package libs.heaps;

import libs.RandDeck;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;

abstract SizedTileDecks(Array<SizedTileDeck>) from Array<SizedTileDeck> to Array<SizedTileDeck> {
    public static function fromGroup(slib: SpriteLib, k: String, px: Null<Float>, py: Null<Float>, rnd: ((Int) -> Int)): Array<SizedTileDeck> {
        var map: haxe.ds.IntMap<SizedTileDeck> = new haxe.ds.IntMap<SizedTileDeck>();
        var group: LibGroup;
        if (k == null) {
            group = slib.currentGroup;
        } else {
            group = slib.groups.get(k);
        }
        if (group == null) {
            return ([] : Array<SizedTileDeck>);
        }
        var framesLength: Int = group.frames.length;
        var deck: SizedTileDeck;
        for (f in 0...framesLength) {
            var fd: FrameData;
            fd = group.frames[f];
            if (fd == null) {
                continue;
            }
            var key: Int;
            key = fd.realWid << 16 | fd.realHei;
            deck = map.get(key);
            if (deck == null) {
                deck = new SizedTileDeck(fd.realWid, fd.realHei, rnd);
                map.set(key, deck);
            }
            deck.push(slib.getTile(k, f, px, py, null));
        }
        var var44: Array<SizedTileDeck> = ([] : Array<SizedTileDeck>);
        var deck1: { function hasNext(): Bool; function next(): SizedTileDeck; } = map.iterator();
        while (deck1.hasNext()) {
            deck = deck1.next();
            var44.push(deck);
        }
        var decks: Array<SizedTileDeck> = var44;
        for (d in decks) {
            d.shuffle();
        }
        return decks;
    }
    public function getBestFit(wid: Int, hei: Int): { var hei: Int; var tile: h2d.Tile; var wid: Int; } {
        var bestScore: Float = Math.POSITIVE_INFINITY;
        var bestDeck: SizedTileDeck = null;
        for (d in this) {
            if (wid >= d.wid && hei >= d.hei) {
                var score: Int;
                score = wid - d.wid + (hei - d.hei);
                if (score < bestScore) {
                    bestScore = score;
                    bestDeck = d;
                }
            }
        }
        if (bestDeck == null) {
            return null;
        }
        return { tile: bestDeck.pop(), wid: bestDeck.wid, hei: bestDeck.hei };
    }

}

class SizedTileDeck extends RandDeck {
    public var wid: Int;
    public var hei: Int;

    public function new(wid: Int, hei: Int, rnd: ((Int) -> Int)) {
        super(rnd);
        this.wid = wid;
        this.hei = hei;
    }
}
