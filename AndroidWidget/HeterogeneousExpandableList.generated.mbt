///|
/// Additional methods that when implemented make an `ExpandableListAdapter` take advantage of the `Adapter` view type mechanism.
/// Docs: <https://developer.android.com/reference/android/widget/HeterogeneousExpandableList>
/// java: android.widget.HeterogeneousExpandableList
pub struct HeterogeneousExpandableList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HeterogeneousExpandableList with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HeterogeneousExpandableList with fn from_jobject(
  obj,
) {
  HeterogeneousExpandableList(obj)
}

///|
pub impl @JniRuntime.JavaObject for HeterogeneousExpandableList with fn static_class_name() {
  Some(b"android/widget/HeterogeneousExpandableList")
}

///|
pub impl Eq for HeterogeneousExpandableList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HeterogeneousExpandableList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HeterogeneousExpandableList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HeterogeneousExpandableList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HeterogeneousExpandableList with Eq::{equal, not_equal}

///|
pub extend HeterogeneousExpandableList with Hash::{hash_combine, hash}

///|
pub extend HeterogeneousExpandableList with Show::{output, to_string}

///|
pub impl @debug.Debug for HeterogeneousExpandableList with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HeterogeneousExpandableList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HeterogeneousExpandableList with @debug.Debug::{to_repr}

///|
pub(open) trait IsHeterogeneousExpandableList {
  fn as_heterogeneous_expandable_list(Self) -> HeterogeneousExpandableList
}

///|
pub impl IsHeterogeneousExpandableList for HeterogeneousExpandableList with fn as_heterogeneous_expandable_list(
  self,
) {
  self
}

///|
pub extend HeterogeneousExpandableList with IsHeterogeneousExpandableList::{
  as_heterogeneous_expandable_list,
}

///|
pub impl @JavaLang.IsObject for HeterogeneousExpandableList with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HeterogeneousExpandableList with @JavaLang.IsObject::{as_object}

///|
let m_heterogeneous_expandable_list__child_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeterogeneousExpandableList", b"getChildTypeCount", b"()I", false,
)

///|
/// Returns the number of types of child Views that will be created by `android.widget.ExpandableListAdapter#getChildView(int, int, boolean, View, ViewGroup)` .
/// Docs: <https://developer.android.com/reference/android/widget/HeterogeneousExpandableList#getChildTypeCount()>
pub fn HeterogeneousExpandableList::child_type_count(
  self : HeterogeneousExpandableList,
) -> Int32 {
  let value = m_heterogeneous_expandable_list__child_type_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_heterogeneous_expandable_list__get_child_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeterogeneousExpandableList", b"getChildType", b"(II)I", false,
)

///|
/// Get the type of child View that will be created by `android.widget.ExpandableListAdapter#getChildView(int, int, boolean, View, ViewGroup)` for the specified child item.
/// Docs: <https://developer.android.com/reference/android/widget/HeterogeneousExpandableList#getChildType(int,%20int)>
pub fn HeterogeneousExpandableList::get_child_type(
  self : HeterogeneousExpandableList,
  group_position : Int32,
  child_position : Int32,
) -> Int32 {
  let value = m_heterogeneous_expandable_list__get_child_type.invoke_i32_i32_i32(
    self.0,
    group_position,
    child_position,
  )
  value
}

///|
let m_heterogeneous_expandable_list__get_group_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeterogeneousExpandableList", b"getGroupType", b"(I)I", false,
)

///|
/// Get the type of group View that will be created by `android.widget.ExpandableListAdapter#getGroupView(int, boolean, View, ViewGroup)` .
/// Docs: <https://developer.android.com/reference/android/widget/HeterogeneousExpandableList#getGroupType(int)>
pub fn HeterogeneousExpandableList::get_group_type(
  self : HeterogeneousExpandableList,
  group_position : Int32,
) -> Int32 {
  let value = m_heterogeneous_expandable_list__get_group_type.invoke_i32_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_heterogeneous_expandable_list__group_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeterogeneousExpandableList", b"getGroupTypeCount", b"()I", false,
)

///|
/// Returns the number of types of group Views that will be created by `android.widget.ExpandableListAdapter#getGroupView(int, boolean, View, ViewGroup)` .
/// Docs: <https://developer.android.com/reference/android/widget/HeterogeneousExpandableList#getGroupTypeCount()>
pub fn HeterogeneousExpandableList::group_type_count(
  self : HeterogeneousExpandableList,
) -> Int32 {
  let value = m_heterogeneous_expandable_list__group_type_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HeterogeneousExpandableList::cast(
  obj : T,
) -> HeterogeneousExpandableList? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.HeterogeneousExpandableList`.
pub fn HeterogeneousExpandableList::implement(
  get_group_type? : (Int32) -> Int32 raise?,
  get_child_type? : (Int32, Int32) -> Int32 raise?,
  group_type_count? : () -> Int32 raise?,
  child_type_count? : () -> Int32 raise?,
) -> HeterogeneousExpandableList raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/HeterogeneousExpandableList"],
    (__sig, __args) => {
      if __sig == "getGroupType(I)I" && __args.length() >= 1 {
        match get_group_type {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else if __sig == "getChildType(II)I" && __args.length() >= 2 {
        match get_child_type {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            Some(@JniRuntime.box_int(__cb(__a0, __a1)))
          }
        }
      } else if __sig == "getGroupTypeCount()I" {
        match group_type_count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getChildTypeCount()I" {
        match child_type_count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else {
        None
      }
    },
  )
  HeterogeneousExpandableList::from_jobject(__proxy)
}
