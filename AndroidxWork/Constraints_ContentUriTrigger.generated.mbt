///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.ContentUriTrigger>
/// java: androidx.work.Constraints$ContentUriTrigger
pub struct Constraints_ContentUriTrigger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Constraints_ContentUriTrigger with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Constraints_ContentUriTrigger with fn from_jobject(
  obj,
) {
  Constraints_ContentUriTrigger(obj)
}

///|
pub impl @JniRuntime.JavaObject for Constraints_ContentUriTrigger with fn static_class_name() {
  Some(b"androidx/work/Constraints$ContentUriTrigger")
}

///|
pub impl Eq for Constraints_ContentUriTrigger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Constraints_ContentUriTrigger with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Constraints_ContentUriTrigger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Constraints_ContentUriTrigger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Constraints_ContentUriTrigger with Eq::{equal, not_equal}

///|
pub extend Constraints_ContentUriTrigger with Hash::{hash_combine, hash}

///|
pub extend Constraints_ContentUriTrigger with Show::{output, to_string}

///|
pub impl @debug.Debug for Constraints_ContentUriTrigger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Constraints_ContentUriTrigger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Constraints_ContentUriTrigger with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraints_ContentUriTrigger {
  fn as_constraints_content_uri_trigger(Self) -> Constraints_ContentUriTrigger
}

///|
pub impl IsConstraints_ContentUriTrigger for Constraints_ContentUriTrigger with fn as_constraints_content_uri_trigger(
  self,
) {
  self
}

///|
pub extend Constraints_ContentUriTrigger with IsConstraints_ContentUriTrigger::{
  as_constraints_content_uri_trigger,
}

///|
pub impl @JavaLang.IsObject for Constraints_ContentUriTrigger with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Constraints_ContentUriTrigger with @JavaLang.IsObject::{as_object}

///|
let m_constraints_content_uri_trigger__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$ContentUriTrigger", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.ContentUriTrigger#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Constraints_ContentUriTrigger::equals(
  self : Constraints_ContentUriTrigger,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_constraints_content_uri_trigger__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_constraints_content_uri_trigger__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$ContentUriTrigger", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.ContentUriTrigger#hashCode()>
pub fn Constraints_ContentUriTrigger::hash_code(
  self : Constraints_ContentUriTrigger,
) -> Int32 {
  let value = m_constraints_content_uri_trigger__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_constraints_content_uri_trigger__is_triggered_for_descendants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$ContentUriTrigger", b"isTriggeredForDescendants", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.ContentUriTrigger#isTriggeredForDescendants()>
pub fn Constraints_ContentUriTrigger::is_triggered_for_descendants(
  self : Constraints_ContentUriTrigger,
) -> Bool {
  let value = m_constraints_content_uri_trigger__is_triggered_for_descendants.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_constraints_content_uri_trigger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$ContentUriTrigger", b"<init>", b"(Landroid/net/Uri;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.ContentUriTrigger#ContentUriTrigger(android.net.Uri,%20boolean)>
pub fn[T : @AndroidNet.IsUri] Constraints_ContentUriTrigger::new(
  uri : T,
  is_triggered_for_descendants : Bool,
) -> Constraints_ContentUriTrigger {
  let args = m_constraints_content_uri_trigger__new.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_triggered_for_descendants)
  let made = m_constraints_content_uri_trigger__new.invoke_new(args)
  m_constraints_content_uri_trigger__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Constraints_ContentUriTrigger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints_ContentUriTrigger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints_content_uri_trigger__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$ContentUriTrigger", b"getUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.ContentUriTrigger#getUri()>
pub fn Constraints_ContentUriTrigger::uri(
  self : Constraints_ContentUriTrigger,
) -> @AndroidNet.Uri {
  let value = m_constraints_content_uri_trigger__uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Constraints_ContentUriTrigger::cast(
  obj : T,
) -> Constraints_ContentUriTrigger? {
  @JniRuntime.cast(obj.as_jobject())
}
