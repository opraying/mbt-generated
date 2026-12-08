///|
/// signature: <C:Landroid/text/style/TtsSpan$SemioticClassBuilder<*>;>Landroid/text/style/TtsSpan$Builder<TC;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder>
/// java: android.text.style.TtsSpan$SemioticClassBuilder
pub struct TtsSpan_SemioticClassBuilder[C](@JniRuntime.JObject)

///|
pub impl[C] @JniRuntime.JavaObject for TtsSpan_SemioticClassBuilder[C] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[C] @JniRuntime.JavaObject for TtsSpan_SemioticClassBuilder[C] with fn from_jobject(
  obj,
) {
  TtsSpan_SemioticClassBuilder(obj)
}

///|
pub impl[C] @JniRuntime.JavaObject for TtsSpan_SemioticClassBuilder[C] with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$SemioticClassBuilder")
}

///|
pub impl[C] Eq for TtsSpan_SemioticClassBuilder[C] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[C] Hash for TtsSpan_SemioticClassBuilder[C] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[C] Show for TtsSpan_SemioticClassBuilder[C] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_SemioticClassBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_SemioticClassBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_SemioticClassBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_SemioticClassBuilder with Show::{output, to_string}

///|
pub impl[C] @debug.Debug for TtsSpan_SemioticClassBuilder[C] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TtsSpan_SemioticClassBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_SemioticClassBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_SemioticClassBuilder {
  fn as_tts_span_semiotic_class_builder(Self) -> TtsSpan_SemioticClassBuilder[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[C] IsTtsSpan_SemioticClassBuilder for TtsSpan_SemioticClassBuilder[C] with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_SemioticClassBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl[C] IsTtsSpan_Builder for TtsSpan_SemioticClassBuilder[C] with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_SemioticClassBuilder with IsTtsSpan_Builder::{
  as_tts_span_builder,
}

///|
pub impl[C] @JavaLang.IsObject for TtsSpan_SemioticClassBuilder[C] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_SemioticClassBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_semiotic_class_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$SemioticClassBuilder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#SemioticClassBuilder(java.lang.String)>
pub fn[C] TtsSpan_SemioticClassBuilder::new(
  type_ : String,
) -> TtsSpan_SemioticClassBuilder[C] {
  let args = m_tts_span_semiotic_class_builder__new.borrow_args(1)
  args.set_string(0, type_)
  let made = m_tts_span_semiotic_class_builder__new.invoke_new(args)
  args.drop_locals()
  m_tts_span_semiotic_class_builder__new.release_args()
  match made {
    Some(obj) => TtsSpan_SemioticClassBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_SemioticClassBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_semiotic_class_builder__set_animacy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$SemioticClassBuilder", b"setAnimacy", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$SemioticClassBuilder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_animacy(
  self : TtsSpan_SemioticClassBuilder[C],
  animacy : String,
) -> C {
  let args = m_tts_span_semiotic_class_builder__set_animacy.borrow_args(1)
  args.set_string(0, animacy)
  let value = m_tts_span_semiotic_class_builder__set_animacy.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_semiotic_class_builder__set_animacy.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
let m_tts_span_semiotic_class_builder__set_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$SemioticClassBuilder", b"setCase", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$SemioticClassBuilder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_case(
  self : TtsSpan_SemioticClassBuilder[C],
  grammatical_case : String,
) -> C {
  let args = m_tts_span_semiotic_class_builder__set_case.borrow_args(1)
  args.set_string(0, grammatical_case)
  let value = m_tts_span_semiotic_class_builder__set_case.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_semiotic_class_builder__set_case.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
let m_tts_span_semiotic_class_builder__set_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$SemioticClassBuilder", b"setGender", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$SemioticClassBuilder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_gender(
  self : TtsSpan_SemioticClassBuilder[C],
  gender : String,
) -> C {
  let args = m_tts_span_semiotic_class_builder__set_gender.borrow_args(1)
  args.set_string(0, gender)
  let value = m_tts_span_semiotic_class_builder__set_gender.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_semiotic_class_builder__set_gender.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
let m_tts_span_semiotic_class_builder__set_multiplicity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$SemioticClassBuilder", b"setMultiplicity", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$SemioticClassBuilder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_multiplicity(
  self : TtsSpan_SemioticClassBuilder[C],
  multiplicity : String,
) -> C {
  let args = m_tts_span_semiotic_class_builder__set_multiplicity.borrow_args(1)
  args.set_string(0, multiplicity)
  let value = m_tts_span_semiotic_class_builder__set_multiplicity.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_semiotic_class_builder__set_multiplicity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, C] TtsSpan_SemioticClassBuilder::cast(
  obj : T,
) -> TtsSpan_SemioticClassBuilder[C]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn[C] TtsSpan_SemioticClassBuilder::build(
  self : TtsSpan_SemioticClassBuilder[C],
) -> TtsSpan? {
  let super_ : TtsSpan_Builder[C] = TtsSpan_Builder::from_jobject(self.0)
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_string_argument(
  self : TtsSpan_SemioticClassBuilder[C],
  arg : String,
  value : String,
) -> C {
  let super_ : TtsSpan_Builder[C] = TtsSpan_Builder::from_jobject(self.0)
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_int_argument(
  self : TtsSpan_SemioticClassBuilder[C],
  arg : String,
  value : Int32,
) -> C {
  let super_ : TtsSpan_Builder[C] = TtsSpan_Builder::from_jobject(self.0)
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_SemioticClassBuilder::set_long_argument(
  self : TtsSpan_SemioticClassBuilder[C],
  arg : String,
  value : Int64,
) -> C {
  let super_ : TtsSpan_Builder[C] = TtsSpan_Builder::from_jobject(self.0)
  super_.set_long_argument(arg, value)
}
