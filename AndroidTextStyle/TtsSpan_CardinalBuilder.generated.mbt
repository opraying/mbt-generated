///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$CardinalBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.CardinalBuilder>
/// java: android.text.style.TtsSpan$CardinalBuilder
pub struct TtsSpan_CardinalBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_CardinalBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_CardinalBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_CardinalBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_CardinalBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$CardinalBuilder")
}

///|
pub impl Eq for TtsSpan_CardinalBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_CardinalBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_CardinalBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_CardinalBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_CardinalBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_CardinalBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_CardinalBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_CardinalBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_CardinalBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_CardinalBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_CardinalBuilder {
  fn as_tts_span_cardinal_builder(Self) -> TtsSpan_CardinalBuilder
}

///|
pub impl IsTtsSpan_CardinalBuilder for TtsSpan_CardinalBuilder with fn as_tts_span_cardinal_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_CardinalBuilder with IsTtsSpan_CardinalBuilder::{
  as_tts_span_cardinal_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_CardinalBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_CardinalBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_CardinalBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_CardinalBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_CardinalBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_CardinalBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_cardinal_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$CardinalBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.CardinalBuilder#CardinalBuilder()>
pub fn TtsSpan_CardinalBuilder::new() -> TtsSpan_CardinalBuilder {
  let made = m_tts_span_cardinal_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_CardinalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_CardinalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_cardinal_builder__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$CardinalBuilder", b"<init>", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.CardinalBuilder#CardinalBuilder(long)>
pub fn TtsSpan_CardinalBuilder::new_long(
  number : Int64,
) -> TtsSpan_CardinalBuilder {
  let args = m_tts_span_cardinal_builder__new_long.borrow_args(1)
  args.set_i64(0, number)
  let made = m_tts_span_cardinal_builder__new_long.invoke_new(args)
  m_tts_span_cardinal_builder__new_long.release_args()
  match made {
    Some(obj) => TtsSpan_CardinalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_CardinalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_cardinal_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$CardinalBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.CardinalBuilder#CardinalBuilder(java.lang.String)>
pub fn TtsSpan_CardinalBuilder::new_string(
  number : String,
) -> TtsSpan_CardinalBuilder {
  let args = m_tts_span_cardinal_builder__new_string.borrow_args(1)
  args.set_string(0, number)
  let made = m_tts_span_cardinal_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_cardinal_builder__new_string.release_args()
  match made {
    Some(obj) => TtsSpan_CardinalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_CardinalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_cardinal_builder__set_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$CardinalBuilder", b"setNumber", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$CardinalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.CardinalBuilder#setNumber(java.lang.String)>
pub fn TtsSpan_CardinalBuilder::set_number(
  self : TtsSpan_CardinalBuilder,
  number : String,
) -> TtsSpan_CardinalBuilder {
  let args = m_tts_span_cardinal_builder__set_number.borrow_args(1)
  args.set_string(0, number)
  let value = m_tts_span_cardinal_builder__set_number.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_cardinal_builder__set_number.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_CardinalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_CardinalBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_cardinal_builder__set_number_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$CardinalBuilder", b"setNumber", b"(J)Landroid/text/style/TtsSpan$CardinalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.CardinalBuilder#setNumber(long)>
pub fn TtsSpan_CardinalBuilder::set_number_long(
  self : TtsSpan_CardinalBuilder,
  number : Int64,
) -> TtsSpan_CardinalBuilder {
  let value = m_tts_span_cardinal_builder__set_number_long.invoke_obj_i64(
    self.0,
    number,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_CardinalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_CardinalBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_CardinalBuilder::cast(
  obj : T,
) -> TtsSpan_CardinalBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_CardinalBuilder::set_gender(
  self : TtsSpan_CardinalBuilder,
  gender : String,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_CardinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_CardinalBuilder::set_animacy(
  self : TtsSpan_CardinalBuilder,
  animacy : String,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_CardinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_CardinalBuilder::set_multiplicity(
  self : TtsSpan_CardinalBuilder,
  multiplicity : String,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_CardinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_CardinalBuilder::set_case(
  self : TtsSpan_CardinalBuilder,
  grammatical_case : String,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_CardinalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_CardinalBuilder::build(
  self : TtsSpan_CardinalBuilder,
) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_CardinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_CardinalBuilder::set_string_argument(
  self : TtsSpan_CardinalBuilder,
  arg : String,
  value : String,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_CardinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_CardinalBuilder::set_int_argument(
  self : TtsSpan_CardinalBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_CardinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_CardinalBuilder::set_long_argument(
  self : TtsSpan_CardinalBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_CardinalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_CardinalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
