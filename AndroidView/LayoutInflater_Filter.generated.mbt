///|
/// Hook to allow clients of the LayoutInflater to restrict the set of Views that are allowed to be inflated.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Filter>
/// java: android.view.LayoutInflater$Filter
pub struct LayoutInflater_Filter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Filter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Filter with fn from_jobject(
  obj,
) {
  LayoutInflater_Filter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater_Filter with fn static_class_name() {
  Some(b"android/view/LayoutInflater$Filter")
}

///|
pub impl Eq for LayoutInflater_Filter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutInflater_Filter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutInflater_Filter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutInflater_Filter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutInflater_Filter with Eq::{equal, not_equal}

///|
pub extend LayoutInflater_Filter with Hash::{hash_combine, hash}

///|
pub extend LayoutInflater_Filter with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutInflater_Filter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutInflater_Filter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutInflater_Filter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutInflater_Filter {
  fn as_layout_inflater_filter(Self) -> LayoutInflater_Filter
}

///|
pub impl IsLayoutInflater_Filter for LayoutInflater_Filter with fn as_layout_inflater_filter(
  self,
) {
  self
}

///|
pub extend LayoutInflater_Filter with IsLayoutInflater_Filter::{
  as_layout_inflater_filter,
}

///|
pub impl @JavaLang.IsObject for LayoutInflater_Filter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutInflater_Filter with @JavaLang.IsObject::{as_object}

///|
let m_layout_inflater_filter__on_load_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater$Filter", b"onLoadClass", b"(Ljava/lang/Class;)Z",
  false,
)

///|
/// Hook to allow clients of the LayoutInflater to restrict the set of Views that are allowed to be inflated.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater.Filter#onLoadClass(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] LayoutInflater_Filter::on_load_class(
  self : LayoutInflater_Filter,
  clazz : T,
) -> Bool {
  let value = m_layout_inflater_filter__on_load_class.invoke_bool_obj(
    self.0,
    clazz.as_class().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutInflater_Filter::cast(
  obj : T,
) -> LayoutInflater_Filter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.LayoutInflater$Filter.onLoadClass`.
pub fn LayoutInflater_Filter::implement(
  on_load_class : (@JavaLang.Class[@JniRuntime.JObject]?) -> Bool raise?,
) -> LayoutInflater_Filter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/LayoutInflater$Filter"],
    (__sig, __args) => {
      if __sig == "onLoadClass(Ljava/lang/Class;)Z" && __args.length() >= 1 {
        let __a0 : @JavaLang.Class[@JniRuntime.JObject]? = match __args[0] {
          None => None
          Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_load_class(__a0)))
      } else {
        None
      }
    },
  )
  LayoutInflater_Filter::from_jobject(__proxy)
}
