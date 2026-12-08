///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$OrdinalBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.OrdinalBuilder>
/// java: android.text.style.TtsSpan$OrdinalBuilder
pub struct TtsSpan_OrdinalBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_OrdinalBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_OrdinalBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_OrdinalBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_OrdinalBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$OrdinalBuilder")
}

///|
pub impl Eq for TtsSpan_OrdinalBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_OrdinalBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_OrdinalBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_OrdinalBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_OrdinalBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_OrdinalBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_OrdinalBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_OrdinalBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_OrdinalBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_OrdinalBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_OrdinalBuilder {
  fn as_tts_span_ordinal_builder(Self) -> TtsSpan_OrdinalBuilder
}

///|
pub impl IsTtsSpan_OrdinalBuilder for TtsSpan_OrdinalBuilder with fn as_tts_span_ordinal_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_OrdinalBuilder with IsTtsSpan_OrdinalBuilder::{
  as_tts_span_ordinal_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_OrdinalBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_OrdinalBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_OrdinalBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_OrdinalBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_OrdinalBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_OrdinalBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_ordinal_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$OrdinalBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.OrdinalBuilder#OrdinalBuilder()>
pub fn TtsSpan_OrdinalBuilder::new() -> TtsSpan_OrdinalBuilder {
  let made = m_tts_span_ordinal_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_OrdinalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_OrdinalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_ordinal_builder__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$OrdinalBuilder", b"<init>", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.OrdinalBuilder#OrdinalBuilder(long)>
pub fn TtsSpan_OrdinalBuilder::new_long(
  number : Int64,
) -> TtsSpan_OrdinalBuilder {
  let args = m_tts_span_ordinal_builder__new_long.borrow_args(1)
  args.set_i64(0, number)
  let made = m_tts_span_ordinal_builder__new_long.invoke_new(args)
  m_tts_span_ordinal_builder__new_long.release_args()
  match made {
    Some(obj) => TtsSpan_OrdinalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_OrdinalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_ordinal_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$OrdinalBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.OrdinalBuilder#OrdinalBuilder(java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::new_string(
  number : String,
) -> TtsSpan_OrdinalBuilder {
  let args = m_tts_span_ordinal_builder__new_string.borrow_args(1)
  args.set_string(0, number)
  let made = m_tts_span_ordinal_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_ordinal_builder__new_string.release_args()
  match made {
    Some(obj) => TtsSpan_OrdinalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_OrdinalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_ordinal_builder__set_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$OrdinalBuilder", b"setNumber", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$OrdinalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.OrdinalBuilder#setNumber(java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::set_number(
  self : TtsSpan_OrdinalBuilder,
  number : String,
) -> TtsSpan_OrdinalBuilder {
  let args = m_tts_span_ordinal_builder__set_number.borrow_args(1)
  args.set_string(0, number)
  let value = m_tts_span_ordinal_builder__set_number.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_ordinal_builder__set_number.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_OrdinalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_OrdinalBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_ordinal_builder__set_number_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$OrdinalBuilder", b"setNumber", b"(J)Landroid/text/style/TtsSpan$OrdinalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.OrdinalBuilder#setNumber(long)>
pub fn TtsSpan_OrdinalBuilder::set_number_long(
  self : TtsSpan_OrdinalBuilder,
  number : Int64,
) -> TtsSpan_OrdinalBuilder {
  let value = m_tts_span_ordinal_builder__set_number_long.invoke_obj_i64(
    self.0,
    number,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_OrdinalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_OrdinalBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_OrdinalBuilder::cast(
  obj : T,
) -> TtsSpan_OrdinalBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::set_gender(
  self : TtsSpan_OrdinalBuilder,
  gender : String,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_OrdinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::set_animacy(
  self : TtsSpan_OrdinalBuilder,
  animacy : String,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_OrdinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::set_multiplicity(
  self : TtsSpan_OrdinalBuilder,
  multiplicity : String,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_OrdinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::set_case(
  self : TtsSpan_OrdinalBuilder,
  grammatical_case : String,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_OrdinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_OrdinalBuilder::build(self : TtsSpan_OrdinalBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_OrdinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_OrdinalBuilder::set_string_argument(
  self : TtsSpan_OrdinalBuilder,
  arg : String,
  value : String,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_OrdinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_OrdinalBuilder::set_int_argument(
  self : TtsSpan_OrdinalBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_OrdinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_OrdinalBuilder::set_long_argument(
  self : TtsSpan_OrdinalBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_OrdinalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_OrdinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
