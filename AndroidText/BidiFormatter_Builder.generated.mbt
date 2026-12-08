///|
/// A class for building a BidiFormatter with non-default options.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder>
/// java: android.text.BidiFormatter$Builder
pub struct BidiFormatter_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BidiFormatter_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BidiFormatter_Builder with fn from_jobject(
  obj,
) {
  BidiFormatter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BidiFormatter_Builder with fn static_class_name() {
  Some(b"android/text/BidiFormatter$Builder")
}

///|
pub impl Eq for BidiFormatter_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BidiFormatter_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BidiFormatter_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BidiFormatter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BidiFormatter_Builder with Eq::{equal, not_equal}

///|
pub extend BidiFormatter_Builder with Hash::{hash_combine, hash}

///|
pub extend BidiFormatter_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BidiFormatter_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BidiFormatter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BidiFormatter_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBidiFormatter_Builder {
  fn as_bidi_formatter_builder(Self) -> BidiFormatter_Builder
}

///|
pub impl IsBidiFormatter_Builder for BidiFormatter_Builder with fn as_bidi_formatter_builder(
  self,
) {
  self
}

///|
pub extend BidiFormatter_Builder with IsBidiFormatter_Builder::{
  as_bidi_formatter_builder,
}

///|
pub impl @JavaLang.IsObject for BidiFormatter_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BidiFormatter_Builder with @JavaLang.IsObject::{as_object}

///|
let m_bidi_formatter_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter$Builder", b"build", b"()Landroid/text/BidiFormatter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder#build()>
pub fn BidiFormatter_Builder::build(
  self : BidiFormatter_Builder,
) -> BidiFormatter? {
  let value = m_bidi_formatter_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BidiFormatter::from_jobject(obj))
  }
}

///|
let m_bidi_formatter_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter$Builder", b"<init>", b"()V", false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder#Builder()>
pub fn BidiFormatter_Builder::new() -> BidiFormatter_Builder {
  let made = m_bidi_formatter_builder__new.invoke_new_0()
  match made {
    Some(obj) => BidiFormatter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BidiFormatter_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bidi_formatter_builder__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter$Builder", b"<init>", b"(Z)V", false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder#Builder(boolean)>
pub fn BidiFormatter_Builder::new_bool(
  rtl_context : Bool,
) -> BidiFormatter_Builder {
  let args = m_bidi_formatter_builder__new_bool.borrow_args(1)
  args.set_bool(0, rtl_context)
  let made = m_bidi_formatter_builder__new_bool.invoke_new(args)
  m_bidi_formatter_builder__new_bool.release_args()
  match made {
    Some(obj) => BidiFormatter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BidiFormatter_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bidi_formatter_builder__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter$Builder", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder#Builder(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BidiFormatter_Builder::new_locale(
  locale : T,
) -> BidiFormatter_Builder {
  let made = m_bidi_formatter_builder__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => BidiFormatter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BidiFormatter_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bidi_formatter_builder__set_text_direction_heuristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter$Builder", b"setTextDirectionHeuristic", b"(Landroid/text/TextDirectionHeuristic;)Landroid/text/BidiFormatter$Builder;",
  false,
)

///|
/// Specifies the default directionality estimation algorithm to be used by the BidiFormatter.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder#setTextDirectionHeuristic(android.text.TextDirectionHeuristic)>
pub fn[T : IsTextDirectionHeuristic] BidiFormatter_Builder::set_text_direction_heuristic(
  self : BidiFormatter_Builder,
  heuristic : T,
) -> BidiFormatter_Builder {
  let value = m_bidi_formatter_builder__set_text_direction_heuristic.invoke_obj_obj(
    self.0,
    heuristic.as_text_direction_heuristic().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BidiFormatter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BidiFormatter_Builder::from_jobject(obj)
  }
}

///|
let m_bidi_formatter_builder__stereo_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter$Builder", b"stereoReset", b"(Z)Landroid/text/BidiFormatter$Builder;",
  false,
)

///|
/// Specifies whether the BidiFormatter to be built should also "reset" directionality before a string being bidi-wrapped, not just after it.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter.Builder#stereoReset(boolean)>
pub fn BidiFormatter_Builder::stereo_reset(
  self : BidiFormatter_Builder,
  stereo_reset : Bool,
) -> BidiFormatter_Builder {
  let args = m_bidi_formatter_builder__stereo_reset.borrow_args(1)
  args.set_bool(0, stereo_reset)
  let value = m_bidi_formatter_builder__stereo_reset.invoke_obj(self.0, args)
  m_bidi_formatter_builder__stereo_reset.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BidiFormatter_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BidiFormatter_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BidiFormatter_Builder::cast(
  obj : T,
) -> BidiFormatter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
