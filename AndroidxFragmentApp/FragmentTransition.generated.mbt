///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition>
/// java: androidx.fragment.app.FragmentTransition
pub struct FragmentTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentTransition with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentTransition with fn from_jobject(obj) {
  FragmentTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentTransition with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentTransition")
}

///|
pub impl Eq for FragmentTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentTransition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentTransition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentTransition with Eq::{equal, not_equal}

///|
pub extend FragmentTransition with Hash::{hash_combine, hash}

///|
pub extend FragmentTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentTransition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentTransition {
  fn as_fragment_transition(Self) -> FragmentTransition
}

///|
pub impl IsFragmentTransition for FragmentTransition with fn as_fragment_transition(
  self,
) {
  self
}

///|
pub extend FragmentTransition with IsFragmentTransition::{
  as_fragment_transition,
}

///|
pub impl @JavaLang.IsObject for FragmentTransition with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentTransition with @JavaLang.IsObject::{as_object}

///|
let f_fragment_transition__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/FragmentTransition", b"INSTANCE", b"Landroidx/fragment/app/FragmentTransition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#INSTANCE>
pub fn FragmentTransition::get_instance() -> FragmentTransition {
  match f_fragment_transition__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      FragmentTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentTransition::from_jobject(obj)
  }
}

///|
let f_fragment_transition__platform_impl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/FragmentTransition", b"PLATFORM_IMPL", b"Landroidx/fragment/app/FragmentTransitionImpl;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#PLATFORM_IMPL>
pub fn FragmentTransition::get_platform_impl() -> FragmentTransitionImpl? {
  match f_fragment_transition__platform_impl.get_static_obj() {
    None => None
    Some(obj) => Some(FragmentTransitionImpl::from_jobject(obj))
  }
}

///|
let f_fragment_transition__support_impl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/FragmentTransition", b"SUPPORT_IMPL", b"Landroidx/fragment/app/FragmentTransitionImpl;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#SUPPORT_IMPL>
pub fn FragmentTransition::get_support_impl() -> FragmentTransitionImpl? {
  match f_fragment_transition__support_impl.get_static_obj() {
    None => None
    Some(obj) => Some(FragmentTransitionImpl::from_jobject(obj))
  }
}

///|
let m_fragment_transition__call_shared_element_start_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTransition", b"callSharedElementStartEnd", b"(Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;ZLandroidx/collection/ArrayMap;Z)V",
  true,
)

///|
/// signature: (Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;ZLandroidx/collection/ArrayMap<Ljava/lang/String;Landroid/view/View;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#callSharedElementStartEnd(androidx.fragment.app.Fragment,%20androidx.fragment.app.Fragment,%20boolean,%20androidx.collection.ArrayMap,%20boolean)>
pub fn[T0 : IsFragment, T1 : IsFragment, T3 : @AndroidxCollection.IsArrayMap] FragmentTransition::call_shared_element_start_end(
  in_fragment : T0,
  out_fragment : T1,
  is_pop : Bool,
  shared_elements : T3,
  is_start : Bool,
) -> Unit {
  let args = m_fragment_transition__call_shared_element_start_end.borrow_args(5)
  let held0 = in_fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_fragment.as_fragment().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, is_pop)
  let held3 = shared_elements.as_array_map().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, is_start)
  m_fragment_transition__call_shared_element_start_end.invoke_static_void(args)
  m_fragment_transition__call_shared_element_start_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment_transition__find_key_for_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTransition", b"findKeyForValue", b"(Landroidx/collection/ArrayMap;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// signature: (Landroidx/collection/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;Ljava/lang/String;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#findKeyForValue(androidx.collection.ArrayMap,%20java.lang.String)>
pub fn[T : @AndroidxCollection.IsArrayMap] FragmentTransition::find_key_for_value(
  receiver : T,
  value : String,
) -> String? {
  let args = m_fragment_transition__find_key_for_value.borrow_args(2)
  let held0 = receiver.as_array_map().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, value)
  let value = m_fragment_transition__find_key_for_value.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_fragment_transition__find_key_for_value.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_fragment_transition__retain_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTransition", b"retainValues", b"(Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V",
  true,
)

///|
/// signature: (Landroidx/collection/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;Landroidx/collection/ArrayMap<Ljava/lang/String;Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#retainValues(androidx.collection.ArrayMap,%20androidx.collection.ArrayMap)>
pub fn[T0 : @AndroidxCollection.IsArrayMap, T1 : @AndroidxCollection.IsArrayMap] FragmentTransition::retain_values(
  receiver : T0,
  named_views : T1,
) -> Unit {
  let args = m_fragment_transition__retain_values.borrow_args(2)
  let held0 = receiver.as_array_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = named_views.as_array_map().as_jobject()
  args.set_obj(1, held1)
  m_fragment_transition__retain_values.invoke_static_void(args)
  m_fragment_transition__retain_values.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_transition__set_view_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTransition", b"setViewVisibility", b"(Ljava/util/List;I)V",
  true,
)

///|
/// signature: (Ljava/util/List<+Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#setViewVisibility(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] FragmentTransition::set_view_visibility(
  views : T,
  visibility : Int32,
) -> Unit {
  let args = m_fragment_transition__set_view_visibility.borrow_args(2)
  let held0 = views.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, visibility)
  m_fragment_transition__set_view_visibility.invoke_static_void(args)
  m_fragment_transition__set_view_visibility.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_transition__supports_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTransition", b"supportsTransition", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransition#supportsTransition()>
pub fn FragmentTransition::supports_transition() -> Bool {
  let value = m_fragment_transition__supports_transition.invoke_static_bool_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentTransition::cast(
  obj : T,
) -> FragmentTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
