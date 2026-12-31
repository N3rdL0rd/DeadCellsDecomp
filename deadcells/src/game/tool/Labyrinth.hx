// This file has been completely decompiled.
package tool;

import libs.Rand;

class Labyrinth {
    public var nodes: Array<tool.Labyrinth.LabyrinthNode>;
    public var width: Int;
    public var height: Int;
    public var startNode: tool.Labyrinth.LabyrinthNode;
    public var endNode: tool.Labyrinth.LabyrinthNode;

    public function new(width: Int, height: Int, startCoords: Array<Int>, endCoords: Array<Int>) {
        this.width = width;
        this.height = height;
        var nodes: Array<tool.Labyrinth.LabyrinthNode> = ([] : Array<tool.Labyrinth.LabyrinthNode>);
        for (x in 0...width) {
            for (y in 0...height) {
                nodes.push(new tool.Labyrinth.LabyrinthNode(x, y, this));
            }
        }
        this.nodes = nodes;
        var node: tool.Labyrinth.LabyrinthNode = (startCoords == null ? this.getNode(0, 0) : this.getNode(startCoords[0], startCoords[1]));
        this.startNode = node;
        var node2: tool.Labyrinth.LabyrinthNode = (endCoords == null ? this.getNode(width - 1, height - 1) : this.getNode(endCoords[0], endCoords[1]));
        this.endNode = node2;
        if (this.startNode == null) {
            this.startNode = this.getNode(0, 0);
        }
        if (this.endNode == null) {
            this.endNode = this.getNode(width - 1, height - 1);
        }
    }

    public function getNode(x: Int, y: Int): tool.Labyrinth.LabyrinthNode {
        var ret: Array<tool.Labyrinth.LabyrinthNode> = ([] : Array<tool.Labyrinth.LabyrinthNode>);
        for (node in this.nodes) {
            if (node.x == x && node.y == y) {
                ret.push(node);
            }
        }
        if (ret.length != 1) {
            return null;
        }
        return ret[0];
    }

    public function buildGraph(rseed: Rand): Void {
        for (n in this.nodes) {
            n.parent = null;
            n.children = ([] : Array<tool.Labyrinth.LabyrinthNode>);
        }
        var connected: Array<tool.Labyrinth.LabyrinthNode> = [this.startNode];
        var deadEnd: Array<tool.Labyrinth.LabyrinthNode> = ([] : Array<tool.Labyrinth.LabyrinthNode>);
        while (connected.length < this.nodes.length) {
            if (deadEnd.length >= connected.length) {
                break;
            }
            var labyrinthNodes: Array<tool.Labyrinth.LabyrinthNode> = ([] : Array<tool.Labyrinth.LabyrinthNode>);
            for (item in connected) {
                if (deadEnd.indexOf(item, null) == -1) {
                    labyrinthNodes.push(item);
                }
            }
            var node: tool.Labyrinth.LabyrinthNode = rseed.vectorPick((cast labyrinthNodes.copy() : Array<Dynamic>));
            var unconnected: Array<tool.Labyrinth.LabyrinthNode> = ([] : Array<tool.Labyrinth.LabyrinthNode>);
            for (node2 in this.nodes) {
                if (connected.indexOf(node2, null) == -1) {
                    unconnected.push(node2);
                }
            }
            var neighbors: Array<tool.Labyrinth.LabyrinthNode>;
            neighbors = ([] : Array<tool.Labyrinth.LabyrinthNode>);
            for (item2 in unconnected) {
                if (item2.isNeighborOf(node)) {
                    neighbors.push(item2);
                }
            }
            if (neighbors.length <= 0) {
                deadEnd.push(node);
            } else {
                var dest: tool.Labyrinth.LabyrinthNode = rseed.vectorPick((cast neighbors.copy() : Array<Dynamic>));
                connected.push(dest);
                node.children.push(dest);
                dest.parent = node;
            }
        }
    }
}

class LabyrinthNode {
    public var x: Int;
    public var y: Int;
    public var parent: tool.Labyrinth.LabyrinthNode;
    public var children: Array<tool.Labyrinth.LabyrinthNode>;
    public var lab: tool.Labyrinth;

    public function new(x: Int, y: Int, lab: tool.Labyrinth) {
        this.x = x;
        this.y = y;
        this.lab = lab;
        this.parent = null;
        this.children = ([] : Array<tool.Labyrinth.LabyrinthNode>);
    }

    public function get_direction(): tool.NodeDirection {
        if (this.parent == null) {
            return tool.NodeDirection.None;
        }
        if (this.isAbove(this.parent)) {
            return tool.NodeDirection.Up;
        }
        if (this.isBelow(this.parent)) {
            return tool.NodeDirection.Down;
        }
        if (this.isRightOf(this.parent)) {
            return tool.NodeDirection.Right;
        }
        if (this.isLeftOf(this.parent)) {
            return tool.NodeDirection.Left;
        }
        return tool.NodeDirection.None;
    }

    public function isAbove(n: tool.Labyrinth.LabyrinthNode): Bool {
        return this.x == n.x && this.y + 1 == n.y;
    }

    public function isBelow(n: tool.Labyrinth.LabyrinthNode): Bool {
        return this.x == n.x && this.y - 1 == n.y;
    }

    public function isLeftOf(n: tool.Labyrinth.LabyrinthNode): Bool {
        return this.x + 1 == n.x && this.y == n.y;
    }

    public function isRightOf(n: tool.Labyrinth.LabyrinthNode): Bool {
        return this.x - 1 == n.x && this.y == n.y;
    }

    public function isNeighborOf(n: tool.Labyrinth.LabyrinthNode): Bool {
        if (!this.isAbove(n) && !this.isBelow(n) && !this.isRightOf(n)) {
            return this.isLeftOf(n);
        }
        return true;
    }
}
