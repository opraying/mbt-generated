///|
/// Extended `Adapter` that is the bridge between a `android.widget.Spinner` and its data.
/// Docs: <https://developer.android.com/reference/android/widget/SpinnerAdapter>
/// java: android.widget.SpinnerAdapter
pub struct SpinnerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpinnerAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpinnerAdapter with fn from_jobject(obj) {
  SpinnerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpinnerAdapter with fn static_class_name() {
  Some(b"android/widget/SpinnerAdapter")
}

///|
pub impl Eq for SpinnerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpinnerAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpinnerAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpinnerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpinnerAdapter with Eq::{equal, not_equal}

///|
pub extend SpinnerAdapter with Hash::{hash_combine, hash}

///|
pub extend SpinnerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for SpinnerAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpinnerAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpinnerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpinnerAdapter {
  fn as_spinner_adapter(Self) -> SpinnerAdapter
}

///|
pub impl IsSpinnerAdapter for SpinnerAdapter with fn as_spinner_adapter(self) {
  self
}

///|
pub extend SpinnerAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl IsAdapter for SpinnerAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend SpinnerAdapter with IsAdapter::{as_adapter}

///|
pub impl @JavaLang.IsObject for SpinnerAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpinnerAdapter with @JavaLang.IsObject::{as_object}

///|
let m_spinner_adapter__get_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SpinnerAdapter", b"getDropDownView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Gets a `android.view.View` that displays in the drop down popup the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/SpinnerAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] SpinnerAdapter::get_drop_down_view(
  self : SpinnerAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_spinner_adapter__get_drop_down_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_spinner_adapter__get_drop_down_view.invoke_obj(self.0, args)
  m_spinner_adapter__get_drop_down_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpinnerAdapter::cast(
  obj : T,
) -> SpinnerAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SpinnerAdapter::register_data_set_observer(
  self : SpinnerAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

///|
/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SpinnerAdapter::unregister_data_set_observer(
  self : SpinnerAdapter,
  observer : T,
) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

///|
/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn SpinnerAdapter::count(self : SpinnerAdapter) -> Int32 {
  self.as_adapter().count()
}

///|
/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn SpinnerAdapter::get_item(
  self : SpinnerAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  self.as_adapter().get_item(position)
}

///|
/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn SpinnerAdapter::get_item_id(
  self : SpinnerAdapter,
  position : Int32,
) -> Int64 {
  self.as_adapter().get_item_id(position)
}

///|
/// Indicates whether the item ids are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#hasStableIds()>
pub fn SpinnerAdapter::has_stable_ids(self : SpinnerAdapter) -> Bool {
  self.as_adapter().has_stable_ids()
}

///|
/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] SpinnerAdapter::get_view(
  self : SpinnerAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_adapter().get_view(position, convert_view, parent)
}

///|
/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn SpinnerAdapter::get_item_view_type(
  self : SpinnerAdapter,
  position : Int32,
) -> Int32 {
  self.as_adapter().get_item_view_type(position)
}

///|
/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn SpinnerAdapter::view_type_count(self : SpinnerAdapter) -> Int32 {
  self.as_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn SpinnerAdapter::is_empty(self : SpinnerAdapter) -> Bool {
  self.as_adapter().is_empty()
}

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn SpinnerAdapter::autofill_options(
  self : SpinnerAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

///|
/// Proxy implementing `android.widget.SpinnerAdapter`.
pub fn SpinnerAdapter::implement(
  get_drop_down_view? : (Int32, @AndroidView.View?, @AndroidView.ViewGroup?) -> @AndroidView.View? raise?,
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
) -> SpinnerAdapter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/widget/SpinnerAdapter"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;" &&
      __args.length() >= 3 {
      match get_drop_down_view {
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
  })
  SpinnerAdapter::from_jobject(__proxy)
}
