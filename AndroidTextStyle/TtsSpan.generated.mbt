///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan>
/// java: android.text.style.TtsSpan
pub struct TtsSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan with fn from_jobject(obj) {
  TtsSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan with fn static_class_name() {
  Some(b"android/text/style/TtsSpan")
}

///|
pub impl Eq for TtsSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan with Eq::{equal, not_equal}

///|
pub extend TtsSpan with Hash::{hash_combine, hash}

///|
pub extend TtsSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan with fn to_repr(self) {
  @debug.Repr::opaque_("TtsSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TtsSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan {
  fn as_tts_span(Self) -> TtsSpan
}

///|
pub impl IsTtsSpan for TtsSpan with fn as_tts_span(self) {
  self
}

///|
pub extend TtsSpan with IsTtsSpan::{as_tts_span}

///|
pub impl @AndroidOs.IsParcelable for TtsSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TtsSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for TtsSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend TtsSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl @JavaLang.IsObject for TtsSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ANIMACY_ANIMATE>
pub const TtsSpan_ANIMACY_ANIMATE : String = "android.animate"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ANIMACY_INANIMATE>
pub const TtsSpan_ANIMACY_INANIMATE : String = "android.inanimate"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_ANIMACY>
pub const TtsSpan_ARG_ANIMACY : String = "android.arg.animacy"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_CASE>
pub const TtsSpan_ARG_CASE : String = "android.arg.case"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_COUNTRY_CODE>
pub const TtsSpan_ARG_COUNTRY_CODE : String = "android.arg.country_code"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_CURRENCY>
pub const TtsSpan_ARG_CURRENCY : String = "android.arg.money"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_DAY>
pub const TtsSpan_ARG_DAY : String = "android.arg.day"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_DENOMINATOR>
pub const TtsSpan_ARG_DENOMINATOR : String = "android.arg.denominator"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_DIGITS>
pub const TtsSpan_ARG_DIGITS : String = "android.arg.digits"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_DOMAIN>
pub const TtsSpan_ARG_DOMAIN : String = "android.arg.domain"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_EXTENSION>
pub const TtsSpan_ARG_EXTENSION : String = "android.arg.extension"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_FRACTIONAL_PART>
pub const TtsSpan_ARG_FRACTIONAL_PART : String = "android.arg.fractional_part"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_FRAGMENT_ID>
pub const TtsSpan_ARG_FRAGMENT_ID : String = "android.arg.fragment_id"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_GENDER>
pub const TtsSpan_ARG_GENDER : String = "android.arg.gender"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_HOURS>
pub const TtsSpan_ARG_HOURS : String = "android.arg.hours"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_INTEGER_PART>
pub const TtsSpan_ARG_INTEGER_PART : String = "android.arg.integer_part"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_MINUTES>
pub const TtsSpan_ARG_MINUTES : String = "android.arg.minutes"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_MONTH>
pub const TtsSpan_ARG_MONTH : String = "android.arg.month"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_MULTIPLICITY>
pub const TtsSpan_ARG_MULTIPLICITY : String = "android.arg.multiplicity"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_NUMBER>
pub const TtsSpan_ARG_NUMBER : String = "android.arg.number"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_NUMBER_PARTS>
pub const TtsSpan_ARG_NUMBER_PARTS : String = "android.arg.number_parts"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_NUMERATOR>
pub const TtsSpan_ARG_NUMERATOR : String = "android.arg.numerator"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_PASSWORD>
pub const TtsSpan_ARG_PASSWORD : String = "android.arg.password"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_PATH>
pub const TtsSpan_ARG_PATH : String = "android.arg.path"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_PORT>
pub const TtsSpan_ARG_PORT : String = "android.arg.port"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_PROTOCOL>
pub const TtsSpan_ARG_PROTOCOL : String = "android.arg.protocol"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_QUANTITY>
pub const TtsSpan_ARG_QUANTITY : String = "android.arg.quantity"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_QUERY_STRING>
pub const TtsSpan_ARG_QUERY_STRING : String = "android.arg.query_string"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_TEXT>
pub const TtsSpan_ARG_TEXT : String = "android.arg.text"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_UNIT>
pub const TtsSpan_ARG_UNIT : String = "android.arg.unit"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_USERNAME>
pub const TtsSpan_ARG_USERNAME : String = "android.arg.username"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_VERBATIM>
pub const TtsSpan_ARG_VERBATIM : String = "android.arg.verbatim"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_WEEKDAY>
pub const TtsSpan_ARG_WEEKDAY : String = "android.arg.weekday"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#ARG_YEAR>
pub const TtsSpan_ARG_YEAR : String = "android.arg.year"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_ABLATIVE>
pub const TtsSpan_CASE_ABLATIVE : String = "android.ablative"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_ACCUSATIVE>
pub const TtsSpan_CASE_ACCUSATIVE : String = "android.accusative"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_DATIVE>
pub const TtsSpan_CASE_DATIVE : String = "android.dative"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_GENITIVE>
pub const TtsSpan_CASE_GENITIVE : String = "android.genitive"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_INSTRUMENTAL>
pub const TtsSpan_CASE_INSTRUMENTAL : String = "android.instrumental"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_LOCATIVE>
pub const TtsSpan_CASE_LOCATIVE : String = "android.locative"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_NOMINATIVE>
pub const TtsSpan_CASE_NOMINATIVE : String = "android.nominative"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#CASE_VOCATIVE>
pub const TtsSpan_CASE_VOCATIVE : String = "android.vocative"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#GENDER_FEMALE>
pub const TtsSpan_GENDER_FEMALE : String = "android.female"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#GENDER_MALE>
pub const TtsSpan_GENDER_MALE : String = "android.male"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#GENDER_NEUTRAL>
pub const TtsSpan_GENDER_NEUTRAL : String = "android.neutral"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_APRIL>
pub const TtsSpan_MONTH_APRIL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_AUGUST>
pub const TtsSpan_MONTH_AUGUST : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_DECEMBER>
pub const TtsSpan_MONTH_DECEMBER : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_FEBRUARY>
pub const TtsSpan_MONTH_FEBRUARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_JANUARY>
pub const TtsSpan_MONTH_JANUARY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_JULY>
pub const TtsSpan_MONTH_JULY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_JUNE>
pub const TtsSpan_MONTH_JUNE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_MARCH>
pub const TtsSpan_MONTH_MARCH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_MAY>
pub const TtsSpan_MONTH_MAY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_NOVEMBER>
pub const TtsSpan_MONTH_NOVEMBER : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_OCTOBER>
pub const TtsSpan_MONTH_OCTOBER : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MONTH_SEPTEMBER>
pub const TtsSpan_MONTH_SEPTEMBER : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MULTIPLICITY_DUAL>
pub const TtsSpan_MULTIPLICITY_DUAL : String = "android.dual"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MULTIPLICITY_PLURAL>
pub const TtsSpan_MULTIPLICITY_PLURAL : String = "android.plural"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#MULTIPLICITY_SINGLE>
pub const TtsSpan_MULTIPLICITY_SINGLE : String = "android.single"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_CARDINAL>
pub const TtsSpan_TYPE_CARDINAL : String = "android.type.cardinal"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_DATE>
pub const TtsSpan_TYPE_DATE : String = "android.type.date"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_DECIMAL>
pub const TtsSpan_TYPE_DECIMAL : String = "android.type.decimal"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_DIGITS>
pub const TtsSpan_TYPE_DIGITS : String = "android.type.digits"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_ELECTRONIC>
pub const TtsSpan_TYPE_ELECTRONIC : String = "android.type.electronic"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_FRACTION>
pub const TtsSpan_TYPE_FRACTION : String = "android.type.fraction"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_MEASURE>
pub const TtsSpan_TYPE_MEASURE : String = "android.type.measure"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_MONEY>
pub const TtsSpan_TYPE_MONEY : String = "android.type.money"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_ORDINAL>
pub const TtsSpan_TYPE_ORDINAL : String = "android.type.ordinal"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_TELEPHONE>
pub const TtsSpan_TYPE_TELEPHONE : String = "android.type.telephone"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_TEXT>
pub const TtsSpan_TYPE_TEXT : String = "android.type.text"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_TIME>
pub const TtsSpan_TYPE_TIME : String = "android.type.time"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TYPE_VERBATIM>
pub const TtsSpan_TYPE_VERBATIM : String = "android.type.verbatim"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_FRIDAY>
pub const TtsSpan_WEEKDAY_FRIDAY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_MONDAY>
pub const TtsSpan_WEEKDAY_MONDAY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_SATURDAY>
pub const TtsSpan_WEEKDAY_SATURDAY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_SUNDAY>
pub const TtsSpan_WEEKDAY_SUNDAY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_THURSDAY>
pub const TtsSpan_WEEKDAY_THURSDAY : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_TUESDAY>
pub const TtsSpan_WEEKDAY_TUESDAY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#WEEKDAY_WEDNESDAY>
pub const TtsSpan_WEEKDAY_WEDNESDAY : Int32 = 4

///|
let m_tts_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#describeContents()>
pub fn TtsSpan::describe_contents(self : TtsSpan) -> Int32 {
  let value = m_tts_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_tts_span__get_args : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"getArgs", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#getArgs()>
pub fn TtsSpan::get_args(self : TtsSpan) -> @AndroidOs.PersistableBundle? {
  let value = m_tts_span__get_args.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_tts_span__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"getType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#getType()>
pub fn TtsSpan::get_type(self : TtsSpan) -> String? {
  let value = m_tts_span__get_type.invoke_string_0(self.0)
  value
}

///|
let m_tts_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TtsSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] TtsSpan::new(src : T) -> TtsSpan {
  let made = m_tts_span__new.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => TtsSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span__new_string_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"<init>", b"(Ljava/lang/String;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#TtsSpan(java.lang.String,%20android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] TtsSpan::new_string_persistable_bundle(
  type_ : String,
  args_ : T,
) -> TtsSpan {
  let args = m_tts_span__new_string_persistable_bundle.borrow_args(2)
  args.set_string(0, type_)
  let held1 = args_.as_persistable_bundle().as_jobject()
  args.set_obj(1, held1)
  let made = m_tts_span__new_string_persistable_bundle.invoke_new(args)
  args.drop_locals()
  m_tts_span__new_string_persistable_bundle.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TtsSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#getSpanTypeId()>
pub fn TtsSpan::span_type_id(self : TtsSpan) -> Int32 {
  let value = m_tts_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_tts_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TtsSpan::write_to_parcel(
  self : TtsSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_tts_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan::cast(obj : T) -> TtsSpan? {
  @JniRuntime.cast(obj.as_jobject())
}
