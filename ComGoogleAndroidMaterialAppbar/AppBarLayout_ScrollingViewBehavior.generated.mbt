///|
/// Behavior which should be used by `View`s which can scroll vertically and support nested scrolling to automatically scroll any `AppBarLayout` siblings.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior>
/// java: com.google.android.material.appbar.AppBarLayout$ScrollingViewBehavior
pub struct AppBarLayout_ScrollingViewBehavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_ScrollingViewBehavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_ScrollingViewBehavior with fn from_jobject(
  obj,
) {
  AppBarLayout_ScrollingViewBehavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_ScrollingViewBehavior with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior")
}

///|
pub impl Eq for AppBarLayout_ScrollingViewBehavior with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_ScrollingViewBehavior with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_ScrollingViewBehavior with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_ScrollingViewBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_ScrollingViewBehavior with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_ScrollingViewBehavior with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_ScrollingViewBehavior with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_ScrollingViewBehavior with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_ScrollingViewBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_ScrollingViewBehavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_ScrollingViewBehavior {
  fn as_app_bar_layout_scrolling_view_behavior(Self) -> AppBarLayout_ScrollingViewBehavior
}

///|
pub impl IsAppBarLayout_ScrollingViewBehavior for AppBarLayout_ScrollingViewBehavior with fn as_app_bar_layout_scrolling_view_behavior(
  self,
) {
  self
}

///|
pub extend AppBarLayout_ScrollingViewBehavior with IsAppBarLayout_ScrollingViewBehavior::{
  as_app_bar_layout_scrolling_view_behavior,
}

///|
pub impl @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for AppBarLayout_ScrollingViewBehavior with fn as_coordinator_layout_behavior(
  self,
) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend AppBarLayout_ScrollingViewBehavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_ScrollingViewBehavior with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_ScrollingViewBehavior with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_scrolling_view_behavior__layout_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"layoutChild",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#layoutChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20int)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
] AppBarLayout_ScrollingViewBehavior::layout_child(
  self : AppBarLayout_ScrollingViewBehavior,
  parent : T0,
  child : T1,
  layout_direction : Int32,
) -> Unit {
  let args = m_app_bar_layout_scrolling_view_behavior__layout_child.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, layout_direction)
  m_app_bar_layout_scrolling_view_behavior__layout_child.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_scrolling_view_behavior__layout_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_app_bar_layout_scrolling_view_behavior__layout_depends_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"layoutDependsOn",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#layoutDependsOn(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.View)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] AppBarLayout_ScrollingViewBehavior::layout_depends_on(
  self : AppBarLayout_ScrollingViewBehavior,
  parent : T0,
  child : T1,
  dependency : T2,
) -> Bool {
  let args = m_app_bar_layout_scrolling_view_behavior__layout_depends_on.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = dependency.as_view().as_jobject()
  args.set_obj(2, held2)
  let value = m_app_bar_layout_scrolling_view_behavior__layout_depends_on.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_scrolling_view_behavior__layout_depends_on.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_app_bar_layout_scrolling_view_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#ScrollingViewBehavior()>
pub fn AppBarLayout_ScrollingViewBehavior::new() -> AppBarLayout_ScrollingViewBehavior {
  let made = m_app_bar_layout_scrolling_view_behavior__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_ScrollingViewBehavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_ScrollingViewBehavior::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_bar_layout_scrolling_view_behavior__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"<init>",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#ScrollingViewBehavior(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppBarLayout_ScrollingViewBehavior::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AppBarLayout_ScrollingViewBehavior {
  let args = m_app_bar_layout_scrolling_view_behavior__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_app_bar_layout_scrolling_view_behavior__new_context_attribute_set.invoke_new(
    args,
  )
  m_app_bar_layout_scrolling_view_behavior__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AppBarLayout_ScrollingViewBehavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_ScrollingViewBehavior::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_bar_layout_scrolling_view_behavior__on_dependent_view_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"onDependentViewChanged",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#onDependentViewChanged(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.View)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] AppBarLayout_ScrollingViewBehavior::on_dependent_view_changed(
  self : AppBarLayout_ScrollingViewBehavior,
  parent : T0,
  child : T1,
  dependency : T2,
) -> Bool {
  let args = m_app_bar_layout_scrolling_view_behavior__on_dependent_view_changed.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = dependency.as_view().as_jobject()
  args.set_obj(2, held2)
  let value = m_app_bar_layout_scrolling_view_behavior__on_dependent_view_changed.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_scrolling_view_behavior__on_dependent_view_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_app_bar_layout_scrolling_view_behavior__on_dependent_view_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"onDependentViewRemoved",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#onDependentViewRemoved(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.View)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsView,
] AppBarLayout_ScrollingViewBehavior::on_dependent_view_removed(
  self : AppBarLayout_ScrollingViewBehavior,
  parent : T0,
  child : T1,
  dependency : T2,
) -> Unit {
  let args = m_app_bar_layout_scrolling_view_behavior__on_dependent_view_removed.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = dependency.as_view().as_jobject()
  args.set_obj(2, held2)
  m_app_bar_layout_scrolling_view_behavior__on_dependent_view_removed.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_scrolling_view_behavior__on_dependent_view_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_app_bar_layout_scrolling_view_behavior__on_request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"onRequestChildRectangleOnScreen",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#onRequestChildRectangleOnScreen(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidGraphics.IsRect,
] AppBarLayout_ScrollingViewBehavior::on_request_child_rectangle_on_screen(
  self : AppBarLayout_ScrollingViewBehavior,
  parent : T0,
  child : T1,
  rectangle : T2,
  immediate : Bool,
) -> Bool {
  let args = m_app_bar_layout_scrolling_view_behavior__on_request_child_rectangle_on_screen.borrow_args(
    4,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = rectangle.as_rect().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, immediate)
  let value = m_app_bar_layout_scrolling_view_behavior__on_request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_scrolling_view_behavior__on_request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_app_bar_layout_scrolling_view_behavior__overlay_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"getOverlayTop",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#getOverlayTop()>
pub fn AppBarLayout_ScrollingViewBehavior::overlay_top(
  self : AppBarLayout_ScrollingViewBehavior,
) -> Int32 {
  let value = m_app_bar_layout_scrolling_view_behavior__overlay_top.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_app_bar_layout_scrolling_view_behavior__set_overlay_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"setOverlayTop",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#setOverlayTop(int)>
pub fn AppBarLayout_ScrollingViewBehavior::set_overlay_top(
  self : AppBarLayout_ScrollingViewBehavior,
  overlay_top : Int32,
) -> Unit {
  m_app_bar_layout_scrolling_view_behavior__set_overlay_top.invoke_void_i32(
    self.0,
    overlay_top,
  )
}

///|
let m_app_bar_layout_scrolling_view_behavior__should_header_overlap_scrolling_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior", b"shouldHeaderOverlapScrollingChild",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ScrollingViewBehavior#shouldHeaderOverlapScrollingChild()>
pub fn AppBarLayout_ScrollingViewBehavior::should_header_overlap_scrolling_child(
  self : AppBarLayout_ScrollingViewBehavior,
) -> Bool {
  let value = m_app_bar_layout_scrolling_view_behavior__should_header_overlap_scrolling_child.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_ScrollingViewBehavior::cast(
  obj : T,
) -> AppBarLayout_ScrollingViewBehavior? {
  @JniRuntime.cast(obj.as_jobject())
}
