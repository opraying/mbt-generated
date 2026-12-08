///|
/// Implement this callback to act on particular stage of the dismissal.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/DismissibleFrameLayout.Callback>
/// java: androidx.wear.widget.DismissibleFrameLayout$Callback
pub struct DismissibleFrameLayout_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DismissibleFrameLayout_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DismissibleFrameLayout_Callback with fn from_jobject(
  obj,
) {
  DismissibleFrameLayout_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for DismissibleFrameLayout_Callback with fn static_class_name() {
  Some(b"androidx/wear/widget/DismissibleFrameLayout$Callback")
}

///|
pub impl Eq for DismissibleFrameLayout_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DismissibleFrameLayout_Callback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DismissibleFrameLayout_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DismissibleFrameLayout_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DismissibleFrameLayout_Callback with Eq::{equal, not_equal}

///|
pub extend DismissibleFrameLayout_Callback with Hash::{hash_combine, hash}

///|
pub extend DismissibleFrameLayout_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for DismissibleFrameLayout_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DismissibleFrameLayout_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DismissibleFrameLayout_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsDismissibleFrameLayout_Callback {
  fn as_dismissible_frame_layout_callback(Self) -> DismissibleFrameLayout_Callback
}

///|
pub impl IsDismissibleFrameLayout_Callback for DismissibleFrameLayout_Callback with fn as_dismissible_frame_layout_callback(
  self,
) {
  self
}

///|
pub extend DismissibleFrameLayout_Callback with IsDismissibleFrameLayout_Callback::{
  as_dismissible_frame_layout_callback,
}

///|
pub impl @JavaLang.IsObject for DismissibleFrameLayout_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DismissibleFrameLayout_Callback with @JavaLang.IsObject::{as_object}

///|
let m_dismissible_frame_layout_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/DismissibleFrameLayout$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/DismissibleFrameLayout.Callback#Callback()>
pub fn DismissibleFrameLayout_Callback::new() -> DismissibleFrameLayout_Callback {
  let made = m_dismissible_frame_layout_callback__new.invoke_new_0()
  match made {
    Some(obj) => DismissibleFrameLayout_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DismissibleFrameLayout_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dismissible_frame_layout_callback__on_dismiss_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/DismissibleFrameLayout$Callback", b"onDismissCanceled",
  b"(Landroidx/wear/widget/DismissibleFrameLayout;)V", false,
)

///|
/// Notifies listeners the dismissal is canceled.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/DismissibleFrameLayout.Callback#onDismissCanceled(androidx.wear.widget.DismissibleFrameLayout)>
pub fn[T : IsDismissibleFrameLayout] DismissibleFrameLayout_Callback::on_dismiss_canceled(
  self : DismissibleFrameLayout_Callback,
  layout : T,
) -> Unit {
  m_dismissible_frame_layout_callback__on_dismiss_canceled.invoke_void_obj(
    self.0,
    layout.as_dismissible_frame_layout().as_jobject(),
  )
}

///|
let m_dismissible_frame_layout_callback__on_dismiss_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/DismissibleFrameLayout$Callback", b"onDismissFinished",
  b"(Landroidx/wear/widget/DismissibleFrameLayout;)V", false,
)

///|
/// Notifies listeners the dismissal is complete and the view now off screen.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/DismissibleFrameLayout.Callback#onDismissFinished(androidx.wear.widget.DismissibleFrameLayout)>
pub fn[T : IsDismissibleFrameLayout] DismissibleFrameLayout_Callback::on_dismiss_finished(
  self : DismissibleFrameLayout_Callback,
  layout : T,
) -> Unit {
  m_dismissible_frame_layout_callback__on_dismiss_finished.invoke_void_obj(
    self.0,
    layout.as_dismissible_frame_layout().as_jobject(),
  )
}

///|
let m_dismissible_frame_layout_callback__on_dismiss_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/DismissibleFrameLayout$Callback", b"onDismissStarted", b"(Landroidx/wear/widget/DismissibleFrameLayout;)V",
  false,
)

///|
/// Notifies listeners the dismissal is started.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/DismissibleFrameLayout.Callback#onDismissStarted(androidx.wear.widget.DismissibleFrameLayout)>
pub fn[T : IsDismissibleFrameLayout] DismissibleFrameLayout_Callback::on_dismiss_started(
  self : DismissibleFrameLayout_Callback,
  layout : T,
) -> Unit {
  m_dismissible_frame_layout_callback__on_dismiss_started.invoke_void_obj(
    self.0,
    layout.as_dismissible_frame_layout().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DismissibleFrameLayout_Callback::cast(
  obj : T,
) -> DismissibleFrameLayout_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
