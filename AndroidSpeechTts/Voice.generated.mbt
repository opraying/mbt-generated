///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice>
/// java: android.speech.tts.Voice
pub struct Voice(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Voice with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Voice with fn from_jobject(obj) {
  Voice(obj)
}

///|
pub impl @JniRuntime.JavaObject for Voice with fn static_class_name() {
  Some(b"android/speech/tts/Voice")
}

///|
pub impl Eq for Voice with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Voice with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Voice with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Voice with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Voice with Eq::{equal, not_equal}

///|
pub extend Voice with Hash::{hash_combine, hash}

///|
pub extend Voice with Show::{output, to_string}

///|
pub impl @debug.Debug for Voice with fn to_repr(self) {
  @debug.Repr::opaque_("Voice", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Voice with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoice {
  fn as_voice(Self) -> Voice
}

///|
pub impl IsVoice for Voice with fn as_voice(self) {
  self
}

///|
pub extend Voice with IsVoice::{as_voice}

///|
pub impl @AndroidOs.IsParcelable for Voice with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Voice with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Voice with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Voice with @JavaLang.IsObject::{as_object}

///|
let f_voice__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/tts/Voice", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/speech/tts/Voice;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#CREATOR>
pub fn Voice::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_voice__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#LATENCY_HIGH>
pub const Voice_LATENCY_HIGH : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#LATENCY_LOW>
pub const Voice_LATENCY_LOW : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#LATENCY_NORMAL>
pub const Voice_LATENCY_NORMAL : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#LATENCY_VERY_HIGH>
pub const Voice_LATENCY_VERY_HIGH : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#LATENCY_VERY_LOW>
pub const Voice_LATENCY_VERY_LOW : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#QUALITY_HIGH>
pub const Voice_QUALITY_HIGH : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#QUALITY_LOW>
pub const Voice_QUALITY_LOW : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#QUALITY_NORMAL>
pub const Voice_QUALITY_NORMAL : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#QUALITY_VERY_HIGH>
pub const Voice_QUALITY_VERY_HIGH : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#QUALITY_VERY_LOW>
pub const Voice_QUALITY_VERY_LOW : Int32 = 100

///|
let m_voice__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#describeContents()>
pub fn Voice::describe_contents(self : Voice) -> Int32 {
  let value = m_voice__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_voice__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Voice::equals(self : Voice, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_voice__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_voice__features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"getFeatures", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#getFeatures()>
pub fn Voice::features(self : Voice) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_voice__features.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_voice__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#hashCode()>
pub fn Voice::hash_code(self : Voice) -> Int32 {
  let value = m_voice__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_voice__is_network_connection_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"isNetworkConnectionRequired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#isNetworkConnectionRequired()>
pub fn Voice::is_network_connection_required(self : Voice) -> Bool {
  let value = m_voice__is_network_connection_required.invoke_bool_0(self.0)
  value
}

///|
let m_voice__latency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"getLatency", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#getLatency()>
pub fn Voice::latency(self : Voice) -> Int32 {
  let value = m_voice__latency.invoke_i32_0(self.0)
  value
}

///|
let m_voice__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"getLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#getLocale()>
pub fn Voice::locale(self : Voice) -> @JavaUtil.Locale? {
  let value = m_voice__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_voice__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#getName()>
pub fn Voice::name(self : Voice) -> String? {
  let value = m_voice__name.invoke_string_0(self.0)
  value
}

///|
let m_voice__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"<init>", b"(Ljava/lang/String;Ljava/util/Locale;IIZLjava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/Locale;IIZLjava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#Voice(java.lang.String,%20java.util.Locale,%20int,%20int,%20boolean,%20java.util.Set)>
pub fn[T1 : @JavaUtil.IsLocale, T5 : @JavaUtil.IsSet] Voice::new(
  name : String,
  locale : T1,
  quality : Int32,
  latency : Int32,
  requires_network_connection : Bool,
  features : T5,
) -> Voice {
  let args = m_voice__new.borrow_args(6)
  args.set_string(0, name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, quality)
  args.set_i32(3, latency)
  args.set_bool(4, requires_network_connection)
  let held5 = features.as_set().as_jobject()
  args.set_obj(5, held5)
  let made = m_voice__new.invoke_new(args)
  args.drop_locals()
  m_voice__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => Voice::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Voice::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_voice__quality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"getQuality", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#getQuality()>
pub fn Voice::quality(self : Voice) -> Int32 {
  let value = m_voice__quality.invoke_i32_0(self.0)
  value
}

///|
let m_voice__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#toString()>
pub fn Voice::to_string_(self : Voice) -> String? {
  let value = m_voice__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_voice__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/Voice", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/Voice#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Voice::write_to_parcel(
  self : Voice,
  dest : T,
  flags : Int32,
) -> Unit {
  m_voice__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Voice::cast(obj : T) -> Voice? {
  @JniRuntime.cast(obj.as_jobject())
}
