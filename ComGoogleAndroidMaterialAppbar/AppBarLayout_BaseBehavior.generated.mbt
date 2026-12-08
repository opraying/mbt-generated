///|
/// The default `Behavior` for `AppBarLayout`.
/// signature: <T:Lcom/google/android/material/appbar/AppBarLayout;>Lcom/google/android/material/appbar/HeaderBehavior<TT;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior>
/// java: com.google.android.material.appbar.AppBarLayout$BaseBehavior
pub struct AppBarLayout_BaseBehavior[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseBehavior[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseBehavior[T] with fn from_jobject(
  obj,
) {
  AppBarLayout_BaseBehavior(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseBehavior[T] with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$BaseBehavior")
}

///|
pub impl[T] Eq for AppBarLayout_BaseBehavior[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AppBarLayout_BaseBehavior[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AppBarLayout_BaseBehavior[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_BaseBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_BaseBehavior with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_BaseBehavior with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_BaseBehavior with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AppBarLayout_BaseBehavior[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppBarLayout_BaseBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_BaseBehavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_BaseBehavior {
  fn as_app_bar_layout_base_behavior(Self) -> AppBarLayout_BaseBehavior[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsAppBarLayout_BaseBehavior for AppBarLayout_BaseBehavior[T] with fn as_app_bar_layout_base_behavior(
  self,
) {
  AppBarLayout_BaseBehavior::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior with IsAppBarLayout_BaseBehavior::{
  as_app_bar_layout_base_behavior,
}

///|
pub impl[T] @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for AppBarLayout_BaseBehavior[
  T,
] with fn as_coordinator_layout_behavior(self) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend AppBarLayout_BaseBehavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl[T] @JavaLang.IsObject for AppBarLayout_BaseBehavior[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior with @JavaLang.IsObject::{as_object}

///|
let m_app_bar_layout_base_behavior__is_horizontal_offset_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"isHorizontalOffsetEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#isHorizontalOffsetEnabled()>
pub fn[T] AppBarLayout_BaseBehavior::is_horizontal_offset_enabled(
  self : AppBarLayout_BaseBehavior[T],
) -> Bool {
  let value = m_app_bar_layout_base_behavior__is_horizontal_offset_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_app_bar_layout_base_behavior__is_vertical_offset_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"isVerticalOffsetEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#isVerticalOffsetEnabled()>
pub fn[T] AppBarLayout_BaseBehavior::is_vertical_offset_enabled(
  self : AppBarLayout_BaseBehavior[T],
) -> Bool {
  let value = m_app_bar_layout_base_behavior__is_vertical_offset_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_app_bar_layout_base_behavior__layout_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"layoutChild",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TV;I)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#layoutChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20int)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
] AppBarLayout_BaseBehavior::layout_child(
  self : AppBarLayout_BaseBehavior[T],
  parent : T0,
  child : T1,
  layout_direction : Int32,
) -> Unit {
  let args = m_app_bar_layout_base_behavior__layout_child.borrow_args(3)
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, layout_direction)
  m_app_bar_layout_base_behavior__layout_child.invoke_void(self.0, args)
  m_app_bar_layout_base_behavior__layout_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_app_bar_layout_base_behavior__left_and_right_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"getLeftAndRightOffset",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#getLeftAndRightOffset()>
pub fn[T] AppBarLayout_BaseBehavior::left_and_right_offset(
  self : AppBarLayout_BaseBehavior[T],
) -> Int32 {
  let value = m_app_bar_layout_base_behavior__left_and_right_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_app_bar_layout_base_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#BaseBehavior()>
pub fn[T] AppBarLayout_BaseBehavior::new() -> AppBarLayout_BaseBehavior[T] {
  let made = m_app_bar_layout_base_behavior__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_BaseBehavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_BaseBehavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_base_behavior__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#BaseBehavior(android.content.Context,%20android.util.AttributeSet)>
pub fn[T, T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppBarLayout_BaseBehavior::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AppBarLayout_BaseBehavior[T] {
  let args = m_app_bar_layout_base_behavior__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_app_bar_layout_base_behavior__new_context_attribute_set.invoke_new(
    args,
  )
  m_app_bar_layout_base_behavior__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AppBarLayout_BaseBehavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_BaseBehavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_base_behavior__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onInterceptTouchEvent",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TV;Landroid/view/MotionEvent;)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onInterceptTouchEvent(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.MotionEvent)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsMotionEvent,
] AppBarLayout_BaseBehavior::on_intercept_touch_event(
  self : AppBarLayout_BaseBehavior[T],
  parent : T0,
  child : T1,
  ev : T2,
) -> Bool {
  let args = m_app_bar_layout_base_behavior__on_intercept_touch_event.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = ev.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_app_bar_layout_base_behavior__on_intercept_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_intercept_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_app_bar_layout_base_behavior__on_layout_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onLayoutChild",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;I)Z",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;I)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onLayoutChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20int)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
] AppBarLayout_BaseBehavior::on_layout_child(
  self : AppBarLayout_BaseBehavior[T],
  parent : W,
  abl : T,
  layout_direction : Int32,
) -> Bool {
  let args = m_app_bar_layout_base_behavior__on_layout_child.borrow_args(3)
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = abl.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, layout_direction)
  let value = m_app_bar_layout_base_behavior__on_layout_child.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_layout_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_app_bar_layout_base_behavior__on_measure_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onMeasureChild",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IIII)Z",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;IIII)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onMeasureChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20int,%20int,%20int,%20int)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
] AppBarLayout_BaseBehavior::on_measure_child(
  self : AppBarLayout_BaseBehavior[T],
  parent : W,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Bool {
  let args = m_app_bar_layout_base_behavior__on_measure_child.borrow_args(6)
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, parent_width_measure_spec)
  args.set_i32(3, width_used)
  args.set_i32(4, parent_height_measure_spec)
  args.set_i32(5, height_used)
  let value = m_app_bar_layout_base_behavior__on_measure_child.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_measure_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_app_bar_layout_base_behavior__on_nested_pre_scroll_app_bar_layout_view_int_int_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onNestedPreScroll",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;II[II)V",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;Landroid/view/View;II[II)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onNestedPreScroll(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20android.view.View,%20int,%20int,%20int[],%20int)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T2 : @AndroidView.IsView,
] AppBarLayout_BaseBehavior::on_nested_pre_scroll_app_bar_layout_view_int_int_array_int_int(
  self : AppBarLayout_BaseBehavior[T],
  coordinator_layout : T0,
  child : T,
  target : T2,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
  type_ : Int32,
) -> Unit {
  let args = m_app_bar_layout_base_behavior__on_nested_pre_scroll_app_bar_layout_view_int_int_array_int_int.borrow_args(
    7,
  )
  let held0 = coordinator_layout.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dx)
  args.set_i32(4, dy)
  let held5 = consumed.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, type_)
  m_app_bar_layout_base_behavior__on_nested_pre_scroll_app_bar_layout_view_int_int_array_int_int.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_nested_pre_scroll_app_bar_layout_view_int_int_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
}

///|
let m_app_bar_layout_base_behavior__on_nested_scroll_app_bar_layout_view_int_int_int_int_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onNestedScroll",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;IIIII[I)V",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;Landroid/view/View;IIIII[I)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onNestedScroll(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20android.view.View,%20int,%20int,%20int,%20int,%20int,%20int[])>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T2 : @AndroidView.IsView,
] AppBarLayout_BaseBehavior::on_nested_scroll_app_bar_layout_view_int_int_int_int_int_array_int(
  self : AppBarLayout_BaseBehavior[T],
  coordinator_layout : T0,
  child : T,
  target : T2,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_app_bar_layout_base_behavior__on_nested_scroll_app_bar_layout_view_int_int_int_int_int_array_int.borrow_args(
    9,
  )
  let held0 = coordinator_layout.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dx_consumed)
  args.set_i32(4, dy_consumed)
  args.set_i32(5, dx_unconsumed)
  args.set_i32(6, dy_unconsumed)
  args.set_i32(7, type_)
  let held8 = consumed.as_jobject()
  args.set_obj(8, held8)
  m_app_bar_layout_base_behavior__on_nested_scroll_app_bar_layout_view_int_int_int_int_int_array_int.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_nested_scroll_app_bar_layout_view_int_int_int_int_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held8)
}

///|
let m_app_bar_layout_base_behavior__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onRestoreInstanceState",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/os/Parcelable;)V",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;Landroid/os/Parcelable;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onRestoreInstanceState(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20android.os.Parcelable)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T2 : @AndroidOs.IsParcelable,
] AppBarLayout_BaseBehavior::on_restore_instance_state(
  self : AppBarLayout_BaseBehavior[T],
  parent : T0,
  app_bar_layout : T,
  state : T2,
) -> Unit {
  let args = m_app_bar_layout_base_behavior__on_restore_instance_state.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = app_bar_layout.as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_parcelable().as_jobject()
  args.set_obj(2, held2)
  m_app_bar_layout_base_behavior__on_restore_instance_state.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_restore_instance_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_app_bar_layout_base_behavior__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onSaveInstanceState",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)Landroid/os/Parcelable;",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;)Landroid/os/Parcelable;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onSaveInstanceState(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
] AppBarLayout_BaseBehavior::on_save_instance_state(
  self : AppBarLayout_BaseBehavior[T],
  parent : W,
  abl : T,
) -> @AndroidOs.Parcelable? {
  let value = m_app_bar_layout_base_behavior__on_save_instance_state.invoke_obj_obj_obj(
    self.0,
    parent.as_coordinator_layout().as_jobject(),
    abl.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_app_bar_layout_base_behavior__on_start_nested_scroll_app_bar_layout_view_view_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onStartNestedScroll",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;II)Z",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;Landroid/view/View;Landroid/view/View;II)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onStartNestedScroll(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20android.view.View,%20android.view.View,%20int,%20int)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T2 : @AndroidView.IsView,
  T3 : @AndroidView.IsView,
] AppBarLayout_BaseBehavior::on_start_nested_scroll_app_bar_layout_view_view_int_int(
  self : AppBarLayout_BaseBehavior[T],
  parent : T0,
  child : T,
  direct_target_child : T2,
  target : T3,
  nested_scroll_axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_app_bar_layout_base_behavior__on_start_nested_scroll_app_bar_layout_view_view_int_int.borrow_args(
    6,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_jobject()
  args.set_obj(1, held1)
  let held2 = direct_target_child.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = target.as_view().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, nested_scroll_axes)
  args.set_i32(5, type_)
  let value = m_app_bar_layout_base_behavior__on_start_nested_scroll_app_bar_layout_view_view_int_int.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_start_nested_scroll_app_bar_layout_view_view_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_app_bar_layout_base_behavior__on_stop_nested_scroll_app_bar_layout_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onStopNestedScroll",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;I)V",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TT;Landroid/view/View;I)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onStopNestedScroll(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.appbar.AppBarLayout,%20android.view.View,%20int)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T2 : @AndroidView.IsView,
] AppBarLayout_BaseBehavior::on_stop_nested_scroll_app_bar_layout_view_int(
  self : AppBarLayout_BaseBehavior[T],
  coordinator_layout : T0,
  abl : T,
  target : T2,
  type_ : Int32,
) -> Unit {
  let args = m_app_bar_layout_base_behavior__on_stop_nested_scroll_app_bar_layout_view_int.borrow_args(
    4,
  )
  let held0 = coordinator_layout.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = abl.as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, type_)
  m_app_bar_layout_base_behavior__on_stop_nested_scroll_app_bar_layout_view_int.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_stop_nested_scroll_app_bar_layout_view_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_app_bar_layout_base_behavior__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"onTouchEvent",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TV;Landroid/view/MotionEvent;)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#onTouchEvent(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.MotionEvent)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsMotionEvent,
] AppBarLayout_BaseBehavior::on_touch_event(
  self : AppBarLayout_BaseBehavior[T],
  parent : T0,
  child : T1,
  ev : T2,
) -> Bool {
  let args = m_app_bar_layout_base_behavior__on_touch_event.borrow_args(3)
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = ev.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_app_bar_layout_base_behavior__on_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_app_bar_layout_base_behavior__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_app_bar_layout_base_behavior__set_drag_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"setDragCallback",
  b"(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;)V",
  false,
)

///|
/// Set a callback to control any `AppBarLayout` dragging.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#setDragCallback(com.google.android.material.appbar.AppBarLayout.BaseBehavior.BaseDragCallback)>
pub fn[T, W : IsAppBarLayout_BaseBehavior_BaseDragCallback] AppBarLayout_BaseBehavior::set_drag_callback(
  self : AppBarLayout_BaseBehavior[T],
  callback : W?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_app_bar_layout_base_behavior_base_drag_callback().as_jobject()
  }
  m_app_bar_layout_base_behavior__set_drag_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_app_bar_layout_base_behavior__set_horizontal_offset_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"setHorizontalOffsetEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#setHorizontalOffsetEnabled(boolean)>
pub fn[T] AppBarLayout_BaseBehavior::set_horizontal_offset_enabled(
  self : AppBarLayout_BaseBehavior[T],
  horizontal_offset_enabled : Bool,
) -> Unit {
  m_app_bar_layout_base_behavior__set_horizontal_offset_enabled.invoke_void_bool(
    self.0,
    horizontal_offset_enabled,
  )
}

///|
let m_app_bar_layout_base_behavior__set_left_and_right_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"setLeftAndRightOffset",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#setLeftAndRightOffset(int)>
pub fn[T] AppBarLayout_BaseBehavior::set_left_and_right_offset(
  self : AppBarLayout_BaseBehavior[T],
  offset : Int32,
) -> Bool {
  let value = m_app_bar_layout_base_behavior__set_left_and_right_offset.invoke_bool_i32(
    self.0,
    offset,
  )
  value
}

///|
let m_app_bar_layout_base_behavior__set_top_and_bottom_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"setTopAndBottomOffset",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#setTopAndBottomOffset(int)>
pub fn[T] AppBarLayout_BaseBehavior::set_top_and_bottom_offset(
  self : AppBarLayout_BaseBehavior[T],
  offset : Int32,
) -> Bool {
  let value = m_app_bar_layout_base_behavior__set_top_and_bottom_offset.invoke_bool_i32(
    self.0,
    offset,
  )
  value
}

///|
let m_app_bar_layout_base_behavior__set_vertical_offset_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"setVerticalOffsetEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#setVerticalOffsetEnabled(boolean)>
pub fn[T] AppBarLayout_BaseBehavior::set_vertical_offset_enabled(
  self : AppBarLayout_BaseBehavior[T],
  vertical_offset_enabled : Bool,
) -> Unit {
  m_app_bar_layout_base_behavior__set_vertical_offset_enabled.invoke_void_bool(
    self.0,
    vertical_offset_enabled,
  )
}

///|
let m_app_bar_layout_base_behavior__top_and_bottom_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior", b"getTopAndBottomOffset",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior#getTopAndBottomOffset()>
pub fn[T] AppBarLayout_BaseBehavior::top_and_bottom_offset(
  self : AppBarLayout_BaseBehavior[T],
) -> Int32 {
  let value = m_app_bar_layout_base_behavior__top_and_bottom_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AppBarLayout_BaseBehavior::cast(
  obj : W,
) -> AppBarLayout_BaseBehavior[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
