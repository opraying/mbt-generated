///|
/// An easy adapter to map static data to views defined in an XML file.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter>
/// java: android.widget.SimpleAdapter
pub struct SimpleAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleAdapter with fn from_jobject(obj) {
  SimpleAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleAdapter with fn static_class_name() {
  Some(b"android/widget/SimpleAdapter")
}

///|
pub impl Eq for SimpleAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleAdapter with Eq::{equal, not_equal}

///|
pub extend SimpleAdapter with Hash::{hash_combine, hash}

///|
pub extend SimpleAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleAdapter {
  fn as_simple_adapter(Self) -> SimpleAdapter
}

///|
pub impl IsSimpleAdapter for SimpleAdapter with fn as_simple_adapter(self) {
  self
}

///|
pub extend SimpleAdapter with IsSimpleAdapter::{as_simple_adapter}

///|
pub impl IsAdapter for SimpleAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with IsAdapter::{as_adapter}

///|
pub impl IsBaseAdapter for SimpleAdapter with fn as_base_adapter(self) {
  BaseAdapter::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with IsBaseAdapter::{as_base_adapter}

///|
pub impl IsFilterable for SimpleAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with IsFilterable::{as_filterable}

///|
pub impl IsListAdapter for SimpleAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsSpinnerAdapter for SimpleAdapter with fn as_spinner_adapter(self) {
  SpinnerAdapter::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl IsThemedSpinnerAdapter for SimpleAdapter with fn as_themed_spinner_adapter(
  self,
) {
  ThemedSpinnerAdapter::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with IsThemedSpinnerAdapter::{
  as_themed_spinner_adapter,
}

///|
pub impl @JavaLang.IsObject for SimpleAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleAdapter with @JavaLang.IsObject::{as_object}

///|
let m_simple_adapter__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getCount()>
pub fn SimpleAdapter::count(self : SimpleAdapter) -> Int32 {
  let value = m_simple_adapter__count.invoke_i32_0(self.0)
  value
}

///|
let m_simple_adapter__drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getDropDownViewTheme", b"()Landroid/content/res/Resources$Theme;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getDropDownViewTheme()>
pub fn SimpleAdapter::drop_down_view_theme(
  self : SimpleAdapter,
) -> @AndroidContentRes.Resources_Theme? {
  let value = m_simple_adapter__drop_down_view_theme.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources_Theme::from_jobject(obj))
  }
}

///|
let m_simple_adapter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getFilter", b"()Landroid/widget/Filter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getFilter()>
pub fn SimpleAdapter::filter(self : SimpleAdapter) -> Filter? {
  let value = m_simple_adapter__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Filter::from_jobject(obj))
  }
}

///|
let m_simple_adapter__get_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getDropDownView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] SimpleAdapter::get_drop_down_view(
  self : SimpleAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_simple_adapter__get_drop_down_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_simple_adapter__get_drop_down_view.invoke_obj(self.0, args)
  m_simple_adapter__get_drop_down_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_simple_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getItem", b"(I)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getItem(int)>
pub fn SimpleAdapter::get_item(
  self : SimpleAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  let value = m_simple_adapter__get_item.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_simple_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getItemId(int)>
pub fn SimpleAdapter::get_item_id(
  self : SimpleAdapter,
  position : Int32,
) -> Int64 {
  let value = m_simple_adapter__get_item_id.invoke_i64_i32(self.0, position)
  value
}

///|
let m_simple_adapter__get_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] SimpleAdapter::get_view(
  self : SimpleAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_simple_adapter__get_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_simple_adapter__get_view.invoke_obj(self.0, args)
  m_simple_adapter__get_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_simple_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"<init>", b"(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor
/// signature: (Landroid/content/Context;Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;I[Ljava/lang/String;[I)V
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#SimpleAdapter(android.content.Context,%20java.util.List,%20int,%20java.lang.String[],%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsList] SimpleAdapter::new(
  context : T0,
  data : T1,
  resource : Int32,
  from : @JniRuntime.JObjectArray[@JavaLang.JString],
  to : @JniRuntime.JIntArray,
) -> SimpleAdapter {
  let args = m_simple_adapter__new.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, resource)
  let held3 = from.as_jobject()
  args.set_obj(3, held3)
  let held4 = to.as_jobject()
  args.set_obj(4, held4)
  let made = m_simple_adapter__new.invoke_new(args)
  m_simple_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => SimpleAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_adapter__set_drop_down_view_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"setDropDownViewResource", b"(I)V", false,
)

///|
/// Sets the layout resource to create the drop down views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#setDropDownViewResource(int)>
pub fn SimpleAdapter::set_drop_down_view_resource(
  self : SimpleAdapter,
  resource : Int32,
) -> Unit {
  m_simple_adapter__set_drop_down_view_resource.invoke_void_i32(
    self.0,
    resource,
  )
}

///|
let m_simple_adapter__set_drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"setDropDownViewTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Sets the `android.content.res.Resources.Theme` against which drop-down views are inflated.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] SimpleAdapter::set_drop_down_view_theme(
  self : SimpleAdapter,
  theme : T,
) -> Unit {
  m_simple_adapter__set_drop_down_view_theme.invoke_void_obj(
    self.0,
    theme.as_resources_theme().as_jobject(),
  )
}

///|
let m_simple_adapter__set_view_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"setViewBinder", b"(Landroid/widget/SimpleAdapter$ViewBinder;)V",
  false,
)

///|
/// Sets the binder used to bind data to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#setViewBinder(android.widget.SimpleAdapter.ViewBinder)>
pub fn[T : IsSimpleAdapter_ViewBinder] SimpleAdapter::set_view_binder(
  self : SimpleAdapter,
  view_binder : T,
) -> Unit {
  m_simple_adapter__set_view_binder.invoke_void_obj(
    self.0,
    view_binder.as_simple_adapter_view_binder().as_jobject(),
  )
}

///|
let m_simple_adapter__set_view_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"setViewImage", b"(Landroid/widget/ImageView;Ljava/lang/String;)V",
  false,
)

///|
/// Called by bindView() to set the image for an ImageView but only if there is no existing ViewBinder or if the existing ViewBinder cannot handle binding to an ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#setViewImage(android.widget.ImageView,%20java.lang.String)>
pub fn[T : IsImageView] SimpleAdapter::set_view_image(
  self : SimpleAdapter,
  v : T,
  value : String,
) -> Unit {
  let args = m_simple_adapter__set_view_image.borrow_args(2)
  let held0 = v.as_image_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, value)
  m_simple_adapter__set_view_image.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_adapter__set_view_image.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_adapter__set_view_image_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"setViewImage", b"(Landroid/widget/ImageView;I)V",
  false,
)

///|
/// Called by bindView() to set the image for an ImageView but only if there is no existing ViewBinder or if the existing ViewBinder cannot handle binding to an ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#setViewImage(android.widget.ImageView,%20int)>
pub fn[T : IsImageView] SimpleAdapter::set_view_image_int(
  self : SimpleAdapter,
  v : T,
  value : Int32,
) -> Unit {
  m_simple_adapter__set_view_image_int.invoke_void_obj_i32(
    self.0,
    v.as_image_view().as_jobject(),
    value,
  )
}

///|
let m_simple_adapter__set_view_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"setViewText", b"(Landroid/widget/TextView;Ljava/lang/String;)V",
  false,
)

///|
/// Called by bindView() to set the text for a TextView but only if there is no existing ViewBinder or if the existing ViewBinder cannot handle binding to a TextView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#setViewText(android.widget.TextView,%20java.lang.String)>
pub fn[T : IsTextView] SimpleAdapter::set_view_text(
  self : SimpleAdapter,
  v : T,
  text : String,
) -> Unit {
  let args = m_simple_adapter__set_view_text.borrow_args(2)
  let held0 = v.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, text)
  m_simple_adapter__set_view_text.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_adapter__set_view_text.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_adapter__view_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleAdapter", b"getViewBinder", b"()Landroid/widget/SimpleAdapter$ViewBinder;",
  false,
)

///|
/// Returns the `ViewBinder` used to bind data to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleAdapter#getViewBinder()>
pub fn SimpleAdapter::view_binder(
  self : SimpleAdapter,
) -> SimpleAdapter_ViewBinder? {
  let value = m_simple_adapter__view_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SimpleAdapter_ViewBinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleAdapter::cast(
  obj : T,
) -> SimpleAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#hasStableIds()>
pub fn SimpleAdapter::has_stable_ids(self : SimpleAdapter) -> Bool {
  self.as_base_adapter().has_stable_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleAdapter::register_data_set_observer(
  self : SimpleAdapter,
  observer : T,
) -> Unit {
  self.as_base_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleAdapter::unregister_data_set_observer(
  self : SimpleAdapter,
  observer : T,
) -> Unit {
  self.as_base_adapter().unregister_data_set_observer(observer)
}

///|
/// Notifies the attached observers that the underlying data has been changed and any View reflecting the data set should refresh itself.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetChanged()>
pub fn SimpleAdapter::notify_data_set_changed(self : SimpleAdapter) -> Unit {
  self.as_base_adapter().notify_data_set_changed()
}

///|
/// Notifies the attached observers that the underlying data is no longer valid or available.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetInvalidated()>
pub fn SimpleAdapter::notify_data_set_invalidated(self : SimpleAdapter) -> Unit {
  self.as_base_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#areAllItemsEnabled()>
pub fn SimpleAdapter::are_all_items_enabled(self : SimpleAdapter) -> Bool {
  self.as_base_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEnabled(int)>
pub fn SimpleAdapter::is_enabled(
  self : SimpleAdapter,
  position : Int32,
) -> Bool {
  self.as_base_adapter().is_enabled(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getItemViewType(int)>
pub fn SimpleAdapter::get_item_view_type(
  self : SimpleAdapter,
  position : Int32,
) -> Int32 {
  self.as_base_adapter().get_item_view_type(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getViewTypeCount()>
pub fn SimpleAdapter::view_type_count(self : SimpleAdapter) -> Int32 {
  self.as_base_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEmpty()>
pub fn SimpleAdapter::is_empty(self : SimpleAdapter) -> Bool {
  self.as_base_adapter().is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getAutofillOptions()>
pub fn SimpleAdapter::autofill_options(
  self : SimpleAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_base_adapter().autofill_options()
}

///|
/// Sets the value returned by `#getAutofillOptions()`
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#setAutofillOptions(java.lang.CharSequence[])>
pub fn SimpleAdapter::set_autofill_options(
  self : SimpleAdapter,
  options : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit raise @JniRuntime.JniError {
  self.as_base_adapter().set_autofill_options(options)
}
