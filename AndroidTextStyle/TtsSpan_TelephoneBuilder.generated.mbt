///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$TelephoneBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TelephoneBuilder>
/// java: android.text.style.TtsSpan$TelephoneBuilder
pub struct TtsSpan_TelephoneBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TelephoneBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TelephoneBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_TelephoneBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TelephoneBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$TelephoneBuilder")
}

///|
pub impl Eq for TtsSpan_TelephoneBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_TelephoneBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_TelephoneBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_TelephoneBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_TelephoneBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_TelephoneBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_TelephoneBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_TelephoneBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_TelephoneBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_TelephoneBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_TelephoneBuilder {
  fn as_tts_span_telephone_builder(Self) -> TtsSpan_TelephoneBuilder
}

///|
pub impl IsTtsSpan_TelephoneBuilder for TtsSpan_TelephoneBuilder with fn as_tts_span_telephone_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_TelephoneBuilder with IsTtsSpan_TelephoneBuilder::{
  as_tts_span_telephone_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_TelephoneBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_TelephoneBuilder with IsTtsSpan_Builder::{
  as_tts_span_builder,
}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_TelephoneBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_TelephoneBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_TelephoneBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_TelephoneBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_telephone_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TelephoneBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TelephoneBuilder#TelephoneBuilder()>
pub fn TtsSpan_TelephoneBuilder::new() -> TtsSpan_TelephoneBuilder {
  let made = m_tts_span_telephone_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_TelephoneBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TelephoneBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_telephone_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TelephoneBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TelephoneBuilder#TelephoneBuilder(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::new_string(
  number_parts : String,
) -> TtsSpan_TelephoneBuilder {
  let args = m_tts_span_telephone_builder__new_string.borrow_args(1)
  args.set_string(0, number_parts)
  let made = m_tts_span_telephone_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_telephone_builder__new_string.release_args()
  match made {
    Some(obj) => TtsSpan_TelephoneBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TelephoneBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_telephone_builder__set_country_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TelephoneBuilder", b"setCountryCode", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$TelephoneBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TelephoneBuilder#setCountryCode(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_country_code(
  self : TtsSpan_TelephoneBuilder,
  country_code : String,
) -> TtsSpan_TelephoneBuilder {
  let args = m_tts_span_telephone_builder__set_country_code.borrow_args(1)
  args.set_string(0, country_code)
  let value = m_tts_span_telephone_builder__set_country_code.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_telephone_builder__set_country_code.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TelephoneBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_TelephoneBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_telephone_builder__set_extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TelephoneBuilder", b"setExtension", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$TelephoneBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TelephoneBuilder#setExtension(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_extension(
  self : TtsSpan_TelephoneBuilder,
  extension : String,
) -> TtsSpan_TelephoneBuilder {
  let args = m_tts_span_telephone_builder__set_extension.borrow_args(1)
  args.set_string(0, extension)
  let value = m_tts_span_telephone_builder__set_extension.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_telephone_builder__set_extension.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TelephoneBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_TelephoneBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_telephone_builder__set_number_parts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TelephoneBuilder", b"setNumberParts", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$TelephoneBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TelephoneBuilder#setNumberParts(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_number_parts(
  self : TtsSpan_TelephoneBuilder,
  number_parts : String,
) -> TtsSpan_TelephoneBuilder {
  let args = m_tts_span_telephone_builder__set_number_parts.borrow_args(1)
  args.set_string(0, number_parts)
  let value = m_tts_span_telephone_builder__set_number_parts.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_telephone_builder__set_number_parts.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TelephoneBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_TelephoneBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_TelephoneBuilder::cast(
  obj : T,
) -> TtsSpan_TelephoneBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_gender(
  self : TtsSpan_TelephoneBuilder,
  gender : String,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TelephoneBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_animacy(
  self : TtsSpan_TelephoneBuilder,
  animacy : String,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TelephoneBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_multiplicity(
  self : TtsSpan_TelephoneBuilder,
  multiplicity : String,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TelephoneBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_case(
  self : TtsSpan_TelephoneBuilder,
  grammatical_case : String,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TelephoneBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_TelephoneBuilder::build(
  self : TtsSpan_TelephoneBuilder,
) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_TelephoneBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_TelephoneBuilder::set_string_argument(
  self : TtsSpan_TelephoneBuilder,
  arg : String,
  value : String,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TelephoneBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_TelephoneBuilder::set_int_argument(
  self : TtsSpan_TelephoneBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TelephoneBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_TelephoneBuilder::set_long_argument(
  self : TtsSpan_TelephoneBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_TelephoneBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TelephoneBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
