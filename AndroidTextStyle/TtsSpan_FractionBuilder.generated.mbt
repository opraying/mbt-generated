///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$FractionBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder>
/// java: android.text.style.TtsSpan$FractionBuilder
pub struct TtsSpan_FractionBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_FractionBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_FractionBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_FractionBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_FractionBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$FractionBuilder")
}

///|
pub impl Eq for TtsSpan_FractionBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_FractionBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_FractionBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_FractionBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_FractionBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_FractionBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_FractionBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_FractionBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_FractionBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_FractionBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_FractionBuilder {
  fn as_tts_span_fraction_builder(Self) -> TtsSpan_FractionBuilder
}

///|
pub impl IsTtsSpan_FractionBuilder for TtsSpan_FractionBuilder with fn as_tts_span_fraction_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_FractionBuilder with IsTtsSpan_FractionBuilder::{
  as_tts_span_fraction_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_FractionBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_FractionBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_FractionBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_FractionBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_FractionBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_FractionBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_fraction_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#FractionBuilder()>
pub fn TtsSpan_FractionBuilder::new() -> TtsSpan_FractionBuilder {
  let made = m_tts_span_fraction_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_fraction_builder__new_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"<init>", b"(JJJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#FractionBuilder(long,%20long,%20long)>
pub fn TtsSpan_FractionBuilder::new_long_long_long(
  integer_part : Int64,
  numerator : Int64,
  denominator : Int64,
) -> TtsSpan_FractionBuilder {
  let args = m_tts_span_fraction_builder__new_long_long_long.borrow_args(3)
  args.set_i64(0, integer_part)
  args.set_i64(1, numerator)
  args.set_i64(2, denominator)
  let made = m_tts_span_fraction_builder__new_long_long_long.invoke_new(args)
  m_tts_span_fraction_builder__new_long_long_long.release_args()
  match made {
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_fraction_builder__set_denominator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"setDenominator", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$FractionBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#setDenominator(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_denominator(
  self : TtsSpan_FractionBuilder,
  denominator : String,
) -> TtsSpan_FractionBuilder {
  let args = m_tts_span_fraction_builder__set_denominator.borrow_args(1)
  args.set_string(0, denominator)
  let value = m_tts_span_fraction_builder__set_denominator.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_fraction_builder__set_denominator.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_fraction_builder__set_denominator_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"setDenominator", b"(J)Landroid/text/style/TtsSpan$FractionBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#setDenominator(long)>
pub fn TtsSpan_FractionBuilder::set_denominator_long(
  self : TtsSpan_FractionBuilder,
  denominator : Int64,
) -> TtsSpan_FractionBuilder {
  let value = m_tts_span_fraction_builder__set_denominator_long.invoke_obj_i64(
    self.0,
    denominator,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_fraction_builder__set_integer_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"setIntegerPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$FractionBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#setIntegerPart(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_integer_part(
  self : TtsSpan_FractionBuilder,
  integer_part : String,
) -> TtsSpan_FractionBuilder {
  let args = m_tts_span_fraction_builder__set_integer_part.borrow_args(1)
  args.set_string(0, integer_part)
  let value = m_tts_span_fraction_builder__set_integer_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_fraction_builder__set_integer_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_fraction_builder__set_integer_part_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"setIntegerPart", b"(J)Landroid/text/style/TtsSpan$FractionBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#setIntegerPart(long)>
pub fn TtsSpan_FractionBuilder::set_integer_part_long(
  self : TtsSpan_FractionBuilder,
  integer_part : Int64,
) -> TtsSpan_FractionBuilder {
  let value = m_tts_span_fraction_builder__set_integer_part_long.invoke_obj_i64(
    self.0,
    integer_part,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_fraction_builder__set_numerator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"setNumerator", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$FractionBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#setNumerator(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_numerator(
  self : TtsSpan_FractionBuilder,
  numerator : String,
) -> TtsSpan_FractionBuilder {
  let args = m_tts_span_fraction_builder__set_numerator.borrow_args(1)
  args.set_string(0, numerator)
  let value = m_tts_span_fraction_builder__set_numerator.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_fraction_builder__set_numerator.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_fraction_builder__set_numerator_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$FractionBuilder", b"setNumerator", b"(J)Landroid/text/style/TtsSpan$FractionBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.FractionBuilder#setNumerator(long)>
pub fn TtsSpan_FractionBuilder::set_numerator_long(
  self : TtsSpan_FractionBuilder,
  numerator : Int64,
) -> TtsSpan_FractionBuilder {
  let value = m_tts_span_fraction_builder__set_numerator_long.invoke_obj_i64(
    self.0,
    numerator,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_FractionBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_FractionBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_FractionBuilder::cast(
  obj : T,
) -> TtsSpan_FractionBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_gender(
  self : TtsSpan_FractionBuilder,
  gender : String,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_FractionBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_animacy(
  self : TtsSpan_FractionBuilder,
  animacy : String,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_FractionBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_multiplicity(
  self : TtsSpan_FractionBuilder,
  multiplicity : String,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_FractionBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_case(
  self : TtsSpan_FractionBuilder,
  grammatical_case : String,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_FractionBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_FractionBuilder::build(
  self : TtsSpan_FractionBuilder,
) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_FractionBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_FractionBuilder::set_string_argument(
  self : TtsSpan_FractionBuilder,
  arg : String,
  value : String,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_FractionBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_FractionBuilder::set_int_argument(
  self : TtsSpan_FractionBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_FractionBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_FractionBuilder::set_long_argument(
  self : TtsSpan_FractionBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_FractionBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_FractionBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
