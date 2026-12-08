///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$MeasureBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder>
/// java: android.text.style.TtsSpan$MeasureBuilder
pub struct TtsSpan_MeasureBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_MeasureBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_MeasureBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_MeasureBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_MeasureBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$MeasureBuilder")
}

///|
pub impl Eq for TtsSpan_MeasureBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_MeasureBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_MeasureBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_MeasureBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_MeasureBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_MeasureBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_MeasureBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_MeasureBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_MeasureBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_MeasureBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_MeasureBuilder {
  fn as_tts_span_measure_builder(Self) -> TtsSpan_MeasureBuilder
}

///|
pub impl IsTtsSpan_MeasureBuilder for TtsSpan_MeasureBuilder with fn as_tts_span_measure_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_MeasureBuilder with IsTtsSpan_MeasureBuilder::{
  as_tts_span_measure_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_MeasureBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_MeasureBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_MeasureBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_MeasureBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_MeasureBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_MeasureBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_measure_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#MeasureBuilder()>
pub fn TtsSpan_MeasureBuilder::new() -> TtsSpan_MeasureBuilder {
  let made = m_tts_span_measure_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_measure_builder__set_denominator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setDenominator", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setDenominator(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_denominator(
  self : TtsSpan_MeasureBuilder,
  denominator : String,
) -> TtsSpan_MeasureBuilder {
  let args = m_tts_span_measure_builder__set_denominator.borrow_args(1)
  args.set_string(0, denominator)
  let value = m_tts_span_measure_builder__set_denominator.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_measure_builder__set_denominator.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_denominator_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setDenominator", b"(J)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setDenominator(long)>
pub fn TtsSpan_MeasureBuilder::set_denominator_long(
  self : TtsSpan_MeasureBuilder,
  denominator : Int64,
) -> TtsSpan_MeasureBuilder {
  let value = m_tts_span_measure_builder__set_denominator_long.invoke_obj_i64(
    self.0,
    denominator,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_fractional_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setFractionalPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setFractionalPart(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_fractional_part(
  self : TtsSpan_MeasureBuilder,
  fractional_part : String,
) -> TtsSpan_MeasureBuilder {
  let args = m_tts_span_measure_builder__set_fractional_part.borrow_args(1)
  args.set_string(0, fractional_part)
  let value = m_tts_span_measure_builder__set_fractional_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_measure_builder__set_fractional_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_integer_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setIntegerPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setIntegerPart(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_integer_part(
  self : TtsSpan_MeasureBuilder,
  integer_part : String,
) -> TtsSpan_MeasureBuilder {
  let args = m_tts_span_measure_builder__set_integer_part.borrow_args(1)
  args.set_string(0, integer_part)
  let value = m_tts_span_measure_builder__set_integer_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_measure_builder__set_integer_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_integer_part_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setIntegerPart", b"(J)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setIntegerPart(long)>
pub fn TtsSpan_MeasureBuilder::set_integer_part_long(
  self : TtsSpan_MeasureBuilder,
  integer_part : Int64,
) -> TtsSpan_MeasureBuilder {
  let value = m_tts_span_measure_builder__set_integer_part_long.invoke_obj_i64(
    self.0,
    integer_part,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setNumber", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setNumber(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_number(
  self : TtsSpan_MeasureBuilder,
  number : String,
) -> TtsSpan_MeasureBuilder {
  let args = m_tts_span_measure_builder__set_number.borrow_args(1)
  args.set_string(0, number)
  let value = m_tts_span_measure_builder__set_number.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_measure_builder__set_number.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_number_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setNumber", b"(J)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setNumber(long)>
pub fn TtsSpan_MeasureBuilder::set_number_long(
  self : TtsSpan_MeasureBuilder,
  number : Int64,
) -> TtsSpan_MeasureBuilder {
  let value = m_tts_span_measure_builder__set_number_long.invoke_obj_i64(
    self.0,
    number,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_numerator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setNumerator", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setNumerator(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_numerator(
  self : TtsSpan_MeasureBuilder,
  numerator : String,
) -> TtsSpan_MeasureBuilder {
  let args = m_tts_span_measure_builder__set_numerator.borrow_args(1)
  args.set_string(0, numerator)
  let value = m_tts_span_measure_builder__set_numerator.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_measure_builder__set_numerator.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_numerator_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setNumerator", b"(J)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setNumerator(long)>
pub fn TtsSpan_MeasureBuilder::set_numerator_long(
  self : TtsSpan_MeasureBuilder,
  numerator : Int64,
) -> TtsSpan_MeasureBuilder {
  let value = m_tts_span_measure_builder__set_numerator_long.invoke_obj_i64(
    self.0,
    numerator,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_measure_builder__set_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MeasureBuilder", b"setUnit", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MeasureBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MeasureBuilder#setUnit(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_unit(
  self : TtsSpan_MeasureBuilder,
  unit : String,
) -> TtsSpan_MeasureBuilder {
  let args = m_tts_span_measure_builder__set_unit.borrow_args(1)
  args.set_string(0, unit)
  let value = m_tts_span_measure_builder__set_unit.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_measure_builder__set_unit.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MeasureBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MeasureBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_MeasureBuilder::cast(
  obj : T,
) -> TtsSpan_MeasureBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_gender(
  self : TtsSpan_MeasureBuilder,
  gender : String,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MeasureBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_animacy(
  self : TtsSpan_MeasureBuilder,
  animacy : String,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MeasureBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_multiplicity(
  self : TtsSpan_MeasureBuilder,
  multiplicity : String,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MeasureBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_case(
  self : TtsSpan_MeasureBuilder,
  grammatical_case : String,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MeasureBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_MeasureBuilder::build(self : TtsSpan_MeasureBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_MeasureBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_MeasureBuilder::set_string_argument(
  self : TtsSpan_MeasureBuilder,
  arg : String,
  value : String,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_MeasureBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_MeasureBuilder::set_int_argument(
  self : TtsSpan_MeasureBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_MeasureBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_MeasureBuilder::set_long_argument(
  self : TtsSpan_MeasureBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_MeasureBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_MeasureBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
