///|
/// Docs: <https://developer.android.com/reference/android/R.transition>
/// java: android.R$transition
pub struct R_transition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_transition with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_transition with fn from_jobject(obj) {
  R_transition(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_transition with fn static_class_name() {
  Some(b"android/R$transition")
}

///|
pub impl Eq for R_transition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_transition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_transition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_transition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_transition with Eq::{equal, not_equal}

///|
pub extend R_transition with Hash::{hash_combine, hash}

///|
pub extend R_transition with Show::{output, to_string}

///|
pub impl @debug.Debug for R_transition with fn to_repr(self) {
  @debug.Repr::opaque_("R_transition", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_transition with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_transition {
  fn as_r_transition(Self) -> R_transition
}

///|
pub impl IsR_transition for R_transition with fn as_r_transition(self) {
  self
}

///|
pub extend R_transition with IsR_transition::{as_r_transition}

///|
pub impl @JavaLang.IsObject for R_transition with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_transition with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#explode>
pub const R_transition_explode : Int32 = 17760259

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#fade>
pub const R_transition_fade : Int32 = 17760258

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#move>
pub const R_transition_move : Int32 = 17760257

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#no_transition>
pub const R_transition_no_transition : Int32 = 17760256

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#slide_bottom>
pub const R_transition_slide_bottom : Int32 = 17760260

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#slide_left>
pub const R_transition_slide_left : Int32 = 17760263

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#slide_right>
pub const R_transition_slide_right : Int32 = 17760262

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#slide_top>
pub const R_transition_slide_top : Int32 = 17760261

///|
let m_r_transition__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$transition", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.transition#transition()>
pub fn R_transition::new() -> R_transition {
  let made = m_r_transition__new.invoke_new_0()
  match made {
    Some(obj) => R_transition::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_transition::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_transition::cast(obj : T) -> R_transition? {
  @JniRuntime.cast(obj.as_jobject())
}
