///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/CountDownTimeReference>
/// java: androidx.wear.watchface.complications.data.CountDownTimeReference
pub struct CountDownTimeReference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CountDownTimeReference with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CountDownTimeReference with fn from_jobject(
  obj,
) {
  CountDownTimeReference(obj)
}

///|
pub impl @JniRuntime.JavaObject for CountDownTimeReference with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/CountDownTimeReference")
}

///|
pub impl Eq for CountDownTimeReference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CountDownTimeReference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CountDownTimeReference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CountDownTimeReference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CountDownTimeReference with Eq::{equal, not_equal}

///|
pub extend CountDownTimeReference with Hash::{hash_combine, hash}

///|
pub extend CountDownTimeReference with Show::{output, to_string}

///|
pub impl @debug.Debug for CountDownTimeReference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CountDownTimeReference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CountDownTimeReference with @debug.Debug::{to_repr}

///|
pub(open) trait IsCountDownTimeReference {
  fn as_count_down_time_reference(Self) -> CountDownTimeReference
}

///|
pub impl IsCountDownTimeReference for CountDownTimeReference with fn as_count_down_time_reference(
  self,
) {
  self
}

///|
pub extend CountDownTimeReference with IsCountDownTimeReference::{
  as_count_down_time_reference,
}

///|
pub impl @JavaLang.IsObject for CountDownTimeReference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CountDownTimeReference with @JavaLang.IsObject::{as_object}

///|
let m_count_down_time_reference__instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/CountDownTimeReference", b"getInstant",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/CountDownTimeReference#getInstant()>
pub fn CountDownTimeReference::instant(
  self : CountDownTimeReference,
) -> @JavaTime.Instant {
  let value = m_count_down_time_reference__instant.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_count_down_time_reference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/CountDownTimeReference", b"<init>",
  b"(Ljava/time/Instant;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/CountDownTimeReference#CountDownTimeReference(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] CountDownTimeReference::new(
  instant : T,
) -> CountDownTimeReference {
  let made = m_count_down_time_reference__new.invoke_new_obj(
    instant.as_instant().as_jobject(),
  )
  match made {
    Some(obj) => CountDownTimeReference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CountDownTimeReference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CountDownTimeReference::cast(
  obj : T,
) -> CountDownTimeReference? {
  @JniRuntime.cast(obj.as_jobject())
}
