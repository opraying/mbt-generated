///|
/// Interface for listeners to be notified when the `ConfirmationOverlay` animation has finished and its `View` has been removed.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay.OnAnimationFinishedListener>
/// java: androidx.wear.widget.ConfirmationOverlay$OnAnimationFinishedListener
pub struct ConfirmationOverlay_OnAnimationFinishedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay_OnAnimationFinishedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay_OnAnimationFinishedListener with fn from_jobject(
  obj,
) {
  ConfirmationOverlay_OnAnimationFinishedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay_OnAnimationFinishedListener with fn static_class_name() {
  Some(b"androidx/wear/widget/ConfirmationOverlay$OnAnimationFinishedListener")
}

///|
pub impl Eq for ConfirmationOverlay_OnAnimationFinishedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ConfirmationOverlay_OnAnimationFinishedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConfirmationOverlay_OnAnimationFinishedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ConfirmationOverlay_OnAnimationFinishedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConfirmationOverlay_OnAnimationFinishedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsConfirmationOverlay_OnAnimationFinishedListener {
  fn as_confirmation_overlay_on_animation_finished_listener(Self) -> ConfirmationOverlay_OnAnimationFinishedListener
}

///|
pub impl IsConfirmationOverlay_OnAnimationFinishedListener for ConfirmationOverlay_OnAnimationFinishedListener with fn as_confirmation_overlay_on_animation_finished_listener(
  self,
) {
  self
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with IsConfirmationOverlay_OnAnimationFinishedListener::{
  as_confirmation_overlay_on_animation_finished_listener,
}

///|
pub impl @JavaLang.IsObject for ConfirmationOverlay_OnAnimationFinishedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConfirmationOverlay_OnAnimationFinishedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_confirmation_overlay_on_animation_finished_listener__on_animation_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ConfirmationOverlay$OnAnimationFinishedListener", b"onAnimationFinished",
  b"()V", false,
)

///|
/// Called when the confirmation animation is finished.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay.OnAnimationFinishedListener#onAnimationFinished()>
pub fn ConfirmationOverlay_OnAnimationFinishedListener::on_animation_finished(
  self : ConfirmationOverlay_OnAnimationFinishedListener,
) -> Unit {
  m_confirmation_overlay_on_animation_finished_listener__on_animation_finished.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ConfirmationOverlay_OnAnimationFinishedListener::cast(
  obj : T,
) -> ConfirmationOverlay_OnAnimationFinishedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.ConfirmationOverlay$OnAnimationFinishedListener.onAnimationFinished`.
pub fn ConfirmationOverlay_OnAnimationFinishedListener::implement(
  on_animation_finished : () -> Unit raise?,
) -> ConfirmationOverlay_OnAnimationFinishedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/ConfirmationOverlay$OnAnimationFinishedListener"],
    (__sig, _args) => {
      if __sig == "onAnimationFinished()V" {
        on_animation_finished()
        None
      } else {
        None
      }
    },
  )
  ConfirmationOverlay_OnAnimationFinishedListener::from_jobject(__proxy)
}
