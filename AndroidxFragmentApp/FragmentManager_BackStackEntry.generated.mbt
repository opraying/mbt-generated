///|
/// Representation of an entry on the fragment back stack, as created with `FragmentTransaction#addToBackStack(String)` FragmentTransaction.addToBackStack()}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry>
/// java: androidx.fragment.app.FragmentManager$BackStackEntry
pub struct FragmentManager_BackStackEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentManager_BackStackEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentManager_BackStackEntry with fn from_jobject(
  obj,
) {
  FragmentManager_BackStackEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentManager_BackStackEntry with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentManager$BackStackEntry")
}

///|
pub impl Eq for FragmentManager_BackStackEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentManager_BackStackEntry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentManager_BackStackEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentManager_BackStackEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentManager_BackStackEntry with Eq::{equal, not_equal}

///|
pub extend FragmentManager_BackStackEntry with Hash::{hash_combine, hash}

///|
pub extend FragmentManager_BackStackEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentManager_BackStackEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentManager_BackStackEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentManager_BackStackEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentManager_BackStackEntry {
  fn as_fragment_manager_back_stack_entry(Self) -> FragmentManager_BackStackEntry
}

///|
pub impl IsFragmentManager_BackStackEntry for FragmentManager_BackStackEntry with fn as_fragment_manager_back_stack_entry(
  self,
) {
  self
}

///|
pub extend FragmentManager_BackStackEntry with IsFragmentManager_BackStackEntry::{
  as_fragment_manager_back_stack_entry,
}

///|
pub impl @JavaLang.IsObject for FragmentManager_BackStackEntry with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentManager_BackStackEntry with @JavaLang.IsObject::{as_object}

///|
let m_fragment_manager_back_stack_entry__bread_crumb_short_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$BackStackEntry", b"getBreadCrumbShortTitle",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Return the short bread crumb title for the entry, or null if it does not have one.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry#getBreadCrumbShortTitle()>
pub fn FragmentManager_BackStackEntry::bread_crumb_short_title(
  self : FragmentManager_BackStackEntry,
) -> @JavaLang.CharSequence? {
  let value = m_fragment_manager_back_stack_entry__bread_crumb_short_title.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_fragment_manager_back_stack_entry__bread_crumb_short_title_res : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$BackStackEntry", b"getBreadCrumbShortTitleRes",
  b"()I", false,
)

///|
/// Return the short bread crumb title resource identifier for the entry, or 0 if it does not have one.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry#getBreadCrumbShortTitleRes()>
pub fn FragmentManager_BackStackEntry::bread_crumb_short_title_res(
  self : FragmentManager_BackStackEntry,
) -> Int32 {
  let value = m_fragment_manager_back_stack_entry__bread_crumb_short_title_res.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_fragment_manager_back_stack_entry__bread_crumb_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$BackStackEntry", b"getBreadCrumbTitle",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Return the full bread crumb title for the entry, or null if it does not have one.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry#getBreadCrumbTitle()>
pub fn FragmentManager_BackStackEntry::bread_crumb_title(
  self : FragmentManager_BackStackEntry,
) -> @JavaLang.CharSequence? {
  let value = m_fragment_manager_back_stack_entry__bread_crumb_title.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_fragment_manager_back_stack_entry__bread_crumb_title_res : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$BackStackEntry", b"getBreadCrumbTitleRes",
  b"()I", false,
)

///|
/// Return the full bread crumb title resource identifier for the entry, or 0 if it does not have one.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry#getBreadCrumbTitleRes()>
pub fn FragmentManager_BackStackEntry::bread_crumb_title_res(
  self : FragmentManager_BackStackEntry,
) -> Int32 {
  let value = m_fragment_manager_back_stack_entry__bread_crumb_title_res.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_fragment_manager_back_stack_entry__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$BackStackEntry", b"getId", b"()I", false,
)

///|
/// Return the unique identifier for the entry.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry#getId()>
pub fn FragmentManager_BackStackEntry::id(
  self : FragmentManager_BackStackEntry,
) -> Int32 {
  let value = m_fragment_manager_back_stack_entry__id.invoke_i32_0(self.0)
  value
}

///|
let m_fragment_manager_back_stack_entry__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManager$BackStackEntry", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the name that was supplied to `FragmentTransaction#addToBackStack(String)` FragmentTransaction.addToBackStack(String)} when creating this entry.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManager.BackStackEntry#getName()>
pub fn FragmentManager_BackStackEntry::name(
  self : FragmentManager_BackStackEntry,
) -> String? {
  let value = m_fragment_manager_back_stack_entry__name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentManager_BackStackEntry::cast(
  obj : T,
) -> FragmentManager_BackStackEntry? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.fragment.app.FragmentManager$BackStackEntry`.
pub fn FragmentManager_BackStackEntry::implement(
  id? : () -> Int32 raise?,
  name? : () -> String? raise?,
  bread_crumb_title_res? : () -> Int32 raise?,
  bread_crumb_short_title_res? : () -> Int32 raise?,
  bread_crumb_title? : () -> @JavaLang.CharSequence? raise?,
  bread_crumb_short_title? : () -> @JavaLang.CharSequence? raise?,
) -> FragmentManager_BackStackEntry raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/fragment/app/FragmentManager$BackStackEntry"],
    (__sig, _args) => {
      if __sig == "getId()I" {
        match id {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getName()Ljava/lang/String;" {
        match name {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__s) => @JniRuntime.jstring(__s)
            }
        }
      } else if __sig == "getBreadCrumbTitleRes()I" {
        match bread_crumb_title_res {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getBreadCrumbShortTitleRes()I" {
        match bread_crumb_short_title_res {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getBreadCrumbTitle()Ljava/lang/CharSequence;" {
        match bread_crumb_title {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "getBreadCrumbShortTitle()Ljava/lang/CharSequence;" {
        match bread_crumb_short_title {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  FragmentManager_BackStackEntry::from_jobject(__proxy)
}
