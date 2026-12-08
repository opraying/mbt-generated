///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$DateBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder>
/// java: android.text.style.TtsSpan$DateBuilder
pub struct TtsSpan_DateBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DateBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DateBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_DateBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DateBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$DateBuilder")
}

///|
pub impl Eq for TtsSpan_DateBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_DateBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_DateBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_DateBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_DateBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_DateBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_DateBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_DateBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_DateBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_DateBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_DateBuilder {
  fn as_tts_span_date_builder(Self) -> TtsSpan_DateBuilder
}

///|
pub impl IsTtsSpan_DateBuilder for TtsSpan_DateBuilder with fn as_tts_span_date_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_DateBuilder with IsTtsSpan_DateBuilder::{
  as_tts_span_date_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_DateBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_DateBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_DateBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_DateBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_DateBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_DateBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_date_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DateBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder#DateBuilder()>
pub fn TtsSpan_DateBuilder::new() -> TtsSpan_DateBuilder {
  let made = m_tts_span_date_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_DateBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DateBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_date_builder__new_integer_integer_integer_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DateBuilder", b"<init>", b"(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder#DateBuilder(java.lang.Integer,%20java.lang.Integer,%20java.lang.Integer,%20java.lang.Integer)>
pub fn[
  T0 : @JavaLang.IsInteger,
  T1 : @JavaLang.IsInteger,
  T2 : @JavaLang.IsInteger,
  T3 : @JavaLang.IsInteger,
] TtsSpan_DateBuilder::new_integer_integer_integer_integer(
  weekday : T0,
  day : T1,
  month : T2,
  year : T3,
) -> TtsSpan_DateBuilder {
  let args = m_tts_span_date_builder__new_integer_integer_integer_integer.borrow_args(
    4,
  )
  let held0 = weekday.as_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = day.as_integer().as_jobject()
  args.set_obj(1, held1)
  let held2 = month.as_integer().as_jobject()
  args.set_obj(2, held2)
  let held3 = year.as_integer().as_jobject()
  args.set_obj(3, held3)
  let made = m_tts_span_date_builder__new_integer_integer_integer_integer.invoke_new(
    args,
  )
  m_tts_span_date_builder__new_integer_integer_integer_integer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => TtsSpan_DateBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DateBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_date_builder__set_day : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DateBuilder", b"setDay", b"(I)Landroid/text/style/TtsSpan$DateBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder#setDay(int)>
pub fn TtsSpan_DateBuilder::set_day(
  self : TtsSpan_DateBuilder,
  day : Int32,
) -> TtsSpan_DateBuilder {
  let value = m_tts_span_date_builder__set_day.invoke_obj_i32(self.0, day)
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DateBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DateBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_date_builder__set_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DateBuilder", b"setMonth", b"(I)Landroid/text/style/TtsSpan$DateBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder#setMonth(int)>
pub fn TtsSpan_DateBuilder::set_month(
  self : TtsSpan_DateBuilder,
  month : Int32,
) -> TtsSpan_DateBuilder {
  let value = m_tts_span_date_builder__set_month.invoke_obj_i32(self.0, month)
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DateBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DateBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_date_builder__set_weekday : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DateBuilder", b"setWeekday", b"(I)Landroid/text/style/TtsSpan$DateBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder#setWeekday(int)>
pub fn TtsSpan_DateBuilder::set_weekday(
  self : TtsSpan_DateBuilder,
  weekday : Int32,
) -> TtsSpan_DateBuilder {
  let value = m_tts_span_date_builder__set_weekday.invoke_obj_i32(
    self.0,
    weekday,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DateBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DateBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_date_builder__set_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DateBuilder", b"setYear", b"(I)Landroid/text/style/TtsSpan$DateBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DateBuilder#setYear(int)>
pub fn TtsSpan_DateBuilder::set_year(
  self : TtsSpan_DateBuilder,
  year : Int32,
) -> TtsSpan_DateBuilder {
  let value = m_tts_span_date_builder__set_year.invoke_obj_i32(self.0, year)
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DateBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DateBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_DateBuilder::cast(
  obj : T,
) -> TtsSpan_DateBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_DateBuilder::set_gender(
  self : TtsSpan_DateBuilder,
  gender : String,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DateBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_DateBuilder::set_animacy(
  self : TtsSpan_DateBuilder,
  animacy : String,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DateBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_DateBuilder::set_multiplicity(
  self : TtsSpan_DateBuilder,
  multiplicity : String,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DateBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_DateBuilder::set_case(
  self : TtsSpan_DateBuilder,
  grammatical_case : String,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DateBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_DateBuilder::build(self : TtsSpan_DateBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_DateBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_DateBuilder::set_string_argument(
  self : TtsSpan_DateBuilder,
  arg : String,
  value : String,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DateBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_DateBuilder::set_int_argument(
  self : TtsSpan_DateBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DateBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_DateBuilder::set_long_argument(
  self : TtsSpan_DateBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_DateBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DateBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
