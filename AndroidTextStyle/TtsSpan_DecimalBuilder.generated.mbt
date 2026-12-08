///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$DecimalBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder>
/// java: android.text.style.TtsSpan$DecimalBuilder
pub struct TtsSpan_DecimalBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DecimalBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DecimalBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_DecimalBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_DecimalBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$DecimalBuilder")
}

///|
pub impl Eq for TtsSpan_DecimalBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_DecimalBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_DecimalBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_DecimalBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_DecimalBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_DecimalBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_DecimalBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_DecimalBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_DecimalBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_DecimalBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_DecimalBuilder {
  fn as_tts_span_decimal_builder(Self) -> TtsSpan_DecimalBuilder
}

///|
pub impl IsTtsSpan_DecimalBuilder for TtsSpan_DecimalBuilder with fn as_tts_span_decimal_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_DecimalBuilder with IsTtsSpan_DecimalBuilder::{
  as_tts_span_decimal_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_DecimalBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_DecimalBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_DecimalBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_DecimalBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_DecimalBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_DecimalBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_decimal_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#DecimalBuilder()>
pub fn TtsSpan_DecimalBuilder::new() -> TtsSpan_DecimalBuilder {
  let made = m_tts_span_decimal_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_decimal_builder__new_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"<init>", b"(DII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#DecimalBuilder(double,%20int,%20int)>
pub fn TtsSpan_DecimalBuilder::new_double_int_int(
  number : Double,
  minimum_fraction_digits : Int32,
  maximum_fraction_digits : Int32,
) -> TtsSpan_DecimalBuilder {
  let args = m_tts_span_decimal_builder__new_double_int_int.borrow_args(3)
  args.set_f64(0, number)
  args.set_i32(1, minimum_fraction_digits)
  args.set_i32(2, maximum_fraction_digits)
  let made = m_tts_span_decimal_builder__new_double_int_int.invoke_new(args)
  m_tts_span_decimal_builder__new_double_int_int.release_args()
  match made {
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_decimal_builder__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#DecimalBuilder(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_DecimalBuilder::new_string_string(
  integer_part : String,
  fractional_part : String,
) -> TtsSpan_DecimalBuilder {
  let args = m_tts_span_decimal_builder__new_string_string.borrow_args(2)
  args.set_string(0, integer_part)
  args.set_string(1, fractional_part)
  let made = m_tts_span_decimal_builder__new_string_string.invoke_new(args)
  args.drop_locals()
  m_tts_span_decimal_builder__new_string_string.release_args()
  match made {
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_decimal_builder__set_arguments_from_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"setArgumentsFromDouble", b"(DII)Landroid/text/style/TtsSpan$DecimalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#setArgumentsFromDouble(double,%20int,%20int)>
pub fn TtsSpan_DecimalBuilder::set_arguments_from_double(
  self : TtsSpan_DecimalBuilder,
  number : Double,
  minimum_fraction_digits : Int32,
  maximum_fraction_digits : Int32,
) -> TtsSpan_DecimalBuilder {
  let args = m_tts_span_decimal_builder__set_arguments_from_double.borrow_args(
    3,
  )
  args.set_f64(0, number)
  args.set_i32(1, minimum_fraction_digits)
  args.set_i32(2, maximum_fraction_digits)
  let value = m_tts_span_decimal_builder__set_arguments_from_double.invoke_obj(
    self.0,
    args,
  )
  m_tts_span_decimal_builder__set_arguments_from_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_decimal_builder__set_fractional_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"setFractionalPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$DecimalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#setFractionalPart(java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_fractional_part(
  self : TtsSpan_DecimalBuilder,
  fractional_part : String,
) -> TtsSpan_DecimalBuilder {
  let args = m_tts_span_decimal_builder__set_fractional_part.borrow_args(1)
  args.set_string(0, fractional_part)
  let value = m_tts_span_decimal_builder__set_fractional_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_decimal_builder__set_fractional_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_decimal_builder__set_integer_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"setIntegerPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$DecimalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#setIntegerPart(java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_integer_part(
  self : TtsSpan_DecimalBuilder,
  integer_part : String,
) -> TtsSpan_DecimalBuilder {
  let args = m_tts_span_decimal_builder__set_integer_part.borrow_args(1)
  args.set_string(0, integer_part)
  let value = m_tts_span_decimal_builder__set_integer_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_decimal_builder__set_integer_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_decimal_builder__set_integer_part_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$DecimalBuilder", b"setIntegerPart", b"(J)Landroid/text/style/TtsSpan$DecimalBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.DecimalBuilder#setIntegerPart(long)>
pub fn TtsSpan_DecimalBuilder::set_integer_part_long(
  self : TtsSpan_DecimalBuilder,
  integer_part : Int64,
) -> TtsSpan_DecimalBuilder {
  let value = m_tts_span_decimal_builder__set_integer_part_long.invoke_obj_i64(
    self.0,
    integer_part,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_DecimalBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_DecimalBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_DecimalBuilder::cast(
  obj : T,
) -> TtsSpan_DecimalBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_gender(
  self : TtsSpan_DecimalBuilder,
  gender : String,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DecimalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_animacy(
  self : TtsSpan_DecimalBuilder,
  animacy : String,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DecimalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_multiplicity(
  self : TtsSpan_DecimalBuilder,
  multiplicity : String,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DecimalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_case(
  self : TtsSpan_DecimalBuilder,
  grammatical_case : String,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_DecimalBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_DecimalBuilder::build(self : TtsSpan_DecimalBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_DecimalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_DecimalBuilder::set_string_argument(
  self : TtsSpan_DecimalBuilder,
  arg : String,
  value : String,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DecimalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_DecimalBuilder::set_int_argument(
  self : TtsSpan_DecimalBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DecimalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_DecimalBuilder::set_long_argument(
  self : TtsSpan_DecimalBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_DecimalBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_DecimalBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
