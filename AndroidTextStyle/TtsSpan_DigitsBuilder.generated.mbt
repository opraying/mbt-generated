///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$DigitsBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DigitsBuilder>
/// java: android.text.style.TtsSpan$DigitsBuilder
pub struct TtsSpan_DigitsBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DigitsBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DigitsBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_DigitsBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DigitsBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$DigitsBuilder")
}

///|
pub impl Eq for TtsSpan_DigitsBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_DigitsBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_DigitsBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_DigitsBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_DigitsBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_DigitsBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_DigitsBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_DigitsBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_DigitsBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_DigitsBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_DigitsBuilder {
  fn as_tts_span_digits_builder(Self) -> TtsSpan_DigitsBuilder
}

///|
pub impl IsTtsSpan_DigitsBuilder for TtsSpan_DigitsBuilder with fn as_tts_span_digits_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_DigitsBuilder with IsTtsSpan_DigitsBuilder::{
  as_tts_span_digits_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_DigitsBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_DigitsBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_DigitsBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_DigitsBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_DigitsBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_DigitsBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_digits_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DigitsBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DigitsBuilder#DigitsBuilder()>
pub fn TtsSpan_DigitsBuilder::new() -> TtsSpan_DigitsBuilder {
  let made = m_tts_span_digits_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_DigitsBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DigitsBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_digits_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DigitsBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DigitsBuilder#DigitsBuilder(java.lang.String)>
pub fn TtsSpan_DigitsBuilder::new_string(
  digits : String,
) -> TtsSpan_DigitsBuilder {
  let args = m_tts_span_digits_builder__new_string.borrow_args(1)
  args.set_string(0, digits)
  let made = m_tts_span_digits_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_digits_builder__new_string.release_args()
  match made {
    Some(obj) => TtsSpan_DigitsBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DigitsBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_digits_builder__set_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DigitsBuilder", b"setDigits", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$DigitsBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DigitsBuilder#setDigits(java.lang.String)>
pub fn TtsSpan_DigitsBuilder::set_digits(
  self : TtsSpan_DigitsBuilder,
  digits : String,
) -> TtsSpan_DigitsBuilder {
  let args = m_tts_span_digits_builder__set_digits.borrow_args(1)
  args.set_string(0, digits)
  let value = m_tts_span_digits_builder__set_digits.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_digits_builder__set_digits.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DigitsBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DigitsBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_DigitsBuilder::cast(
  obj : T,
) -> TtsSpan_DigitsBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_DigitsBuilder::set_gender(
  self : TtsSpan_DigitsBuilder,
  gender : String,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DigitsBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_DigitsBuilder::set_animacy(
  self : TtsSpan_DigitsBuilder,
  animacy : String,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DigitsBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_DigitsBuilder::set_multiplicity(
  self : TtsSpan_DigitsBuilder,
  multiplicity : String,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DigitsBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_DigitsBuilder::set_case(
  self : TtsSpan_DigitsBuilder,
  grammatical_case : String,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DigitsBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_DigitsBuilder::build(self : TtsSpan_DigitsBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_DigitsBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_DigitsBuilder::set_string_argument(
  self : TtsSpan_DigitsBuilder,
  arg : String,
  value : String,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DigitsBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_DigitsBuilder::set_int_argument(
  self : TtsSpan_DigitsBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DigitsBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_DigitsBuilder::set_long_argument(
  self : TtsSpan_DigitsBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_DigitsBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DigitsBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
