///|
/// signature: <C:Landroid/text/style/TtsSpan$Builder<*>;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder>
/// java: android.text.style.TtsSpan$Builder
pub struct TtsSpan_Builder[C](@JniRuntime.JObject)

///|
pub impl[C] @JniRuntime.JavaObject for TtsSpan_Builder[C] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[C] @JniRuntime.JavaObject for TtsSpan_Builder[C] with fn from_jobject(
  obj,
) {
  TtsSpan_Builder(obj)
}

///|
pub impl[C] @JniRuntime.JavaObject for TtsSpan_Builder[C] with fn static_class_name() {
  Some(b"android/text/style/TtsSpan$Builder")
}

///|
pub impl[C] Eq for TtsSpan_Builder[C] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[C] Hash for TtsSpan_Builder[C] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[C] Show for TtsSpan_Builder[C] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TtsSpan_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TtsSpan_Builder with Eq::{equal, not_equal}

///|
pub extend TtsSpan_Builder with Hash::{hash_combine, hash}

///|
pub extend TtsSpan_Builder with Show::{output, to_string}

///|
pub impl[C] @debug.Debug for TtsSpan_Builder[C] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TtsSpan_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TtsSpan_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTtsSpan_Builder {
  fn as_tts_span_builder(Self) -> TtsSpan_Builder[@JniRuntime.JObject]
}

///|
pub impl[C] IsTtsSpan_Builder for TtsSpan_Builder[C] with fn as_tts_span_builder(
  self,
) {
  TtsSpan_Builder::from_jobject(self.0)
}

///|
pub extend TtsSpan_Builder with IsTtsSpan_Builder::{as_tts_span_builder}

///|
pub impl[C] @JavaLang.IsObject for TtsSpan_Builder[C] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TtsSpan_Builder with @JavaLang.IsObject::{as_object}

///|
let m_tts_span_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$Builder", b"build", b"()Landroid/text/style/TtsSpan;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#build()>
pub fn[C] TtsSpan_Builder::build(self : TtsSpan_Builder[C]) -> TtsSpan? {
  let value = m_tts_span_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TtsSpan::from_jobject(obj))
  }
}

///|
let m_tts_span_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$Builder", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#Builder(java.lang.String)>
pub fn[C] TtsSpan_Builder::new(type_ : String) -> TtsSpan_Builder[C] {
  let args = m_tts_span_builder__new.borrow_args(1)
  args.set_string(0, type_)
  let made = m_tts_span_builder__new.invoke_new(args)
  args.drop_locals()
  m_tts_span_builder__new.release_args()
  match made {
    Some(obj) => TtsSpan_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TtsSpan_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tts_span_builder__set_int_argument : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$Builder", b"setIntArgument", b"(Ljava/lang/String;I)Landroid/text/style/TtsSpan$Builder;",
  false,
)

///|
/// signature: (Ljava/lang/String;I)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setIntArgument(java.lang.String,%20int)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_Builder::set_int_argument(
  self : TtsSpan_Builder[C],
  arg : String,
  value : Int32,
) -> C {
  let args = m_tts_span_builder__set_int_argument.borrow_args(2)
  args.set_string(0, arg)
  args.set_i32(1, value)
  let value = m_tts_span_builder__set_int_argument.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_builder__set_int_argument.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
let m_tts_span_builder__set_long_argument : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$Builder", b"setLongArgument", b"(Ljava/lang/String;J)Landroid/text/style/TtsSpan$Builder;",
  false,
)

///|
/// signature: (Ljava/lang/String;J)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setLongArgument(java.lang.String,%20long)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_Builder::set_long_argument(
  self : TtsSpan_Builder[C],
  arg : String,
  value : Int64,
) -> C {
  let args = m_tts_span_builder__set_long_argument.borrow_args(2)
  args.set_string(0, arg)
  args.set_i64(1, value)
  let value = m_tts_span_builder__set_long_argument.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_builder__set_long_argument.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
let m_tts_span_builder__set_string_argument : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TtsSpan$Builder", b"setStringArgument", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/text/style/TtsSpan$Builder;",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;)TC;
/// Docs: <https://developer.android.com/reference/android/text/style/TtsSpan.Builder#setStringArgument(java.lang.String,%20java.lang.String)>
pub fn[C : @JniRuntime.JavaObject] TtsSpan_Builder::set_string_argument(
  self : TtsSpan_Builder[C],
  arg : String,
  value : String,
) -> C {
  let args = m_tts_span_builder__set_string_argument.borrow_args(2)
  args.set_string(0, arg)
  args.set_string(1, value)
  let value = m_tts_span_builder__set_string_argument.invoke_obj(self.0, args)
  args.drop_locals()
  m_tts_span_builder__set_string_argument.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      C::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => C::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, C] TtsSpan_Builder::cast(
  obj : T,
) -> TtsSpan_Builder[C]? {
  @JniRuntime.cast(obj.as_jobject())
}
