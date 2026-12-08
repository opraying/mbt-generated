///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan>
/// java: android.speech.AlternativeSpan
pub struct AlternativeSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlternativeSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlternativeSpan with fn from_jobject(obj) {
  AlternativeSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlternativeSpan with fn static_class_name() {
  Some(b"android/speech/AlternativeSpan")
}

///|
pub impl Eq for AlternativeSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlternativeSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlternativeSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlternativeSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlternativeSpan with Eq::{equal, not_equal}

///|
pub extend AlternativeSpan with Hash::{hash_combine, hash}

///|
pub extend AlternativeSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for AlternativeSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlternativeSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlternativeSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlternativeSpan {
  fn as_alternative_span(Self) -> AlternativeSpan
}

///|
pub impl IsAlternativeSpan for AlternativeSpan with fn as_alternative_span(self) {
  self
}

///|
pub extend AlternativeSpan with IsAlternativeSpan::{as_alternative_span}

///|
pub impl @AndroidOs.IsParcelable for AlternativeSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AlternativeSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AlternativeSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlternativeSpan with @JavaLang.IsObject::{as_object}

///|
let f_alternative_span__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/AlternativeSpan", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/speech/AlternativeSpan;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#CREATOR>
pub fn AlternativeSpan::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_alternative_span__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AlternativeSpan::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__alternatives : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"getAlternatives", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#getAlternatives()>
pub fn AlternativeSpan::alternatives(
  self : AlternativeSpan,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_span__alternatives.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AlternativeSpan::alternatives_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#describeContents()>
pub fn AlternativeSpan::describe_contents(
  self : AlternativeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AlternativeSpan::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__end_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"getEndPosition", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#getEndPosition()>
pub fn AlternativeSpan::end_position(
  self : AlternativeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_span__end_position.invoke_i32_0(self.0)
  value
}

///|
pub fn AlternativeSpan::end_position_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AlternativeSpan::equals(
  self : AlternativeSpan,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_alternative_span__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn AlternativeSpan::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#hashCode()>
pub fn AlternativeSpan::hash_code(
  self : AlternativeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_span__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AlternativeSpan::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"<init>", b"(IILjava/util/List;)V", false,
)

///|
/// signature: (IILjava/util/List<Ljava/lang/String;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#AlternativeSpan(int,%20int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] AlternativeSpan::new(
  start_position : Int32,
  end_position : Int32,
  alternatives : T,
) -> AlternativeSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_alternative_span__new.borrow_args(3)
  args.set_i32(0, start_position)
  args.set_i32(1, end_position)
  let held2 = alternatives.as_list().as_jobject()
  args.set_obj(2, held2)
  let made = m_alternative_span__new.invoke_new(args)
  m_alternative_span__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => AlternativeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlternativeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AlternativeSpan::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__start_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"getStartPosition", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#getStartPosition()>
pub fn AlternativeSpan::start_position(
  self : AlternativeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_span__start_position.invoke_i32_0(self.0)
  value
}

///|
pub fn AlternativeSpan::start_position_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#toString()>
pub fn AlternativeSpan::to_string_(
  self : AlternativeSpan,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_alternative_span__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AlternativeSpan::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alternative_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/AlternativeSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/AlternativeSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AlternativeSpan::write_to_parcel(
  self : AlternativeSpan,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_alternative_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AlternativeSpan::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlternativeSpan::cast(
  obj : T,
) -> AlternativeSpan? {
  @JniRuntime.cast(obj.as_jobject())
}
