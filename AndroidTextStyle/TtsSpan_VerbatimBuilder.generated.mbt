///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$VerbatimBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.VerbatimBuilder>
/// java: android.text.style.TtsSpan$VerbatimBuilder
pub struct TtsSpan_VerbatimBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_VerbatimBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_VerbatimBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_VerbatimBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_VerbatimBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$VerbatimBuilder")
}

///|
pub impl Eq for TtsSpan_VerbatimBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_VerbatimBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_VerbatimBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_VerbatimBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_VerbatimBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_VerbatimBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_VerbatimBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_VerbatimBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_VerbatimBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_VerbatimBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_VerbatimBuilder {
  fn as_tts_span_verbatim_builder(Self) -> TtsSpan_VerbatimBuilder
}

///|
pub impl IsTtsSpan_VerbatimBuilder for TtsSpan_VerbatimBuilder with fn as_tts_span_verbatim_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_VerbatimBuilder with IsTtsSpan_VerbatimBuilder::{
  as_tts_span_verbatim_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_VerbatimBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_VerbatimBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_VerbatimBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_VerbatimBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_VerbatimBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_VerbatimBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_verbatim_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$VerbatimBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.VerbatimBuilder#VerbatimBuilder()>
pub fn TtsSpan_VerbatimBuilder::new() -> TtsSpan_VerbatimBuilder {
  let made = m_tts_span_verbatim_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_VerbatimBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_VerbatimBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_verbatim_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$VerbatimBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.VerbatimBuilder#VerbatimBuilder(java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::new_string(
  verbatim : String,
) -> TtsSpan_VerbatimBuilder {
  let args = m_tts_span_verbatim_builder__new_string.borrow_args(1)
  args.set_string(0, verbatim)
  let made = m_tts_span_verbatim_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_verbatim_builder__new_string.release_args()
  match made {
    Some(obj) => TtsSpan_VerbatimBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_VerbatimBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_verbatim_builder__set_verbatim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$VerbatimBuilder", b"setVerbatim", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$VerbatimBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.VerbatimBuilder#setVerbatim(java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::set_verbatim(
  self : TtsSpan_VerbatimBuilder,
  verbatim : String,
) -> TtsSpan_VerbatimBuilder {
  let args = m_tts_span_verbatim_builder__set_verbatim.borrow_args(1)
  args.set_string(0, verbatim)
  let value = m_tts_span_verbatim_builder__set_verbatim.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_verbatim_builder__set_verbatim.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_VerbatimBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_VerbatimBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_VerbatimBuilder::cast(
  obj : T,
) -> TtsSpan_VerbatimBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::set_gender(
  self : TtsSpan_VerbatimBuilder,
  gender : String,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_VerbatimBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::set_animacy(
  self : TtsSpan_VerbatimBuilder,
  animacy : String,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_VerbatimBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::set_multiplicity(
  self : TtsSpan_VerbatimBuilder,
  multiplicity : String,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_VerbatimBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::set_case(
  self : TtsSpan_VerbatimBuilder,
  grammatical_case : String,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_VerbatimBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_VerbatimBuilder::build(
  self : TtsSpan_VerbatimBuilder,
) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_VerbatimBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_VerbatimBuilder::set_string_argument(
  self : TtsSpan_VerbatimBuilder,
  arg : String,
  value : String,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_VerbatimBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_VerbatimBuilder::set_int_argument(
  self : TtsSpan_VerbatimBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_VerbatimBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_VerbatimBuilder::set_long_argument(
  self : TtsSpan_VerbatimBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_VerbatimBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_VerbatimBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
