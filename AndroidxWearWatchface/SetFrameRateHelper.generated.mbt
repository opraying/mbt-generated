///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/SetFrameRateHelper>
/// java: androidx.wear.watchface.SetFrameRateHelper
pub struct SetFrameRateHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SetFrameRateHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SetFrameRateHelper with fn from_jobject(obj) {
  SetFrameRateHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for SetFrameRateHelper with fn static_class_name() {
  Some(b"androidx/wear/watchface/SetFrameRateHelper")
}

///|
pub impl Eq for SetFrameRateHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SetFrameRateHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SetFrameRateHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SetFrameRateHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SetFrameRateHelper with Eq::{equal, not_equal}

///|
pub extend SetFrameRateHelper with Hash::{hash_combine, hash}

///|
pub extend SetFrameRateHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for SetFrameRateHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SetFrameRateHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SetFrameRateHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsSetFrameRateHelper {
  fn as_set_frame_rate_helper(Self) -> SetFrameRateHelper
}

///|
pub impl IsSetFrameRateHelper for SetFrameRateHelper with fn as_set_frame_rate_helper(
  self,
) {
  self
}

///|
pub extend SetFrameRateHelper with IsSetFrameRateHelper::{
  as_set_frame_rate_helper,
}

///|
pub impl @JavaLang.IsObject for SetFrameRateHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SetFrameRateHelper with @JavaLang.IsObject::{as_object}

///|
let f_set_frame_rate_helper__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/SetFrameRateHelper", b"Companion", b"Landroidx/wear/watchface/SetFrameRateHelper$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/SetFrameRateHelper#Companion>
pub fn SetFrameRateHelper::get_companion() -> SetFrameRateHelper_Companion {
  match f_set_frame_rate_helper__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SetFrameRateHelper_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SetFrameRateHelper_Companion::from_jobject(obj)
  }
}

///|
let m_set_frame_rate_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/SetFrameRateHelper", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/SetFrameRateHelper#SetFrameRateHelper()>
pub fn SetFrameRateHelper::new() -> SetFrameRateHelper {
  let made = m_set_frame_rate_helper__new.invoke_new_0()
  match made {
    Some(obj) => SetFrameRateHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SetFrameRateHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SetFrameRateHelper::cast(
  obj : T,
) -> SetFrameRateHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
