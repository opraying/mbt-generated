///|
/// Helper for accessing features in `LayoutInflater`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/LayoutInflaterCompat>
/// java: androidx.core.view.LayoutInflaterCompat
pub struct LayoutInflaterCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutInflaterCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflaterCompat with fn from_jobject(
  obj,
) {
  LayoutInflaterCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflaterCompat with fn static_class_name() {
  Some(b"androidx/core/view/LayoutInflaterCompat")
}

///|
pub impl Eq for LayoutInflaterCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutInflaterCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutInflaterCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutInflaterCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutInflaterCompat with Eq::{equal, not_equal}

///|
pub extend LayoutInflaterCompat with Hash::{hash_combine, hash}

///|
pub extend LayoutInflaterCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutInflaterCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutInflaterCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutInflaterCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutInflaterCompat {
  fn as_layout_inflater_compat(Self) -> LayoutInflaterCompat
}

///|
pub impl IsLayoutInflaterCompat for LayoutInflaterCompat with fn as_layout_inflater_compat(
  self,
) {
  self
}

///|
pub extend LayoutInflaterCompat with IsLayoutInflaterCompat::{
  as_layout_inflater_compat,
}

///|
pub impl @JavaLang.IsObject for LayoutInflaterCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutInflaterCompat with @JavaLang.IsObject::{as_object}

///|
let m_layout_inflater_compat__get_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/LayoutInflaterCompat", b"getFactory", b"(Landroid/view/LayoutInflater;)Landroidx/core/view/LayoutInflaterFactory;",
  true,
)

///|
/// Return the current `LayoutInflaterFactory` (or null).
/// Docs: <https://developer.android.com/reference/androidx/core/view/LayoutInflaterCompat#getFactory(android.view.LayoutInflater)>
pub fn[T : @AndroidView.IsLayoutInflater] LayoutInflaterCompat::get_factory(
  inflater : T,
) -> LayoutInflaterFactory? {
  let value = m_layout_inflater_compat__get_factory.invoke_static_obj_obj(
    inflater.as_layout_inflater().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LayoutInflaterFactory::from_jobject(obj))
  }
}

///|
let m_layout_inflater_compat__set_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/LayoutInflaterCompat", b"setFactory", b"(Landroid/view/LayoutInflater;Landroidx/core/view/LayoutInflaterFactory;)V",
  true,
)

///|
/// Attach a custom Factory interface for creating views while using this LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/core/view/LayoutInflaterCompat#setFactory(android.view.LayoutInflater,%20androidx.core.view.LayoutInflaterFactory)>
pub fn[T0 : @AndroidView.IsLayoutInflater, T1 : IsLayoutInflaterFactory] LayoutInflaterCompat::set_factory(
  inflater : T0,
  factory : T1,
) -> Unit {
  let args = m_layout_inflater_compat__set_factory.borrow_args(2)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_layout_inflater_factory().as_jobject()
  args.set_obj(1, held1)
  m_layout_inflater_compat__set_factory.invoke_static_void(args)
  m_layout_inflater_compat__set_factory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_layout_inflater_compat__set_factory2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/LayoutInflaterCompat", b"setFactory2", b"(Landroid/view/LayoutInflater;Landroid/view/LayoutInflater$Factory2;)V",
  true,
)

///|
/// Attach a custom `LayoutInflater.Factory2` for creating views while using this `LayoutInflater`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/LayoutInflaterCompat#setFactory2(android.view.LayoutInflater,%20android.view.LayoutInflater.Factory2)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsLayoutInflater_Factory2,
] LayoutInflaterCompat::set_factory2(
  inflater : T0,
  factory : T1,
) -> Unit {
  let args = m_layout_inflater_compat__set_factory2.borrow_args(2)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = factory.as_layout_inflater_factory2().as_jobject()
  args.set_obj(1, held1)
  m_layout_inflater_compat__set_factory2.invoke_static_void(args)
  m_layout_inflater_compat__set_factory2.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutInflaterCompat::cast(
  obj : T,
) -> LayoutInflaterCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
