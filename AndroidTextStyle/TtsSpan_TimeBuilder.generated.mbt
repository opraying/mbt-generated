///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$TimeBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TimeBuilder>
/// java: android.text.style.TtsSpan$TimeBuilder
pub struct TtsSpan_TimeBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TimeBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TimeBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_TimeBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TimeBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$TimeBuilder")
}

///|
pub impl Eq for TtsSpan_TimeBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_TimeBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_TimeBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_TimeBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_TimeBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_TimeBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_TimeBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_TimeBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_TimeBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_TimeBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_TimeBuilder {
  fn as_tts_span_time_builder(Self) -> TtsSpan_TimeBuilder
}

///|
pub impl IsTtsSpan_TimeBuilder for TtsSpan_TimeBuilder with fn as_tts_span_time_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_TimeBuilder with IsTtsSpan_TimeBuilder::{
  as_tts_span_time_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_TimeBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_TimeBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_TimeBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_TimeBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_TimeBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_TimeBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_time_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TimeBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TimeBuilder#TimeBuilder()>
pub fn TtsSpan_TimeBuilder::new() -> TtsSpan_TimeBuilder {
  let made = m_tts_span_time_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_TimeBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TimeBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_time_builder__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TimeBuilder", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TimeBuilder#TimeBuilder(int,%20int)>
pub fn TtsSpan_TimeBuilder::new_int_int(
  hours : Int32,
  minutes : Int32,
) -> TtsSpan_TimeBuilder {
  let args = m_tts_span_time_builder__new_int_int.borrow_args(2)
  args.set_i32(0, hours)
  args.set_i32(1, minutes)
  let made = m_tts_span_time_builder__new_int_int.invoke_new(args)
  m_tts_span_time_builder__new_int_int.release_args()
  match made {
    Some(obj) => TtsSpan_TimeBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TimeBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_time_builder__set_hours : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TimeBuilder", b"setHours", b"(I)Landroid/text/style/TtsSpan$TimeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TimeBuilder#setHours(int)>
pub fn TtsSpan_TimeBuilder::set_hours(
  self : TtsSpan_TimeBuilder,
  hours : Int32,
) -> TtsSpan_TimeBuilder {
  let value = m_tts_span_time_builder__set_hours.invoke_obj_i32(self.0, hours)
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TimeBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_TimeBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_time_builder__set_minutes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TimeBuilder", b"setMinutes", b"(I)Landroid/text/style/TtsSpan$TimeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TimeBuilder#setMinutes(int)>
pub fn TtsSpan_TimeBuilder::set_minutes(
  self : TtsSpan_TimeBuilder,
  minutes : Int32,
) -> TtsSpan_TimeBuilder {
  let value = m_tts_span_time_builder__set_minutes.invoke_obj_i32(
    self.0,
    minutes,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TimeBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_TimeBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_TimeBuilder::cast(
  obj : T,
) -> TtsSpan_TimeBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_TimeBuilder::set_gender(
  self : TtsSpan_TimeBuilder,
  gender : String,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TimeBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_TimeBuilder::set_animacy(
  self : TtsSpan_TimeBuilder,
  animacy : String,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TimeBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_TimeBuilder::set_multiplicity(
  self : TtsSpan_TimeBuilder,
  multiplicity : String,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TimeBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_TimeBuilder::set_case(
  self : TtsSpan_TimeBuilder,
  grammatical_case : String,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TimeBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_TimeBuilder::build(self : TtsSpan_TimeBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_TimeBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_TimeBuilder::set_string_argument(
  self : TtsSpan_TimeBuilder,
  arg : String,
  value : String,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TimeBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_TimeBuilder::set_int_argument(
  self : TtsSpan_TimeBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TimeBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_TimeBuilder::set_long_argument(
  self : TtsSpan_TimeBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_TimeBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TimeBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
