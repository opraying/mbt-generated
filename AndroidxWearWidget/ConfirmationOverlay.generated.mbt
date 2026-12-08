///|
/// Displays a full-screen confirmation animation with optional text and then hides it.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay>
/// java: androidx.wear.widget.ConfirmationOverlay
pub struct ConfirmationOverlay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay with fn from_jobject(
  obj,
) {
  ConfirmationOverlay(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay with fn static_class_name() {
  Some(b"androidx/wear/widget/ConfirmationOverlay")
}

///|
pub impl Eq for ConfirmationOverlay with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConfirmationOverlay with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConfirmationOverlay with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConfirmationOverlay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConfirmationOverlay with Eq::{equal, not_equal}

///|
pub extend ConfirmationOverlay with Hash::{hash_combine, hash}

///|
pub extend ConfirmationOverlay with Show::{output, to_string}

///|
pub impl @debug.Debug for ConfirmationOverlay with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConfirmationOverlay",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConfirmationOverlay with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfirmationOverlay {
  fn as_confirmation_overlay(Self) -> ConfirmationOverlay
}

///|
pub impl IsConfirmationOverlay for ConfirmationOverlay with fn as_confirmation_overlay(
  self,
) {
  self
}

///|
pub extend ConfirmationOverlay with IsConfirmationOverlay::{
  as_confirmation_overlay,
}

///|
pub impl @JavaLang.IsObject for ConfirmationOverlay with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConfirmationOverlay with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#DEFAULT_ANIMATION_DURATION_MS>
pub const ConfirmationOverlay_DEFAULT_ANIMATION_DURATION_MS : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#FAILURE_ANIMATION>
pub const ConfirmationOverlay_FAILURE_ANIMATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#OPEN_ON_PHONE_ANIMATION>
pub const ConfirmationOverlay_OPEN_ON_PHONE_ANIMATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#SUCCESS_ANIMATION>
pub const ConfirmationOverlay_SUCCESS_ANIMATION : Int32 = 0

///|
let m_confirmation_overlay__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"hide", b"()V", false,
)

///|
/// Starts a fadeout animation and removes the view once finished.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#hide()>
pub fn ConfirmationOverlay::hide(self : ConfirmationOverlay) -> Unit {
  m_confirmation_overlay__hide.invoke_void_0(self.0)
}

///|
let m_confirmation_overlay__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#ConfirmationOverlay()>
pub fn ConfirmationOverlay::new() -> ConfirmationOverlay {
  let made = m_confirmation_overlay__new.invoke_new_0()
  match made {
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_confirmation_overlay__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"setDuration", b"(I)Landroidx/wear/widget/ConfirmationOverlay;",
  false,
)

///|
/// Sets the duration in milliseconds which controls how long the animation will be displayed.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#setDuration(int)>
pub fn ConfirmationOverlay::set_duration(
  self : ConfirmationOverlay,
  millis : Int32,
) -> ConfirmationOverlay {
  let value = m_confirmation_overlay__set_duration.invoke_obj_i32(
    self.0,
    millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
  }
}

///|
let m_confirmation_overlay__set_finished_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"setFinishedAnimationListener", b"(Landroidx/wear/widget/ConfirmationOverlay$OnAnimationFinishedListener;)Landroidx/wear/widget/ConfirmationOverlay;",
  false,
)

///|
/// Sets the `OnAnimationFinishedListener` which will be invoked once the overlay is no longer visible.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#setFinishedAnimationListener(androidx.wear.widget.ConfirmationOverlay.OnAnimationFinishedListener)>
pub fn[T : IsConfirmationOverlay_OnAnimationFinishedListener] ConfirmationOverlay::set_finished_animation_listener(
  self : ConfirmationOverlay,
  listener : T?,
) -> ConfirmationOverlay {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_confirmation_overlay_on_animation_finished_listener().as_jobject()
  }
  let value = m_confirmation_overlay__set_finished_animation_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
  }
}

///|
let m_confirmation_overlay__set_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"setMessage", b"(Ljava/lang/CharSequence;)Landroidx/wear/widget/ConfirmationOverlay;",
  false,
)

///|
/// Sets a message which will be displayed at the same time as the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#setMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ConfirmationOverlay::set_message(
  self : ConfirmationOverlay,
  message : T,
) -> ConfirmationOverlay {
  let value = m_confirmation_overlay__set_message.invoke_obj_obj(
    self.0,
    message.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
  }
}

///|
let m_confirmation_overlay__set_message_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"setMessage", b"(Ljava/lang/String;)Landroidx/wear/widget/ConfirmationOverlay;",
  false,
)

///|
/// Sets a message which will be displayed at the same time as the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#setMessage(java.lang.String)>
pub fn ConfirmationOverlay::set_message_string(
  self : ConfirmationOverlay,
  message : String,
) -> ConfirmationOverlay {
  let args = m_confirmation_overlay__set_message_string.borrow_args(1)
  args.set_string(0, message)
  let value = m_confirmation_overlay__set_message_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_confirmation_overlay__set_message_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
  }
}

///|
let m_confirmation_overlay__set_on_animation_finished_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"setOnAnimationFinishedListener",
  b"(Landroidx/wear/widget/ConfirmationOverlay$OnAnimationFinishedListener;)Landroidx/wear/widget/ConfirmationOverlay;",
  false,
)

///|
/// Sets the `OnAnimationFinishedListener` which will be invoked once the overlay is no longer visible.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#setOnAnimationFinishedListener(androidx.wear.widget.ConfirmationOverlay.OnAnimationFinishedListener)>
pub fn[T : IsConfirmationOverlay_OnAnimationFinishedListener] ConfirmationOverlay::set_on_animation_finished_listener(
  self : ConfirmationOverlay,
  listener : T?,
) -> ConfirmationOverlay {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_confirmation_overlay_on_animation_finished_listener().as_jobject()
  }
  let value = m_confirmation_overlay__set_on_animation_finished_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
  }
}

///|
let m_confirmation_overlay__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"setType", b"(I)Landroidx/wear/widget/ConfirmationOverlay;",
  false,
)

///|
/// Sets the `OverlayType` which controls which animation is displayed.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#setType(int)>
pub fn ConfirmationOverlay::set_type(
  self : ConfirmationOverlay,
  type_ : Int32,
) -> ConfirmationOverlay {
  let value = m_confirmation_overlay__set_type.invoke_obj_i32(self.0, type_)
  match value {
    None => {
      @JniRuntime.abort_null()
      ConfirmationOverlay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConfirmationOverlay::from_jobject(obj)
  }
}

///|
let m_confirmation_overlay__show_above : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"showAbove", b"(Landroid/view/View;)V",
  false,
)

///|
/// Adds the overlay as a child of `view.getRootView()`, removing it when complete.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#showAbove(android.view.View)>
pub fn[T : @AndroidView.IsView] ConfirmationOverlay::show_above(
  self : ConfirmationOverlay,
  view : T,
) -> Unit {
  m_confirmation_overlay__show_above.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_confirmation_overlay__show_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay", b"showOn", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Adds the overlay as a content view to the `activity`, removing it when complete.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay#showOn(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ConfirmationOverlay::show_on(
  self : ConfirmationOverlay,
  activity : T,
) -> Unit {
  m_confirmation_overlay__show_on.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ConfirmationOverlay::cast(
  obj : T,
) -> ConfirmationOverlay? {
  @JniRuntime.cast(obj.as_jobject())
}
