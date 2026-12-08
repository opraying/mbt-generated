///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/CountUpTimeReference>
/// java: androidx.wear.watchface.complications.data.CountUpTimeReference
pub struct CountUpTimeReference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CountUpTimeReference with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CountUpTimeReference with fn from_jobject(
  obj,
) {
  CountUpTimeReference(obj)
}

///|
pub impl @JniRuntime.JavaObject for CountUpTimeReference with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/CountUpTimeReference")
}

///|
pub impl Eq for CountUpTimeReference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CountUpTimeReference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CountUpTimeReference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CountUpTimeReference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CountUpTimeReference with Eq::{equal, not_equal}

///|
pub extend CountUpTimeReference with Hash::{hash_combine, hash}

///|
pub extend CountUpTimeReference with Show::{output, to_string}

///|
pub impl @debug.Debug for CountUpTimeReference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CountUpTimeReference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CountUpTimeReference with @debug.Debug::{to_repr}

///|
pub(open) trait IsCountUpTimeReference {
  fn as_count_up_time_reference(Self) -> CountUpTimeReference
}

///|
pub impl IsCountUpTimeReference for CountUpTimeReference with fn as_count_up_time_reference(
  self,
) {
  self
}

///|
pub extend CountUpTimeReference with IsCountUpTimeReference::{
  as_count_up_time_reference,
}

///|
pub impl @JavaLang.IsObject for CountUpTimeReference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CountUpTimeReference with @JavaLang.IsObject::{as_object}

///|
let m_count_up_time_reference__instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/CountUpTimeReference", b"getInstant",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/CountUpTimeReference#getInstant()>
pub fn CountUpTimeReference::instant(
  self : CountUpTimeReference,
) -> @JavaTime.Instant {
  let value = m_count_up_time_reference__instant.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_count_up_time_reference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/CountUpTimeReference", b"<init>",
  b"(Ljava/time/Instant;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/CountUpTimeReference#CountUpTimeReference(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] CountUpTimeReference::new(
  instant : T,
) -> CountUpTimeReference {
  let made = m_count_up_time_reference__new.invoke_new_obj(
    instant.as_instant().as_jobject(),
  )
  match made {
    Some(obj) => CountUpTimeReference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CountUpTimeReference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CountUpTimeReference::cast(
  obj : T,
) -> CountUpTimeReference? {
  @JniRuntime.cast(obj.as_jobject())
}
