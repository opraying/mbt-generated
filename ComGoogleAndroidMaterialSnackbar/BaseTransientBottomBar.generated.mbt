///|
/// Base class for lightweight transient bars that are displayed along the bottom edge of the application window.
/// signature: <B:Lcom/google/android/material/snackbar/BaseTransientBottomBar<TB;>;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar
pub struct BaseTransientBottomBar[B](@JniRuntime.JObject)

///|
pub impl[B] @JniRuntime.JavaObject for BaseTransientBottomBar[B] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[B] @JniRuntime.JavaObject for BaseTransientBottomBar[B] with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar(obj)
}

///|
pub impl[B] @JniRuntime.JavaObject for BaseTransientBottomBar[B] with fn static_class_name() {
  Some(b"com/google/android/material/snackbar/BaseTransientBottomBar")
}

///|
pub impl[B] Eq for BaseTransientBottomBar[B] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[B] Hash for BaseTransientBottomBar[B] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[B] Show for BaseTransientBottomBar[B] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar with Eq::{equal, not_equal}

///|
pub extend BaseTransientBottomBar with Hash::{hash_combine, hash}

///|
pub extend BaseTransientBottomBar with Show::{output, to_string}

///|
pub impl[B] @debug.Debug for BaseTransientBottomBar[B] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseTransientBottomBar {
  fn as_base_transient_bottom_bar(Self) -> BaseTransientBottomBar[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[B] IsBaseTransientBottomBar for BaseTransientBottomBar[B] with fn as_base_transient_bottom_bar(
  self,
) {
  BaseTransientBottomBar::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar with IsBaseTransientBottomBar::{
  as_base_transient_bottom_bar,
}

///|
pub impl[B] @JavaLang.IsObject for BaseTransientBottomBar[B] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#ANIMATION_MODE_FADE>
pub const BaseTransientBottomBar_ANIMATION_MODE_FADE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#ANIMATION_MODE_SLIDE>
pub const BaseTransientBottomBar_ANIMATION_MODE_SLIDE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#LENGTH_INDEFINITE>
pub const BaseTransientBottomBar_LENGTH_INDEFINITE : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#LENGTH_LONG>
pub const BaseTransientBottomBar_LENGTH_LONG : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#LENGTH_SHORT>
pub const BaseTransientBottomBar_LENGTH_SHORT : Int32 = -1

///|
let f_base_transient_bottom_bar__view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"view", b"Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#view>
pub fn[B] BaseTransientBottomBar::get_view(
  self : BaseTransientBottomBar[B],
) -> BaseTransientBottomBar_SnackbarBaseLayout {
  match f_base_transient_bottom_bar__view.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      BaseTransientBottomBar_SnackbarBaseLayout::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BaseTransientBottomBar_SnackbarBaseLayout::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__add_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"addCallback",
  b"(Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;",
  false,
)

///|
/// Adds the specified callback to the list of callbacks that will be notified of transient bottom bar events.
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<TB;>;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#addCallback(com.google.android.material.snackbar.BaseTransientBottomBar.BaseCallback)>
pub fn[B : @JniRuntime.JavaObject, T : IsBaseTransientBottomBar_BaseCallback] BaseTransientBottomBar::add_callback(
  self : BaseTransientBottomBar[B],
  callback : T?,
) -> B {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_base_transient_bottom_bar_base_callback().as_jobject()
  }
  let value = m_base_transient_bottom_bar__add_callback.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__anchor_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getAnchorView",
  b"()Landroid/view/View;", false,
)

///|
/// Returns the anchor view for this `BaseTransientBottomBar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getAnchorView()>
pub fn[B] BaseTransientBottomBar::anchor_view(
  self : BaseTransientBottomBar[B],
) -> @AndroidView.View? {
  let value = m_base_transient_bottom_bar__anchor_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_base_transient_bottom_bar__animation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getAnimationMode",
  b"()I", false,
)

///|
/// Returns the animation mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getAnimationMode()>
pub fn[B] BaseTransientBottomBar::animation_mode(
  self : BaseTransientBottomBar[B],
) -> Int32 {
  let value = m_base_transient_bottom_bar__animation_mode.invoke_i32_0(self.0)
  value
}

///|
let m_base_transient_bottom_bar__behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getBehavior",
  b"()Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;", false,
)

///|
/// Return the behavior.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getBehavior()>
pub fn[B] BaseTransientBottomBar::behavior(
  self : BaseTransientBottomBar[B],
) -> BaseTransientBottomBar_Behavior? {
  let value = m_base_transient_bottom_bar__behavior.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BaseTransientBottomBar_Behavior::from_jobject(obj))
  }
}

///|
let m_base_transient_bottom_bar__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getContext",
  b"()Landroid/content/Context;", false,
)

///|
/// Returns the `BaseTransientBottomBar`'s context.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getContext()>
pub fn[B] BaseTransientBottomBar::context(
  self : BaseTransientBottomBar[B],
) -> @AndroidContent.Context {
  let value = m_base_transient_bottom_bar__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"dismiss", b"()V",
  false,
)

///|
/// Dismiss the `BaseTransientBottomBar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#dismiss()>
pub fn[B] BaseTransientBottomBar::dismiss(
  self : BaseTransientBottomBar[B],
) -> Unit {
  m_base_transient_bottom_bar__dismiss.invoke_void_0(self.0)
}

///|
let m_base_transient_bottom_bar__dispatch_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"dispatchDismiss",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#dispatchDismiss(int)>
pub fn[B] BaseTransientBottomBar::dispatch_dismiss(
  self : BaseTransientBottomBar[B],
  event : Int32,
) -> Unit {
  m_base_transient_bottom_bar__dispatch_dismiss.invoke_void_i32(self.0, event)
}

///|
let m_base_transient_bottom_bar__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getDuration",
  b"()I", false,
)

///|
/// Return the duration.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getDuration()>
pub fn[B] BaseTransientBottomBar::duration(
  self : BaseTransientBottomBar[B],
) -> Int32 {
  let value = m_base_transient_bottom_bar__duration.invoke_i32_0(self.0)
  value
}

///|
let m_base_transient_bottom_bar__has_snackbar_style_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"hasSnackbarStyleAttr",
  b"()Z", false,
)

///|
/// `Snackbar`s should still work with AppCompat themes, which don't specify a snackbarStyle}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#hasSnackbarStyleAttr()>
pub fn[B] BaseTransientBottomBar::has_snackbar_style_attr(
  self : BaseTransientBottomBar[B],
) -> Bool {
  let value = m_base_transient_bottom_bar__has_snackbar_style_attr.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_transient_bottom_bar__is_anchor_view_layout_listener_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"isAnchorViewLayoutListenerEnabled",
  b"()Z", false,
)

///|
/// Returns whether the anchor view layout listener is enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isAnchorViewLayoutListenerEnabled()>
pub fn[B] BaseTransientBottomBar::is_anchor_view_layout_listener_enabled(
  self : BaseTransientBottomBar[B],
) -> Bool {
  let value = m_base_transient_bottom_bar__is_anchor_view_layout_listener_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_transient_bottom_bar__is_gesture_inset_bottom_ignored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"isGestureInsetBottomIgnored",
  b"()Z", false,
)

///|
/// Returns whether this bottom bar should adjust it's position based on the system gesture area on Android Q and above.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isGestureInsetBottomIgnored()>
pub fn[B] BaseTransientBottomBar::is_gesture_inset_bottom_ignored(
  self : BaseTransientBottomBar[B],
) -> Bool {
  let value = m_base_transient_bottom_bar__is_gesture_inset_bottom_ignored.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_transient_bottom_bar__is_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"isShown", b"()Z",
  false,
)

///|
/// Return whether this `BaseTransientBottomBar` is currently being shown.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isShown()>
pub fn[B] BaseTransientBottomBar::is_shown(
  self : BaseTransientBottomBar[B],
) -> Bool {
  let value = m_base_transient_bottom_bar__is_shown.invoke_bool_0(self.0)
  value
}

///|
let m_base_transient_bottom_bar__is_shown_or_queued : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"isShownOrQueued",
  b"()Z", false,
)

///|
/// Returns whether this `BaseTransientBottomBar` is currently being shown, or is queued to be shown next.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isShownOrQueued()>
pub fn[B] BaseTransientBottomBar::is_shown_or_queued(
  self : BaseTransientBottomBar[B],
) -> Bool {
  let value = m_base_transient_bottom_bar__is_shown_or_queued.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_transient_bottom_bar__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"<init>", b"(Landroid/view/ViewGroup;Landroid/view/View;Lcom/google/android/material/snackbar/ContentViewCallback;)V",
  false,
)

///|
/// Constructor for the transient bottom bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#BaseTransientBottomBar(android.view.ViewGroup,%20android.view.View,%20com.google.android.material.snackbar.ContentViewCallback)>
pub fn[
  B,
  T0 : @AndroidView.IsViewGroup,
  T1 : @AndroidView.IsView,
  T2 : IsContentViewCallback,
] BaseTransientBottomBar::new(
  parent : T0,
  content : T1,
  content_view_callback : T2,
) -> BaseTransientBottomBar[B] {
  let args = m_base_transient_bottom_bar__new.borrow_args(3)
  let held0 = parent.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = content_view_callback.as_content_view_callback().as_jobject()
  args.set_obj(2, held2)
  let made = m_base_transient_bottom_bar__new.invoke_new(args)
  m_base_transient_bottom_bar__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => BaseTransientBottomBar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseTransientBottomBar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_transient_bottom_bar__new_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getNewBehavior",
  b"()Lcom/google/android/material/behavior/SwipeDismissBehavior;", false,
)

///|
/// signature: ()Lcom/google/android/material/behavior/SwipeDismissBehavior<+Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getNewBehavior()>
pub fn[B] BaseTransientBottomBar::new_behavior(
  self : BaseTransientBottomBar[B],
) -> @ComGoogleAndroidMaterialBehavior.SwipeDismissBehavior[@AndroidView.View] {
  let value = m_base_transient_bottom_bar__new_behavior.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleAndroidMaterialBehavior.SwipeDismissBehavior::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleAndroidMaterialBehavior.SwipeDismissBehavior::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__new_context_view_group_view_content_view_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"<init>", b"(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;Lcom/google/android/material/snackbar/ContentViewCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#BaseTransientBottomBar(android.content.Context,%20android.view.ViewGroup,%20android.view.View,%20com.google.android.material.snackbar.ContentViewCallback)>
pub fn[
  B,
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidView.IsView,
  T3 : IsContentViewCallback,
] BaseTransientBottomBar::new_context_view_group_view_content_view_callback(
  context : T0,
  parent : T1,
  content : T2,
  content_view_callback : T3,
) -> BaseTransientBottomBar[B] {
  let args = m_base_transient_bottom_bar__new_context_view_group_view_content_view_callback.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = content.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = content_view_callback.as_content_view_callback().as_jobject()
  args.set_obj(3, held3)
  let made = m_base_transient_bottom_bar__new_context_view_group_view_content_view_callback.invoke_new(
    args,
  )
  m_base_transient_bottom_bar__new_context_view_group_view_content_view_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => BaseTransientBottomBar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseTransientBottomBar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_transient_bottom_bar__remove_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"removeCallback",
  b"(Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;",
  false,
)

///|
/// Removes the specified callback from the list of callbacks that will be notified of transient bottom bar events.
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<TB;>;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#removeCallback(com.google.android.material.snackbar.BaseTransientBottomBar.BaseCallback)>
pub fn[B : @JniRuntime.JavaObject, T : IsBaseTransientBottomBar_BaseCallback] BaseTransientBottomBar::remove_callback(
  self : BaseTransientBottomBar[B],
  callback : T?,
) -> B {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_base_transient_bottom_bar_base_callback().as_jobject()
  }
  let value = m_base_transient_bottom_bar__remove_callback.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__set_anchor_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setAnchorView",
  b"(Landroid/view/View;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;",
  false,
)

///|
/// Sets the view the `BaseTransientBottomBar` should be anchored above.
/// signature: (Landroid/view/View;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnchorView(android.view.View)>
pub fn[B : @JniRuntime.JavaObject, T : @AndroidView.IsView] BaseTransientBottomBar::set_anchor_view(
  self : BaseTransientBottomBar[B],
  anchor_view : T?,
) -> B {
  let held0 = match anchor_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  let value = m_base_transient_bottom_bar__set_anchor_view.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__set_anchor_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setAnchorView",
  b"(I)Lcom/google/android/material/snackbar/BaseTransientBottomBar;", false,
)

///|
/// Sets the view the `BaseTransientBottomBar` should be anchored above by id.
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnchorView(int)>
pub fn[B : @JniRuntime.JavaObject] BaseTransientBottomBar::set_anchor_view_int(
  self : BaseTransientBottomBar[B],
  anchor_view_id : Int32,
) -> B {
  let value = m_base_transient_bottom_bar__set_anchor_view_int.invoke_obj_i32(
    self.0,
    anchor_view_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__set_anchor_view_layout_listener_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setAnchorViewLayoutListenerEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether the anchor view layout listener is enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnchorViewLayoutListenerEnabled(boolean)>
pub fn[B] BaseTransientBottomBar::set_anchor_view_layout_listener_enabled(
  self : BaseTransientBottomBar[B],
  anchor_view_layout_listener_enabled : Bool,
) -> Unit {
  m_base_transient_bottom_bar__set_anchor_view_layout_listener_enabled.invoke_void_bool(
    self.0,
    anchor_view_layout_listener_enabled,
  )
}

///|
let m_base_transient_bottom_bar__set_animation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setAnimationMode",
  b"(I)Lcom/google/android/material/snackbar/BaseTransientBottomBar;", false,
)

///|
/// Sets the animation mode.
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnimationMode(int)>
pub fn[B : @JniRuntime.JavaObject] BaseTransientBottomBar::set_animation_mode(
  self : BaseTransientBottomBar[B],
  animation_mode : Int32,
) -> B {
  let value = m_base_transient_bottom_bar__set_animation_mode.invoke_obj_i32(
    self.0,
    animation_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__set_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setBehavior",
  b"(Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;",
  false,
)

///|
/// Sets the `BaseTransientBottomBar.Behavior` to be used in this BaseTransientBottomBar}.
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setBehavior(com.google.android.material.snackbar.BaseTransientBottomBar.Behavior)>
pub fn[B : @JniRuntime.JavaObject, T : IsBaseTransientBottomBar_Behavior] BaseTransientBottomBar::set_behavior(
  self : BaseTransientBottomBar[B],
  behavior : T,
) -> B {
  let value = m_base_transient_bottom_bar__set_behavior.invoke_obj_obj(
    self.0,
    behavior.as_base_transient_bottom_bar_behavior().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setDuration",
  b"(I)Lcom/google/android/material/snackbar/BaseTransientBottomBar;", false,
)

///|
/// Set how long to show the view for.
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setDuration(int)>
pub fn[B : @JniRuntime.JavaObject] BaseTransientBottomBar::set_duration(
  self : BaseTransientBottomBar[B],
  duration : Int32,
) -> B {
  let value = m_base_transient_bottom_bar__set_duration.invoke_obj_i32(
    self.0,
    duration,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__set_gesture_inset_bottom_ignored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"setGestureInsetBottomIgnored",
  b"(Z)Lcom/google/android/material/snackbar/BaseTransientBottomBar;", false,
)

///|
/// Sets whether this bottom bar should adjust it's position based on the system gesture area on Android Q and above.
/// signature: (Z)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setGestureInsetBottomIgnored(boolean)>
pub fn[B : @JniRuntime.JavaObject] BaseTransientBottomBar::set_gesture_inset_bottom_ignored(
  self : BaseTransientBottomBar[B],
  gesture_inset_bottom_ignored : Bool,
) -> B {
  let args = m_base_transient_bottom_bar__set_gesture_inset_bottom_ignored.borrow_args(
    1,
  )
  args.set_bool(0, gesture_inset_bottom_ignored)
  let value = m_base_transient_bottom_bar__set_gesture_inset_bottom_ignored.invoke_obj(
    self.0,
    args,
  )
  m_base_transient_bottom_bar__set_gesture_inset_bottom_ignored.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_base_transient_bottom_bar__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"show", b"()V",
  false,
)

///|
/// Show the `BaseTransientBottomBar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#show()>
pub fn[B] BaseTransientBottomBar::show(
  self : BaseTransientBottomBar[B],
) -> Unit {
  m_base_transient_bottom_bar__show.invoke_void_0(self.0)
}

///|
let m_base_transient_bottom_bar__snackbar_base_layout_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getSnackbarBaseLayoutResId",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getSnackbarBaseLayoutResId()>
pub fn[B] BaseTransientBottomBar::snackbar_base_layout_res_id(
  self : BaseTransientBottomBar[B],
) -> Int32 {
  let value = m_base_transient_bottom_bar__snackbar_base_layout_res_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_base_transient_bottom_bar__view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar", b"getView", b"()Landroid/view/View;",
  false,
)

///|
/// Returns the `BaseTransientBottomBar`'s view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getView()>
pub fn[B] BaseTransientBottomBar::view(
  self : BaseTransientBottomBar[B],
) -> @AndroidView.View {
  let value = m_base_transient_bottom_bar__view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, B] BaseTransientBottomBar::cast(
  obj : T,
) -> BaseTransientBottomBar[B]? {
  @JniRuntime.cast(obj.as_jobject())
}
