///|
/// Defines a filterable behavior.
/// Docs: <https://developer.android.com/reference/android/widget/Filterable>
/// java: android.widget.Filterable
pub struct Filterable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Filterable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Filterable with fn from_jobject(obj) {
  Filterable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Filterable with fn static_class_name() {
  Some(b"android/widget/Filterable")
}

///|
pub impl Eq for Filterable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Filterable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Filterable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Filterable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Filterable with Eq::{equal, not_equal}

///|
pub extend Filterable with Hash::{hash_combine, hash}

///|
pub extend Filterable with Show::{output, to_string}

///|
pub impl @debug.Debug for Filterable with fn to_repr(self) {
  @debug.Repr::opaque_("Filterable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Filterable with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilterable {
  fn as_filterable(Self) -> Filterable
}

///|
pub impl IsFilterable for Filterable with fn as_filterable(self) {
  self
}

///|
pub extend Filterable with IsFilterable::{as_filterable}

///|
pub impl @JavaLang.IsObject for Filterable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Filterable with @JavaLang.IsObject::{as_object}

///|
let m_filterable__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Filterable", b"getFilter", b"()Landroid/widget/Filter;", false,
)

///|
/// Returns a filter that can be used to constrain data with a filtering pattern.
/// Docs: <https://developer.android.com/reference/android/widget/Filterable#getFilter()>
pub fn Filterable::filter(self : Filterable) -> Filter? {
  let value = m_filterable__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Filter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Filterable::cast(obj : T) -> Filterable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.Filterable.getFilter`.
pub fn Filterable::implement(
  filter : () -> Filter? raise?,
) -> Filterable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/widget/Filterable"], (
    __sig,
    _args,
  ) => {
    if __sig == "getFilter()Landroid/widget/Filter;" {
      match filter() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  Filterable::from_jobject(__proxy)
}
