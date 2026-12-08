///|
/// ViewCacheExtension is a helper class to provide an additional layer of view caching that can be controlled by the developer.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewCacheExtension>
/// java: androidx.recyclerview.widget.RecyclerView$ViewCacheExtension
pub struct RecyclerView_ViewCacheExtension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ViewCacheExtension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ViewCacheExtension with fn from_jobject(
  obj,
) {
  RecyclerView_ViewCacheExtension(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ViewCacheExtension with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ViewCacheExtension")
}

///|
pub impl Eq for RecyclerView_ViewCacheExtension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_ViewCacheExtension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_ViewCacheExtension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_ViewCacheExtension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_ViewCacheExtension with Eq::{equal, not_equal}

///|
pub extend RecyclerView_ViewCacheExtension with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_ViewCacheExtension with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_ViewCacheExtension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_ViewCacheExtension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_ViewCacheExtension with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_ViewCacheExtension {
  fn as_recycler_view_view_cache_extension(Self) -> RecyclerView_ViewCacheExtension
}

///|
pub impl IsRecyclerView_ViewCacheExtension for RecyclerView_ViewCacheExtension with fn as_recycler_view_view_cache_extension(
  self,
) {
  self
}

///|
pub extend RecyclerView_ViewCacheExtension with IsRecyclerView_ViewCacheExtension::{
  as_recycler_view_view_cache_extension,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_ViewCacheExtension with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_ViewCacheExtension with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_view_cache_extension__get_view_for_position_and_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewCacheExtension", b"getViewForPositionAndType",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)Landroid/view/View;",
  false,
)

///|
/// Returns a View that can be binded to the given Adapter position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewCacheExtension#getViewForPositionAndType(androidx.recyclerview.widget.RecyclerView.Recycler,%20int,%20int)>
pub fn[T : IsRecyclerView_Recycler] RecyclerView_ViewCacheExtension::get_view_for_position_and_type(
  self : RecyclerView_ViewCacheExtension,
  recycler : T,
  position : Int32,
  type_ : Int32,
) -> @AndroidView.View? {
  let args = m_recycler_view_view_cache_extension__get_view_for_position_and_type.borrow_args(
    3,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  args.set_i32(2, type_)
  let value = m_recycler_view_view_cache_extension__get_view_for_position_and_type.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_view_cache_extension__get_view_for_position_and_type.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_view_cache_extension__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ViewCacheExtension", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ViewCacheExtension#ViewCacheExtension()>
pub fn RecyclerView_ViewCacheExtension::new() -> RecyclerView_ViewCacheExtension {
  let made = m_recycler_view_view_cache_extension__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_ViewCacheExtension::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ViewCacheExtension::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_ViewCacheExtension::cast(
  obj : T,
) -> RecyclerView_ViewCacheExtension? {
  @JniRuntime.cast(obj.as_jobject())
}
