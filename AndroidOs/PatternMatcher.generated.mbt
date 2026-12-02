/// A simple pattern matcher, which is safe to use on untrusted data: it does not provide full reg-exp support, only simple globbing that can not be used maliciously.
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher>
/// java: android.os.PatternMatcher
pub struct PatternMatcher(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PatternMatcher with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PatternMatcher with from_jobject(obj) {
  PatternMatcher(obj)
}

pub impl @JniRuntime.JavaObject for PatternMatcher with static_class_name() {
  Some(b"android/os/PatternMatcher")
}

pub impl Eq for PatternMatcher with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PatternMatcher with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PatternMatcher with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PatternMatcher with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PatternMatcher with Eq::{equal, not_equal}

pub extend PatternMatcher with Hash::{hash_combine, hash}

pub extend PatternMatcher with Show::{output, to_string}

pub impl @debug.Debug for PatternMatcher with to_repr(self) {
  @debug.Repr::opaque_("PatternMatcher", @debug.Repr::literal(self.0.to_string()))
}

pub extend PatternMatcher with @debug.Debug::{to_repr}

pub(open) trait IsPatternMatcher {
  as_pattern_matcher(Self) -> PatternMatcher
}

pub impl IsPatternMatcher for PatternMatcher with as_pattern_matcher(self) {
  self
}

pub extend PatternMatcher with IsPatternMatcher::{as_pattern_matcher}

pub impl IsParcelable for PatternMatcher with as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

pub extend PatternMatcher with IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for PatternMatcher with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PatternMatcher with @JavaLang.IsObject::{as_object}

let f_pattern_matcher__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/os/PatternMatcher", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/PatternMatcher;>;
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#CREATOR>
pub fn PatternMatcher::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_pattern_matcher__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PATTERN_ADVANCED_GLOB>
pub const PatternMatcher_PATTERN_ADVANCED_GLOB : Int = 3

/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PATTERN_LITERAL>
pub const PatternMatcher_PATTERN_LITERAL : Int = 0

/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PATTERN_PREFIX>
pub const PatternMatcher_PATTERN_PREFIX : Int = 1

/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PATTERN_SIMPLE_GLOB>
pub const PatternMatcher_PATTERN_SIMPLE_GLOB : Int = 2

/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PATTERN_SUFFIX>
pub const PatternMatcher_PATTERN_SUFFIX : Int = 4

let m_pattern_matcher__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#describeContents()>
pub fn PatternMatcher::describe_contents(self : PatternMatcher) -> Int {
  let value = m_pattern_matcher__describe_contents.invoke_i32_0(self.0)
  value
}

let m_pattern_matcher__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"getType", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#getType()>
pub fn PatternMatcher::get_type(self : PatternMatcher) -> Int {
  let value = m_pattern_matcher__get_type.invoke_i32_0(self.0)
  value
}

let m_pattern_matcher__match_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"match", b"(Ljava/lang/String;)Z", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#match(java.lang.String)>
pub fn PatternMatcher::match_(self : PatternMatcher, str : String) -> Bool {
  let args = m_pattern_matcher__match_.borrow_args(1)
  args.set_string(0, str)
  let value = m_pattern_matcher__match_.invoke_bool(self.0, args)
  args.drop_locals()
  m_pattern_matcher__match_.release_args()
  value
}

let m_pattern_matcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"<init>", b"(Landroid/os/Parcel;)V", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PatternMatcher(android.os.Parcel)>
pub fn[T : IsParcel] PatternMatcher::new(src : T) -> PatternMatcher {
  let made = m_pattern_matcher__new.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => PatternMatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PatternMatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_pattern_matcher__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"<init>", b"(Ljava/lang/String;I)V", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#PatternMatcher(java.lang.String,%20int)>
pub fn PatternMatcher::new_string_int(pattern : String, type_ : Int) -> PatternMatcher {
  let args = m_pattern_matcher__new_string_int.borrow_args(2)
  args.set_string(0, pattern)
  args.set_i32(1, type_)
  let made = m_pattern_matcher__new_string_int.invoke_new(args)
  args.drop_locals()
  m_pattern_matcher__new_string_int.release_args()
  match made {
    Some(obj) => PatternMatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PatternMatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_pattern_matcher__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"getPath", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#getPath()>
pub fn PatternMatcher::path(self : PatternMatcher) -> String? {
  let value = m_pattern_matcher__path.invoke_string_0(self.0)
  value
}

let m_pattern_matcher__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#toString()>
pub fn PatternMatcher::to_string_(self : PatternMatcher) -> String? {
  let value = m_pattern_matcher__to_string_.invoke_string_0(self.0)
  value
}

let m_pattern_matcher__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PatternMatcher", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/os/PatternMatcher#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] PatternMatcher::write_to_parcel(self : PatternMatcher, dest : T, flags : Int) -> Unit {
  let args = m_pattern_matcher__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_pattern_matcher__write_to_parcel.invoke_void(self.0, args)
  m_pattern_matcher__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] PatternMatcher::cast(obj : T) -> PatternMatcher? {
  @JniRuntime.cast(obj.as_jobject())
}

