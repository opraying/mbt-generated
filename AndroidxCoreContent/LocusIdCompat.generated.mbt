///|
/// An identifier for an unique state (locus) in the application.
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat>
/// java: androidx.core.content.LocusIdCompat
pub struct LocusIdCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocusIdCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocusIdCompat with fn from_jobject(obj) {
  LocusIdCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocusIdCompat with fn static_class_name() {
  Some(b"androidx/core/content/LocusIdCompat")
}

///|
pub impl Eq for LocusIdCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocusIdCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocusIdCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocusIdCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocusIdCompat with Eq::{equal, not_equal}

///|
pub extend LocusIdCompat with Hash::{hash_combine, hash}

///|
pub extend LocusIdCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for LocusIdCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocusIdCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocusIdCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocusIdCompat {
  fn as_locus_id_compat(Self) -> LocusIdCompat
}

///|
pub impl IsLocusIdCompat for LocusIdCompat with fn as_locus_id_compat(self) {
  self
}

///|
pub extend LocusIdCompat with IsLocusIdCompat::{as_locus_id_compat}

///|
pub impl @JavaLang.IsObject for LocusIdCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocusIdCompat with @JavaLang.IsObject::{as_object}

///|
let m_locus_id_compat__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocusIdCompat::equals(
  self : LocusIdCompat,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_locus_id_compat__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_locus_id_compat__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#hashCode()>
pub fn LocusIdCompat::hash_code(self : LocusIdCompat) -> Int32 {
  let value = m_locus_id_compat__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_locus_id_compat__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Gets the canonical `id` associated with the locus.
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#getId()>
pub fn LocusIdCompat::id(self : LocusIdCompat) -> String {
  let value = m_locus_id_compat__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locus_id_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Construct a new LocusIdCompat with the specified id.
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#LocusIdCompat(java.lang.String)>
pub fn LocusIdCompat::new(id : String) -> LocusIdCompat {
  let args = m_locus_id_compat__new.borrow_args(1)
  args.set_string(0, id)
  let made = m_locus_id_compat__new.invoke_new(args)
  args.drop_locals()
  m_locus_id_compat__new.release_args()
  match made {
    Some(obj) => LocusIdCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocusIdCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locus_id_compat__to_locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"toLocusId", b"()Landroid/content/LocusId;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#toLocusId()>
pub fn LocusIdCompat::to_locus_id(
  self : LocusIdCompat,
) -> @AndroidContent.LocusId {
  let value = m_locus_id_compat__to_locus_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.LocusId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.LocusId::from_jobject(obj)
  }
}

///|
let m_locus_id_compat__to_locus_id_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"toLocusIdCompat", b"(Landroid/content/LocusId;)Landroidx/core/content/LocusIdCompat;",
  true,
)

///|
/// Returns an instance of LocusIdCompat from given `LocusId`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#toLocusIdCompat(android.content.LocusId)>
pub fn[T : @AndroidContent.IsLocusId] LocusIdCompat::to_locus_id_compat(
  locus_id : T,
) -> LocusIdCompat {
  let value = m_locus_id_compat__to_locus_id_compat.invoke_static_obj_obj(
    locus_id.as_locus_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocusIdCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocusIdCompat::from_jobject(obj)
  }
}

///|
let m_locus_id_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/LocusIdCompat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/LocusIdCompat#toString()>
pub fn LocusIdCompat::to_string_(self : LocusIdCompat) -> String {
  let value = m_locus_id_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocusIdCompat::cast(
  obj : T,
) -> LocusIdCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
