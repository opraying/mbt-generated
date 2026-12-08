///|
/// Builder class for `PrefetchOptions`
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions.Builder>
/// java: androidx.browser.customtabs.PrefetchOptions$Builder
pub struct PrefetchOptions_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchOptions_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchOptions_Builder with fn from_jobject(
  obj,
) {
  PrefetchOptions_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchOptions_Builder with fn static_class_name() {
  Some(b"androidx/browser/customtabs/PrefetchOptions$Builder")
}

///|
pub impl Eq for PrefetchOptions_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchOptions_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchOptions_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchOptions_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchOptions_Builder with Eq::{equal, not_equal}

///|
pub extend PrefetchOptions_Builder with Hash::{hash_combine, hash}

///|
pub extend PrefetchOptions_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchOptions_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchOptions_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchOptions_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchOptions_Builder {
  fn as_prefetch_options_builder(Self) -> PrefetchOptions_Builder
}

///|
pub impl IsPrefetchOptions_Builder for PrefetchOptions_Builder with fn as_prefetch_options_builder(
  self,
) {
  self
}

///|
pub extend PrefetchOptions_Builder with IsPrefetchOptions_Builder::{
  as_prefetch_options_builder,
}

///|
pub impl @JavaLang.IsObject for PrefetchOptions_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchOptions_Builder with @JavaLang.IsObject::{as_object}

///|
let m_prefetch_options_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PrefetchOptions$Builder", b"build", b"()Landroidx/browser/customtabs/PrefetchOptions;",
  false,
)

///|
/// Combines all the options that have been into a `PrefetchOptions` object.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions.Builder#build()>
pub fn PrefetchOptions_Builder::build(
  self : PrefetchOptions_Builder,
) -> PrefetchOptions {
  let value = m_prefetch_options_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchOptions::from_jobject(obj)
  }
}

///|
let m_prefetch_options_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PrefetchOptions$Builder", b"<init>", b"()V", false,
)

///|
/// Creates an empty `PrefetchOptions.Builder` object.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions.Builder#Builder()>
pub fn PrefetchOptions_Builder::new() -> PrefetchOptions_Builder {
  let made = m_prefetch_options_builder__new.invoke_new_0()
  match made {
    Some(obj) => PrefetchOptions_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_options_builder__set_requires_anonymous_ip_when_cross_origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PrefetchOptions$Builder", b"setRequiresAnonymousIpWhenCrossOrigin",
  b"(Z)Landroidx/browser/customtabs/PrefetchOptions$Builder;", false,
)

///|
/// Set true to anonymize IP address of the prefetch request when it is cross-origin.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions.Builder#setRequiresAnonymousIpWhenCrossOrigin(boolean)>
pub fn PrefetchOptions_Builder::set_requires_anonymous_ip_when_cross_origin(
  self : PrefetchOptions_Builder,
  requires_anonymous_ip_when_cross_origin : Bool,
) -> PrefetchOptions_Builder {
  let args = m_prefetch_options_builder__set_requires_anonymous_ip_when_cross_origin.borrow_args(
    1,
  )
  args.set_bool(0, requires_anonymous_ip_when_cross_origin)
  let value = m_prefetch_options_builder__set_requires_anonymous_ip_when_cross_origin.invoke_obj(
    self.0,
    args,
  )
  m_prefetch_options_builder__set_requires_anonymous_ip_when_cross_origin.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchOptions_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_options_builder__set_source_origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PrefetchOptions$Builder", b"setSourceOrigin", b"(Landroid/net/Uri;)Landroidx/browser/customtabs/PrefetchOptions$Builder;",
  false,
)

///|
/// The origin that prefetch is requested from.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions.Builder#setSourceOrigin(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] PrefetchOptions_Builder::set_source_origin(
  self : PrefetchOptions_Builder,
  source_origin : T,
) -> PrefetchOptions_Builder {
  let value = m_prefetch_options_builder__set_source_origin.invoke_obj_obj(
    self.0,
    source_origin.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchOptions_Builder::cast(
  obj : T,
) -> PrefetchOptions_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
