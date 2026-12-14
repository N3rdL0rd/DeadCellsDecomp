// This file has been completely decompiled.
package uicore;

import libs.misc.Tweenie;

enum __ClosureCtx_24847 {
    Ctx(arg0: (({ var handled: Bool; var mouse: Bool; var pressed: Bool; }) -> Void), arg1: Bool);
}

class UIElement {
    public var root: h2d.Object<Dynamic>;
    public var parent: uicore.UIElement;
    public var children: Array<uicore.UIElement>;
    public var selected: Bool;
    public var canHaveMouseInputs: Bool;
    public var interactiveComponent: uicore.InteractiveComponent;
    public var highlighter: uicore.HighlighterComponent;
    public var tw: Tweenie;

    public function new(parent: uicore.UIElement) {
        this.tw = new Tweenie(60.0);
        this.initRoot();
        if (parent != null) {
            parent.addChild(this);
        }
        this.selected = false;
        this.children = ([] : Array<uicore.UIElement>);
        this.canHaveMouseInputs = false;
        this.bindDefaultActions();
    }

    public function initRoot(): Void {
        this.root = new h2d.Object<Dynamic>(null);
    }

    public function initHighlighter(): Void {
    }

    public function initInteractive(): Void {
        this.initHighlighter();
        this.interactiveComponent = new uicore.InteractiveComponent(this);
    }

    public function addChild(element: uicore.UIElement): Void {
        if (element.parent == this) {
            return;
        }
        if (element.parent != null) {
            element.parent.removeChild(element);
        }
        element.parent = this;
        this.children.push(element);
        this.addChildRoot(element);
    }

    public function removeChild(element: uicore.UIElement): Void {
        if (element.parent != this) {
            return;
        }
        this.children.remove(element);
        this.removeChildRoot(element);
    }

    public function addChildRoot(element: uicore.UIElement): Void {
        this.root.addChild(element.root);
    }

    public function removeChildRoot(element: uicore.UIElement): Void {
        this.root.removeChild(element.root);
    }

    public function update(ftime: Float): Void {
        this.tw.update();
        for (element in this.children) {
            element.update(ftime);
        }
        if (this.highlighter != null) {
            this.highlighter.update(ftime);
        }
    }

    public function _canBeSelected(): Bool {
        return this.interactiveComponent != null;
    }

    public function canBeSelected(): Bool {
        if (this._canBeSelected()) {
            return true;
        }
        for (child in this.children) {
            if (child.canBeSelected()) {
                return true;
            }
        }
        return false;
    }

    public function trySelectChildren(mode: uicore.SelectionMode): Bool {
        for (child in this.children) {
            if (child.canBeSelected() && child.select(mode)) {
                return true;
            }
        }
        return false;
    }

    public function select(mode: uicore.SelectionMode): Bool {
        if (this._canBeSelected()) {
            this.onSelect(mode);
            return true;
        }
        return this.trySelectChildren(mode);
    }

    public function unselect(): Bool {
        for (child in this.children) {
            if (child.canBeSelected() && !child.unselect()) {
                return false;
            }
        }
        if (this._canBeSelected()) {
            this.onUnselect();
            return true;
        }
        return true;
    }

    public function onSelect(mode: uicore.SelectionMode): Void {
        this.selected = true;
        if (this.highlighter != null) {
            this.highlighter.enable();
        }
        if (this.parent != null) {
            this.parent.onChildSelected(this, mode);
            this.parent.onSelect(mode);
        }
    }

    public function onUnselect(): Void {
        this.selected = false;
        if (this.highlighter != null) {
            this.highlighter.disable();
        }
        if (this.parent != null) {
            this.parent.onUnselect();
        }
    }

    public function requestSelectionFromMouse(element: uicore.UIElement): Bool {
        if (this.parent != null) {
            return this.parent.requestSelectionFromMouse(element);
        }
        return false;
    }

    public function selectFromMouse(click: Bool): Bool {
        if (!this._canBeSelected()) {
            return false;
        }
        if (!this.requestSelectionFromMouse(this)) {
            return false;
        }
        return this.select(uicore.SelectionMode.FromMouse(click));
    }

    public function onChildSelected(child: uicore.UIElement, mode: uicore.SelectionMode): Void {
    }

    public function getSelectedChildRecursive(): uicore.UIElement {
        if (!this.selected) {
            return null;
        }
        for (child in this.children) {
            if (child.selected) {
                return child.getSelectedChildRecursive();
            }
        }
        return this;
    }

    public function getScaledWidth(): Float {
        return this.getMaxChildrenScaledWidth();
    }

    public function getScaledHeight(): Float {
        return this.getMaxChildrenScaledHeight();
    }

    public function getMaxChildrenScaledWidth(): Float {
        var width: Float = 0.0;
        for (child in this.children) {
            width = Math.max(width, this.getRelativePos(child).x + child.getScaledWidth());
        }
        return width;
    }

    public function getMaxChildrenScaledHeight(): Float {
        var height: Float = 0.0;
        for (child in this.children) {
            height = Math.max(height, this.getRelativePos(child).y + child.getScaledHeight());
        }
        return height;
    }

    public function getRelativePos(element: uicore.UIElement): h2d.col.Point {
        return this.root.globalToLocal(element.root.localToGlobal(null));
    }

    public function resizeChildren(): Void {
        for (element in this.children) {
            element.resize();
        }
    }

    public function resizeHighlighter(): Void {
        if (this.highlighter != null) {
            this.highlighter.resize(Main.ME.pixelScale);
        }
    }

    public function resizeInteractive(): Void {
        if (this.interactiveComponent != null) {
            this.interactiveComponent.resize();
        }
    }

    public function resize(): Void {
        this.resizeChildren();
        this.resizeHighlighter();
        this.resizeInteractive();
    }

    public function getMouseInteractiveBounds(): h2d.col.Bounds {
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = this.root.x;
        bounds.yMin = this.root.y;
        var scaledWidth: Float = this.getScaledWidth();
        bounds.xMax = bounds.xMin + scaledWidth;
        var scaledHeight: Float = this.getScaledHeight();
        bounds.yMax = bounds.yMin + scaledHeight;
        return bounds;
    }

    public function bindDefaultActions(): Void {
    }

    public function registerActionCb(action: Int, cb: (({ var handled: Bool; var mouse: Bool; var pressed: Bool; }) -> Void)): Void {
        if (this.interactiveComponent == null) {
            this.initInteractive();
        }
        if (action == 14) {
            this.interactiveComponent.initMouseInteractive();
        }
        this.interactiveComponent.registerCallback(action, cb);
    }

    public function registerUnhandledActionCb(action: Int, cb: (({ var handled: Bool; var mouse: Bool; var pressed: Bool; }) -> Void), markHandledAfter: Bool): Void {
        var wrapperCb: (({ var handled: Bool; var mouse: Bool; var pressed: Bool; }) -> Void) = (__anon_37935).bind(__ClosureCtx_24847.Ctx(cb, markHandledAfter), _);
        this.registerActionCb(action, wrapperCb);
    }

    public function handleAction(action: Int, actionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; }): Void {
        if (actionStatus.mouse) {
            this.handleMouseAction(action, actionStatus);
        } else {
            this.handleKeyAction(action, actionStatus);
        }
    }

    public function handleKeyAction(action: Int, actionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; }): Void {
        if (!this.selected) {
            return;
        }
        for (child in this.children) {
            child.handleAction(action, actionStatus);
        }
        if (this.interactiveComponent != null) {
            this.interactiveComponent.handleAction(action, actionStatus);
        }
    }

    public function handleMouseAction(action: Int, actionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; }): Void {
        if (this.interactiveComponent != null) {
            this.interactiveComponent.handleAction(action, actionStatus);
        }
        for (child in this.children) {
            child.handleAction(action, actionStatus);
        }
    }

    public static function __anon_37935(cb: __ClosureCtx_24847, markHandledAfter: { var handled: Bool; var mouse: Bool; var pressed: Bool; }): Void {
        if (markHandledAfter.handled) {
            return;
        }
        (switch (cb) { case __ClosureCtx_24847.Ctx(__param, _): __param; })(markHandledAfter);
        if ((switch (cb) { case __ClosureCtx_24847.Ctx(_, __param): __param; })) {
            markHandledAfter.handled = true;
        }
    }
}
