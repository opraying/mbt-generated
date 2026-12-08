///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$TextBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TextBuilder>
/// java: android.text.style.TtsSpan$TextBuilder
pub struct TtsSpan_TextBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TextBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TextBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_TextBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_TextBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$TextBuilder")
}

///|
pub impl Eq for TtsSpan_TextBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_TextBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_TextBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_TextBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_TextBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_TextBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_TextBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_TextBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_TextBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_TextBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_TextBuilder {
  fn as_tts_span_text_builder(Self) -> TtsSpan_TextBuilder
}

///|
pub impl IsTtsSpan_TextBuilder for TtsSpan_TextBuilder with fn as_tts_span_text_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_TextBuilder with IsTtsSpan_TextBuilder::{
  as_tts_span_text_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_TextBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_TextBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_TextBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_TextBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_TextBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_TextBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TextBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TextBuilder#TextBuilder()>
pub fn TtsSpan_TextBuilder::new() -> TtsSpan_TextBuilder {
  let made = m_tts_span_text_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_TextBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TextBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_text_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TextBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TextBuilder#TextBuilder(java.lang.String)>
pub fn TtsSpan_TextBuilder::new_string(text : String) -> TtsSpan_TextBuilder {
  let args = m_tts_span_text_builder__new_string.borrow_args(1)
  args.set_string(0, text)
  let made = m_tts_span_text_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_text_builder__new_string.release_args()
  match made {
    Some(obj) => TtsSpan_TextBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TextBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_text_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$TextBuilder", b"setText", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$TextBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.TextBuilder#setText(java.lang.String)>
pub fn TtsSpan_TextBuilder::set_text(
  self : TtsSpan_TextBuilder,
  text : String,
) -> TtsSpan_TextBuilder {
  let args = m_tts_span_text_builder__set_text.borrow_args(1)
  args.set_string(0, text)
  let value = m_tts_span_text_builder__set_text.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_text_builder__set_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_TextBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_TextBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_TextBuilder::cast(
  obj : T,
) -> TtsSpan_TextBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_TextBuilder::set_gender(
  self : TtsSpan_TextBuilder,
  gender : String,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TextBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_TextBuilder::set_animacy(
  self : TtsSpan_TextBuilder,
  animacy : String,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TextBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_TextBuilder::set_multiplicity(
  self : TtsSpan_TextBuilder,
  multiplicity : String,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TextBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_TextBuilder::set_case(
  self : TtsSpan_TextBuilder,
  grammatical_case : String,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_TextBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_TextBuilder::build(self : TtsSpan_TextBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_TextBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_TextBuilder::set_string_argument(
  self : TtsSpan_TextBuilder,
  arg : String,
  value : String,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TextBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_TextBuilder::set_int_argument(
  self : TtsSpan_TextBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TextBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_TextBuilder::set_long_argument(
  self : TtsSpan_TextBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_TextBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_TextBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
