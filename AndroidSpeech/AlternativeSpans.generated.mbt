///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans>
/// java: android.speech.AlternativeSpans
pub struct AlternativeSpans(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlternativeSpans with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlternativeSpans with fn from_jobject(obj) {
  AlternativeSpans(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlternativeSpans with fn static_class_name() {
  Some(b"android/speech/AlternativeSpans")
}

///|
pub impl Eq for AlternativeSpans with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlternativeSpans with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlternativeSpans with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlternativeSpans with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlternativeSpans with Eq::{equal, not_equal}

///|
pub extend AlternativeSpans with Hash::{hash_combine, hash}

///|
pub extend AlternativeSpans with Show::{output, to_string}

///|
pub impl @debug.Debug for AlternativeSpans with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlternativeSpans",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlternativeSpans with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlternativeSpans {
  fn as_alternative_spans(Self) -> AlternativeSpans
}

///|
pub impl IsAlternativeSpans for AlternativeSpans with fn as_alternative_spans(
  self,
) {
  self
}

///|
pub extend AlternativeSpans with IsAlternativeSpans::{as_alternative_spans}

///|
pub impl @AndroidOs.IsParcelable for AlternativeSpans with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AlternativeSpans with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AlternativeSpans with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlternativeSpans with @JavaLang.IsObject::{as_object}

///|
let f_alternative_spans__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/AlternativeSpans", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/speech/AlternativeSpans;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#CREATOR>
pub fn AlternativeSpans::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_alternative_spans__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AlternativeSpans::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#describeContents()>
pub fn AlternativeSpans::describe_contents(
  self : AlternativeSpans,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_spans__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AlternativeSpans::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AlternativeSpans::equals(
  self : AlternativeSpans,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_alternative_spans__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn AlternativeSpans::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#hashCode()>
pub fn AlternativeSpans::hash_code(
  self : AlternativeSpans,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_spans__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AlternativeSpans::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"<init>", b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/speech/AlternativeSpan;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#AlternativeSpans(java.util.List)>
pub fn[T : @JavaUtil.IsList] AlternativeSpans::new(
  spans : T,
) -> AlternativeSpans raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_alternative_spans__new.invoke_new_obj(
    spans.as_list().as_jobject(),
  )
  match made {
    Some(obj) => AlternativeSpans::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlternativeSpans::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AlternativeSpans::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"getSpans", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/speech/AlternativeSpan;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#getSpans()>
pub fn AlternativeSpans::spans(
  self : AlternativeSpans,
) -> @JavaUtil.List[AlternativeSpan] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_spans__spans.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AlternativeSpans::spans_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#toString()>
pub fn AlternativeSpans::to_string_(
  self : AlternativeSpans,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_spans__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AlternativeSpans::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_spans__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpans", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpans#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AlternativeSpans::write_to_parcel(
  self : AlternativeSpans,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_alternative_spans__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AlternativeSpans::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlternativeSpans::cast(
  obj : T,
) -> AlternativeSpans? {
  @JniRuntime.cast(obj.as_jobject())
}
