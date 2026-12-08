///|
/// List adapter that wraps another list adapter.
/// Docs: <https://developer.android.com/reference/android/widget/WrapperListAdapter>
/// java: android.widget.WrapperListAdapter
pub struct WrapperListAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WrapperListAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WrapperListAdapter with fn from_jobject(obj) {
  WrapperListAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for WrapperListAdapter with fn static_class_name() {
  Some(b"android/widget/WrapperListAdapter")
}

///|
pub impl Eq for WrapperListAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WrapperListAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WrapperListAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WrapperListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WrapperListAdapter with Eq::{equal, not_equal}

///|
pub extend WrapperListAdapter with Hash::{hash_combine, hash}

///|
pub extend WrapperListAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for WrapperListAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WrapperListAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WrapperListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsWrapperListAdapter {
  fn as_wrapper_list_adapter(Self) -> WrapperListAdapter
}

///|
pub impl IsWrapperListAdapter for WrapperListAdapter with fn as_wrapper_list_adapter(
  self,
) {
  self
}

///|
pub extend WrapperListAdapter with IsWrapperListAdapter::{
  as_wrapper_list_adapter,
}

///|
pub impl IsAdapter for WrapperListAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend WrapperListAdapter with IsAdapter::{as_adapter}

///|
pub impl IsListAdapter for WrapperListAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend WrapperListAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl @JavaLang.IsObject for WrapperListAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WrapperListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_wrapper_list_adapter__wrapped_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/WrapperListAdapter", b"getWrappedAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Returns the adapter wrapped by this list adapter.
/// Docs: <https://developer.android.com/reference/android/widget/WrapperListAdapter#getWrappedAdapter()>
pub fn WrapperListAdapter::wrapped_adapter(
  self : WrapperListAdapter,
) -> ListAdapter? {
  let value = m_wrapper_list_adapter__wrapped_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ListAdapter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WrapperListAdapter::cast(
  obj : T,
) -> WrapperListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Indicates whether all the items in this adapter are enabled.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter#areAllItemsEnabled()>
pub fn WrapperListAdapter::are_all_items_enabled(
  self : WrapperListAdapter,
) -> Bool {
  self.as_list_adapter().are_all_items_enabled()
}

///|
/// Returns true if the item at the specified position is not a separator.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter#isEnabled(int)>
pub fn WrapperListAdapter::is_enabled(
  self : WrapperListAdapter,
  position : Int32,
) -> Bool {
  self.as_list_adapter().is_enabled(position)
}

///|
/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] WrapperListAdapter::register_data_set_observer(
  self : WrapperListAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

///|
/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] WrapperListAdapter::unregister_data_set_observer(
  self : WrapperListAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

///|
/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn WrapperListAdapter::count(self : WrapperListAdapter) -> Int32 {
  self.as_adapter().count()
}

///|
/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn WrapperListAdapter::get_item(
  self : WrapperListAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  self.as_adapter().get_item(position)
}

///|
/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn WrapperListAdapter::get_item_id(
  self : WrapperListAdapter,
  position : Int32,
) -> Int64 {
  self.as_adapter().get_item_id(position)
}

///|
/// Indicates whether the item ids are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#hasStableIds()>
pub fn WrapperListAdapter::has_stable_ids(self : WrapperListAdapter) -> Bool {
  self.as_adapter().has_stable_ids()
}

///|
/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] WrapperListAdapter::get_view(
  self : WrapperListAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_adapter().get_view(position, convert_view, parent)
}

///|
/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn WrapperListAdapter::get_item_view_type(
  self : WrapperListAdapter,
  position : Int32,
) -> Int32 {
  self.as_adapter().get_item_view_type(position)
}

///|
/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn WrapperListAdapter::view_type_count(self : WrapperListAdapter) -> Int32 {
  self.as_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn WrapperListAdapter::is_empty(self : WrapperListAdapter) -> Bool {
  self.as_adapter().is_empty()
}

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn WrapperListAdapter::autofill_options(
  self : WrapperListAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

///|
/// Proxy implementing `android.widget.WrapperListAdapter`.
pub fn WrapperListAdapter::implement(
  wrapped_adapter? : () -> ListAdapter? raise?,
  are_all_items_enabled? : () -> Bool raise?,
  is_enabled? : (Int32) -> Bool raise?,
  register_data_set_observer? : (@AndroidDatabase.DataSetObserver?) -> Unit raise?,
  unregister_data_set_observer? : (@AndroidDatabase.DataSetObserver?) -> Unit raise?,
  count? : () -> Int32 raise?,
  get_item? : (Int32) -> @JavaLang.Object? raise?,
  get_item_id? : (Int32) -> Int64 raise?,
  has_stable_ids? : () -> Bool raise?,
  get_view? : (Int32, @AndroidView.View?, @AndroidView.ViewGroup?) -> @AndroidView.View? raise?,
  get_item_view_type? : (Int32) -> Int32 raise?,
  view_type_count? : () -> Int32 raise?,
  is_empty? : () -> Bool raise?,
) -> WrapperListAdapter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/WrapperListAdapter"],
    (__sig, __args) => {
      if __sig == "getWrappedAdapter()Landroid/widget/ListAdapter;" {
        match wrapped_adapter {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "areAllItemsEnabled()Z" {
        match are_all_items_enabled {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "isEnabled(I)Z" && __args.length() >= 1 {
        match is_enabled {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig ==
        "registerDataSetObserver(Landroid/database/DataSetObserver;)V" &&
        __args.length() >= 1 {
        match register_data_set_observer {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidDatabase.DataSetObserver? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidDatabase.DataSetObserver::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "unregisterDataSetObserver(Landroid/database/DataSetObserver;)V" &&
        __args.length() >= 1 {
        match unregister_data_set_observer {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidDatabase.DataSetObserver? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidDatabase.DataSetObserver::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "getCount()I" {
        match count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getItem(I)Ljava/lang/Object;" && __args.length() >= 1 {
        match get_item {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig == "getItemId(I)J" && __args.length() >= 1 {
        match get_item_id {
          None => Some(@JniRuntime.box_long(0L))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_long(__cb(__a0)))
          }
        }
      } else if __sig == "hasStableIds()Z" {
        match has_stable_ids {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig ==
        "getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;" &&
        __args.length() >= 3 {
        match get_view {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : @AndroidView.View? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a2 : @AndroidView.ViewGroup? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
            }
            match __cb(__a0, __a1, __a2) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig == "getItemViewType(I)I" && __args.length() >= 1 {
        match get_item_view_type {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else if __sig == "getViewTypeCount()I" {
        match view_type_count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "isEmpty()Z" {
        match is_empty {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  WrapperListAdapter::from_jobject(__proxy)
}
