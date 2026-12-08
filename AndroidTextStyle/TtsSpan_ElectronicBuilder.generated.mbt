///|
/// signature: Landroid/text/style/TtsSpan$SemioticClassBuilder<Landroid/text/style/TtsSpan$ElectronicBuilder;>;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder>
/// java: android.text.style.TtsSpan$ElectronicBuilder
pub struct TtsSpan_ElectronicBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TtsSpan_ElectronicBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_ElectronicBuilder with fn from_jobject(
  obj,
) {
  TtsSpan_ElectronicBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TtsSpan_ElectronicBuilder with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$ElectronicBuilder")
}

///|
pub impl Eq for TtsSpan_ElectronicBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TtsSpan_ElectronicBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TtsSpan_ElectronicBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_ElectronicBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_ElectronicBuilder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_ElectronicBuilder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_ElectronicBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TtsSpan_ElectronicBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_ElectronicBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_ElectronicBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_ElectronicBuilder {
  fn as_tts_span_electronic_builder(Self) -> TtsSpan_ElectronicBuilder
}

///|
pub impl IsTtsSpan_ElectronicBuilder for TtsSpan_ElectronicBuilder with fn as_tts_span_electronic_builder(
  self,
) {
  self
}

///|
pub extend TtsSpan_ElectronicBuilder with IsTtsSpan_ElectronicBuilder::{
  as_tts_span_electronic_builder,
}

///|
pub impl IsTtsSpan_Builder for TtsSpan_ElectronicBuilder with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_ElectronicBuilder with IsTtsSpan_Builder::{
  as_tts_span_builder,
}

///|
pub impl IsTtsSpan_SemioticClassBuilder for TtsSpan_ElectronicBuilder with fn as_tts_span_semiotic_class_builder(
  self,
) {
  TtsSpan_SemioticClassBuilder::from_jobject(self.0)
}

///|
pub extend TtsSpan_ElectronicBuilder with IsTtsSpan_SemioticClassBuilder::{
  as_tts_span_semiotic_class_builder,
}

///|
pub impl @JavaLang.IsObject for TtsSpan_ElectronicBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_ElectronicBuilder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_electronic_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#ElectronicBuilder()>
pub fn TtsSpan_ElectronicBuilder::new() -> TtsSpan_ElectronicBuilder {
  let made = m_tts_span_electronic_builder__new.invoke_new_0()
  match made {
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_electronic_builder__set_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setDomain", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setDomain(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_domain(
  self : TtsSpan_ElectronicBuilder,
  domain : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_domain.borrow_args(1)
  args.set_string(0, domain)
  let value = m_tts_span_electronic_builder__set_domain.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_electronic_builder__set_domain.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_email_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setEmailArguments", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setEmailArguments(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_email_arguments(
  self : TtsSpan_ElectronicBuilder,
  username : String,
  domain : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_email_arguments.borrow_args(2)
  args.set_string(0, username)
  args.set_string(1, domain)
  let value = m_tts_span_electronic_builder__set_email_arguments.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_electronic_builder__set_email_arguments.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_fragment_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setFragmentId", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setFragmentId(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_fragment_id(
  self : TtsSpan_ElectronicBuilder,
  fragment_id : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_fragment_id.borrow_args(1)
  args.set_string(0, fragment_id)
  let value = m_tts_span_electronic_builder__set_fragment_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_electronic_builder__set_fragment_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setPassword", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setPassword(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_password(
  self : TtsSpan_ElectronicBuilder,
  password : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_password.borrow_args(1)
  args.set_string(0, password)
  let value = m_tts_span_electronic_builder__set_password.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_electronic_builder__set_password.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setPath", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setPath(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_path(
  self : TtsSpan_ElectronicBuilder,
  path : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_path.borrow_args(1)
  args.set_string(0, path)
  let value = m_tts_span_electronic_builder__set_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_electronic_builder__set_path.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setPort", b"(I)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setPort(int)>
pub fn TtsSpan_ElectronicBuilder::set_port(
  self : TtsSpan_ElectronicBuilder,
  port : Int32,
) -> TtsSpan_ElectronicBuilder {
  let value = m_tts_span_electronic_builder__set_port.invoke_obj_i32(
    self.0,
    port,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setProtocol", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setProtocol(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_protocol(
  self : TtsSpan_ElectronicBuilder,
  protocol : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_protocol.borrow_args(1)
  args.set_string(0, protocol)
  let value = m_tts_span_electronic_builder__set_protocol.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_electronic_builder__set_protocol.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_query_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setQueryString", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setQueryString(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_query_string(
  self : TtsSpan_ElectronicBuilder,
  query_string : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_query_string.borrow_args(1)
  args.set_string(0, query_string)
  let value = m_tts_span_electronic_builder__set_query_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_electronic_builder__set_query_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
let m_tts_span_electronic_builder__set_username : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$ElectronicBuilder", b"setUsername", b"(Ljava/lang/String;)Landroid/text/style/TtsSpan$ElectronicBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.ElectronicBuilder#setUsername(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_username(
  self : TtsSpan_ElectronicBuilder,
  username : String,
) -> TtsSpan_ElectronicBuilder {
  let args = m_tts_span_electronic_builder__set_username.borrow_args(1)
  args.set_string(0, username)
  let value = m_tts_span_electronic_builder__set_username.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tts_span_electronic_builder__set_username.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TtsSpan_ElectronicBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TtsSpan_ElectronicBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TtsSpan_ElectronicBuilder::cast(
  obj : T,
) -> TtsSpan_ElectronicBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setGender(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_gender(
  self : TtsSpan_ElectronicBuilder,
  gender : String,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_ElectronicBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_gender(gender)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setAnimacy(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_animacy(
  self : TtsSpan_ElectronicBuilder,
  animacy : String,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_ElectronicBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_animacy(animacy)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setMultiplicity(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_multiplicity(
  self : TtsSpan_ElectronicBuilder,
  multiplicity : String,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_ElectronicBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_multiplicity(multiplicity)
}

///|
/// signature: (Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.SemioticClassBuilder#setCase(java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_case(
  self : TtsSpan_ElectronicBuilder,
  grammatical_case : String,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_SemioticClassBuilder[TtsSpan_ElectronicBuilder] = TtsSpan_SemioticClassBuilder::from_jobject(
    self.0,
  )
  super_.set_case(grammatical_case)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn TtsSpan_ElectronicBuilder::build(
  self : TtsSpan_ElectronicBuilder,
) -> TtsSpan? {
  let super_ : TtsSpan_Builder[TtsSpan_ElectronicBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.build()
}

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn TtsSpan_ElectronicBuilder::set_string_argument(
  self : TtsSpan_ElectronicBuilder,
  arg : String,
  value : String,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_ElectronicBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_string_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn TtsSpan_ElectronicBuilder::set_int_argument(
  self : TtsSpan_ElectronicBuilder,
  arg : String,
  value : Int32,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_ElectronicBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_int_argument(arg, value)
}

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn TtsSpan_ElectronicBuilder::set_long_argument(
  self : TtsSpan_ElectronicBuilder,
  arg : String,
  value : Int64,
) -> TtsSpan_ElectronicBuilder {
  let super_ : TtsSpan_Builder[TtsSpan_ElectronicBuilder] = TtsSpan_Builder::from_jobject(
    self.0,
  )
  super_.set_long_argument(arg, value)
}
