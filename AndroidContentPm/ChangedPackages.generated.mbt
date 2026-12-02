/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages>
/// java: android.content.pm.ChangedPackages
pub struct ChangedPackages(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ChangedPackages with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ChangedPackages with from_jobject(obj) {
  ChangedPackages(obj)
}

pub impl @JniRuntime.JavaObject for ChangedPackages with static_class_name() {
  Some(b"android/content/pm/ChangedPackages")
}

pub impl Eq for ChangedPackages with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ChangedPackages with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ChangedPackages with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ChangedPackages with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ChangedPackages with Eq::{equal, not_equal}

pub extend ChangedPackages with Hash::{hash_combine, hash}

pub extend ChangedPackages with Show::{output, to_string}

pub impl @debug.Debug for ChangedPackages with to_repr(self) {
  @debug.Repr::opaque_("ChangedPackages", @debug.Repr::literal(self.0.to_string()))
}

pub extend ChangedPackages with @debug.Debug::{to_repr}

pub(open) trait IsChangedPackages {
  as_changed_packages(Self) -> ChangedPackages
}

pub impl IsChangedPackages for ChangedPackages with as_changed_packages(self) {
  self
}

pub extend ChangedPackages with IsChangedPackages::{as_changed_packages}

pub impl @AndroidOs.IsParcelable for ChangedPackages with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend ChangedPackages with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for ChangedPackages with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ChangedPackages with @JavaLang.IsObject::{as_object}

let f_changed_packages__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/content/pm/ChangedPackages", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ChangedPackages;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages#CREATOR>
pub fn ChangedPackages::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_changed_packages__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

let m_changed_packages__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/ChangedPackages", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages#describeContents()>
pub fn ChangedPackages::describe_contents(self : ChangedPackages) -> Int {
  let value = m_changed_packages__describe_contents.invoke_i32_0(self.0)
  value
}

let m_changed_packages__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/ChangedPackages", b"<init>", b"(ILjava/util/List;)V", false)
/// signature: (ILjava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages#ChangedPackages(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] ChangedPackages::new(sequence_number : Int, package_names : T) -> ChangedPackages {
  let args = m_changed_packages__new.borrow_args(2)
  args.set_i32(0, sequence_number)
  let held1 = package_names.as_list().as_jobject()
  args.set_obj(1, held1)
  let made = m_changed_packages__new.invoke_new(args)
  m_changed_packages__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ChangedPackages::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ChangedPackages::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_changed_packages__package_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/ChangedPackages", b"getPackageNames", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages#getPackageNames()>
pub fn ChangedPackages::package_names(self : ChangedPackages) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_changed_packages__package_names.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

let m_changed_packages__sequence_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/ChangedPackages", b"getSequenceNumber", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages#getSequenceNumber()>
pub fn ChangedPackages::sequence_number(self : ChangedPackages) -> Int {
  let value = m_changed_packages__sequence_number.invoke_i32_0(self.0)
  value
}

let m_changed_packages__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/ChangedPackages", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/ChangedPackages#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ChangedPackages::write_to_parcel(self : ChangedPackages, dest : T, flags : Int) -> Unit {
  let args = m_changed_packages__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_changed_packages__write_to_parcel.invoke_void(self.0, args)
  m_changed_packages__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] ChangedPackages::cast(obj : T) -> ChangedPackages? {
  @JniRuntime.cast(obj.as_jobject())
}

