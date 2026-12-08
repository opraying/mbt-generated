///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$MoneyBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder>
/// java: android.text.style.TtsSpan$MoneyBuilder
pub struct TtsSpan_MoneyBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_MoneyBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_MoneyBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_MoneyBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_MoneyBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$MoneyBuilder")
}

///|
pub impl Eq for TtsSpan_MoneyBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_MoneyBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_MoneyBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_MoneyBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_MoneyBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_MoneyBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_MoneyBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_MoneyBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_MoneyBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_MoneyBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_MoneyBuilder {
  fn as_tts_span_money_builder(Self) -> TtsSpan_MoneyBuilder
}

///|
pub impl IsTtsSpan_MoneyBuilder for TtsSpan_MoneyBuilder with fn as_tts_span_money_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_MoneyBuilder with IsTtsSpan_MoneyBuilder::{
  as_tts_span_money_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_MoneyBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_MoneyBuilder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_MoneyBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_MoneyBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_MoneyBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_MoneyBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_money_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MoneyBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder#MoneyBuilder()>
pub fn TtsSpan_MoneyBuilder::new() -> TtsSpan_MoneyBuilder {
  let made = m_tts_span_money_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_MoneyBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MoneyBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_money_builder__set_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MoneyBuilder", b"setCurrency", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MoneyBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder#setCurrency(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_currency(
  self : TtsSpan_MoneyBuilder,
  currency : String,
) -> TtsSpan_MoneyBuilder {
  let args = m_tts_span_money_builder__set_currency.borrow_args(1)
  args.set_string(0, currency)
  let value = m_tts_span_money_builder__set_currency.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_money_builder__set_currency.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MoneyBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MoneyBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_money_builder__set_fractional_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MoneyBuilder", b"setFractionalPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MoneyBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder#setFractionalPart(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_fractional_part(
  self : TtsSpan_MoneyBuilder,
  fractional_part : String,
) -> TtsSpan_MoneyBuilder {
  let args = m_tts_span_money_builder__set_fractional_part.borrow_args(1)
  args.set_string(0, fractional_part)
  let value = m_tts_span_money_builder__set_fractional_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_money_builder__set_fractional_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MoneyBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MoneyBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_money_builder__set_integer_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MoneyBuilder", b"setIntegerPart", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MoneyBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder#setIntegerPart(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_integer_part(
  self : TtsSpan_MoneyBuilder,
  integer_part : String,
) -> TtsSpan_MoneyBuilder {
  let args = m_tts_span_money_builder__set_integer_part.borrow_args(1)
  args.set_string(0, integer_part)
  let value = m_tts_span_money_builder__set_integer_part.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_money_builder__set_integer_part.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MoneyBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MoneyBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_money_builder__set_integer_part_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MoneyBuilder", b"setIntegerPart", b"(J)Landroid/text/style/TtsSpan$MoneyBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder#setIntegerPart(long)>
pub fn TtsSpan_MoneyBuilder::set_integer_part_long(
  self : TtsSpan_MoneyBuilder,
  integer_part : Int64,
) -> TtsSpan_MoneyBuilder {
  let value = m_tts_span_money_builder__set_integer_part_long.invoke_obj_i64(
    self.0,
    integer_part,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MoneyBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MoneyBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_money_builder__set_quantity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$MoneyBuilder", b"setQuantity", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$MoneyBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.MoneyBuilder#setQuantity(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_quantity(
  self : TtsSpan_MoneyBuilder,
  quantity : String,
) -> TtsSpan_MoneyBuilder {
  let args = m_tts_span_money_builder__set_quantity.borrow_args(1)
  args.set_string(0, quantity)
  let value = m_tts_span_money_builder__set_quantity.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_money_builder__set_quantity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_MoneyBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_MoneyBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_MoneyBuilder::cast(
  obj : T,
) -> TtsSpan_MoneyBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_gender(
  self : TtsSpan_MoneyBuilder,
  gender : String,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MoneyBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_animacy(
  self : TtsSpan_MoneyBuilder,
  animacy : String,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MoneyBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_multiplicity(
  self : TtsSpan_MoneyBuilder,
  multiplicity : String,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MoneyBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_case(
  self : TtsSpan_MoneyBuilder,
  grammatical_case : String,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_MoneyBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_MoneyBuilder::build(self : TtsSpan_MoneyBuilder) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_MoneyBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_MoneyBuilder::set_string_argument(
  self : TtsSpan_MoneyBuilder,
  arg : String,
  value : String,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_MoneyBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_MoneyBuilder::set_int_argument(
  self : TtsSpan_MoneyBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_MoneyBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_MoneyBuilder::set_long_argument(
  self : TtsSpan_MoneyBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_MoneyBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_MoneyBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
