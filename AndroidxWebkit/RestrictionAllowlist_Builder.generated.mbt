///|
/// RestrictionAllowlist builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/RestrictionAllowlist.Builder>
/// java: androidx.webkit.RestrictionAllowlist$Builder
pub struct RestrictionAllowlist_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RestrictionAllowlist_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RestrictionAllowlist_Builder with fn from_jobject(
  obj,
) {
  RestrictionAllowlist_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RestrictionAllowlist_Builder with fn static_class_name() {
  Some(b"androidx/webkit/RestrictionAllowlist$Builder")
}

///|
pub impl Eq for RestrictionAllowlist_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RestrictionAllowlist_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RestrictionAllowlist_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RestrictionAllowlist_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RestrictionAllowlist_Builder with Eq::{equal, not_equal}

///|
pub extend RestrictionAllowlist_Builder with Hash::{hash_combine, hash}

///|
pub extend RestrictionAllowlist_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RestrictionAllowlist_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RestrictionAllowlist_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RestrictionAllowlist_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRestrictionAllowlist_Builder {
  fn as_restriction_allowlist_builder(Self) -> RestrictionAllowlist_Builder
}

///|
pub impl IsRestrictionAllowlist_Builder for RestrictionAllowlist_Builder with fn as_restriction_allowlist_builder(
  self,
) {
  self
}

///|
pub extend RestrictionAllowlist_Builder with IsRestrictionAllowlist_Builder::{
  as_restriction_allowlist_builder,
}

///|
pub impl @JavaLang.IsObject for RestrictionAllowlist_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RestrictionAllowlist_Builder with @JavaLang.IsObject::{as_object}

///|
let m_restriction_allowlist_builder__add_java_script_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/RestrictionAllowlist$Builder", b"addJavaScriptInterface", b"(Ljava/lang/Object;Ljava/lang/String;)Landroidx/webkit/RestrictionAllowlist$Builder;",
  false,
)

///|
/// This API is the same as `android.webkit.WebView#addJavascriptInterface(Object, String)` except it will only inject the interface into the origin patterns allowed.
/// Docs: <https://developer.android.com/reference/androidx/webkit/RestrictionAllowlist.Builder#addJavaScriptInterface(java.lang.Object,%20java.lang.String)>
pub fn[T : @JavaLang.IsObject] RestrictionAllowlist_Builder::add_java_script_interface(
  self : RestrictionAllowlist_Builder,
  object : T,
  name : String,
) -> RestrictionAllowlist_Builder {
  let args = m_restriction_allowlist_builder__add_java_script_interface.borrow_args(
    2,
  )
  let held0 = object.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_restriction_allowlist_builder__add_java_script_interface.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_restriction_allowlist_builder__add_java_script_interface.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RestrictionAllowlist_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RestrictionAllowlist_Builder::from_jobject(obj)
  }
}

///|
let m_restriction_allowlist_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/RestrictionAllowlist$Builder", b"build", b"()Landroidx/webkit/RestrictionAllowlist;",
  false,
)

///|
/// Constructs a new RestrictionAllowlist that can be attached via `WebViewBuilder#addAllowlist(RestrictionAllowlist)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/RestrictionAllowlist.Builder#build()>
pub fn RestrictionAllowlist_Builder::build(
  self : RestrictionAllowlist_Builder,
) -> RestrictionAllowlist {
  let value = m_restriction_allowlist_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RestrictionAllowlist::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RestrictionAllowlist::from_jobject(obj)
  }
}

///|
let m_restriction_allowlist_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/RestrictionAllowlist$Builder", b"<init>", b"(Ljava/util/Set;)V",
  false,
)

///|
/// Construct a RestrictionAllowlist Builder
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/RestrictionAllowlist.Builder#Builder(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] RestrictionAllowlist_Builder::new(
  origin_patterns : T,
) -> RestrictionAllowlist_Builder {
  let made = m_restriction_allowlist_builder__new.invoke_new_obj(
    origin_patterns.as_set().as_jobject(),
  )
  match made {
    Some(obj) => RestrictionAllowlist_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionAllowlist_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RestrictionAllowlist_Builder::cast(
  obj : T,
) -> RestrictionAllowlist_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
