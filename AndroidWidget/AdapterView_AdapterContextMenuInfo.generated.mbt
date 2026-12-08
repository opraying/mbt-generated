///|
/// Extra menu information provided to the `android.view.View.OnCreateContextMenuListener#onCreateContextMenu(ContextMenu, View, ContextMenuInfo) ` callback when a context menu is brought
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.AdapterContextMenuInfo>
/// java: android.widget.AdapterView$AdapterContextMenuInfo
pub struct AdapterView_AdapterContextMenuInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdapterView_AdapterContextMenuInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_AdapterContextMenuInfo with fn from_jobject(
  obj,
) {
  AdapterView_AdapterContextMenuInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdapterView_AdapterContextMenuInfo with fn static_class_name() {
  Some(b"android/widget/AdapterView$AdapterContextMenuInfo")
}

///|
pub impl Eq for AdapterView_AdapterContextMenuInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdapterView_AdapterContextMenuInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdapterView_AdapterContextMenuInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdapterView_AdapterContextMenuInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdapterView_AdapterContextMenuInfo with Eq::{equal, not_equal}

///|
pub extend AdapterView_AdapterContextMenuInfo with Hash::{hash_combine, hash}

///|
pub extend AdapterView_AdapterContextMenuInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AdapterView_AdapterContextMenuInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AdapterView_AdapterContextMenuInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdapterView_AdapterContextMenuInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdapterView_AdapterContextMenuInfo {
  fn as_adapter_view_adapter_context_menu_info(Self) -> AdapterView_AdapterContextMenuInfo
}

///|
pub impl IsAdapterView_AdapterContextMenuInfo for AdapterView_AdapterContextMenuInfo with fn as_adapter_view_adapter_context_menu_info(
  self,
) {
  self
}

///|
pub extend AdapterView_AdapterContextMenuInfo with IsAdapterView_AdapterContextMenuInfo::{
  as_adapter_view_adapter_context_menu_info,
}

///|
pub impl @AndroidView.IsContextMenu_ContextMenuInfo for AdapterView_AdapterContextMenuInfo with fn as_context_menu_context_menu_info(
  self,
) {
  @AndroidView.ContextMenu_ContextMenuInfo::from_jobject(self.0)
}

///|
pub extend AdapterView_AdapterContextMenuInfo with @AndroidView.IsContextMenu_ContextMenuInfo::{
  as_context_menu_context_menu_info,
}

///|
pub impl @JavaLang.IsObject for AdapterView_AdapterContextMenuInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdapterView_AdapterContextMenuInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_adapter_view_adapter_context_menu_info__id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AdapterView$AdapterContextMenuInfo", b"id", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.AdapterContextMenuInfo#id>
pub fn AdapterView_AdapterContextMenuInfo::get_id(
  self : AdapterView_AdapterContextMenuInfo,
) -> Int64 {
  f_adapter_view_adapter_context_menu_info__id.get_i64(self.0)
}

///|
pub fn AdapterView_AdapterContextMenuInfo::set_id(
  self : AdapterView_AdapterContextMenuInfo,
  value : Int64,
) -> Unit {
  f_adapter_view_adapter_context_menu_info__id.set_i64(self.0, value)
}

///|
let f_adapter_view_adapter_context_menu_info__position : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AdapterView$AdapterContextMenuInfo", b"position", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.AdapterContextMenuInfo#position>
pub fn AdapterView_AdapterContextMenuInfo::get_position(
  self : AdapterView_AdapterContextMenuInfo,
) -> Int32 {
  f_adapter_view_adapter_context_menu_info__position.get_i32(self.0)
}

///|
pub fn AdapterView_AdapterContextMenuInfo::set_position(
  self : AdapterView_AdapterContextMenuInfo,
  value : Int32,
) -> Unit {
  f_adapter_view_adapter_context_menu_info__position.set_i32(self.0, value)
}

///|
let f_adapter_view_adapter_context_menu_info__target_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AdapterView$AdapterContextMenuInfo", b"targetView", b"Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.AdapterContextMenuInfo#targetView>
pub fn AdapterView_AdapterContextMenuInfo::get_target_view(
  self : AdapterView_AdapterContextMenuInfo,
) -> @AndroidView.View? {
  match f_adapter_view_adapter_context_menu_info__target_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn AdapterView_AdapterContextMenuInfo::set_target_view(
  self : AdapterView_AdapterContextMenuInfo,
  value : @AndroidView.View,
) -> Unit {
  f_adapter_view_adapter_context_menu_info__target_view.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_adapter_view_adapter_context_menu_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AdapterView$AdapterContextMenuInfo", b"<init>", b"(Landroid/view/View;IJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView.AdapterContextMenuInfo#AdapterContextMenuInfo(android.view.View,%20int,%20long)>
pub fn[T : @AndroidView.IsView] AdapterView_AdapterContextMenuInfo::new(
  target_view : T,
  position : Int32,
  id : Int64,
) -> AdapterView_AdapterContextMenuInfo {
  let args = m_adapter_view_adapter_context_menu_info__new.borrow_args(3)
  let held0 = target_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  args.set_i64(2, id)
  let made = m_adapter_view_adapter_context_menu_info__new.invoke_new(args)
  m_adapter_view_adapter_context_menu_info__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AdapterView_AdapterContextMenuInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdapterView_AdapterContextMenuInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AdapterView_AdapterContextMenuInfo::cast(
  obj : T,
) -> AdapterView_AdapterContextMenuInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
