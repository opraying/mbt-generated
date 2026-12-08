///|
/// `Package` objects contain version information about the implementation and specification of a Java package.
/// Docs: <https://developer.android.com/reference/java/lang/Package>
/// java: java.lang.Package
pub struct Package(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Package with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Package with fn from_jobject(obj) {
  Package(obj)
}

///|
pub impl @JniRuntime.JavaObject for Package with fn static_class_name() {
  Some(b"java/lang/Package")
}

///|
pub impl Eq for Package with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Package with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Package with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Package with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Package with Eq::{equal, not_equal}

///|
pub extend Package with Hash::{hash_combine, hash}

///|
pub extend Package with Show::{output, to_string}

///|
pub impl @debug.Debug for Package with fn to_repr(self) {
  @debug.Repr::opaque_("Package", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Package with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackage {
  fn as_package(Self) -> Package
}

///|
pub impl IsPackage for Package with fn as_package(self) {
  self
}

///|
pub extend Package with IsPackage::{as_package}

///|
pub impl IsObject for Package with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Package with IsObject::{as_object}

///|
pub impl @JavaLangReflect.IsAnnotatedElement for Package with fn as_annotated_element(
  self,
) {
  @JavaLangReflect.AnnotatedElement::from_jobject(self.0)
}

///|
pub extend Package with @JavaLangReflect.IsAnnotatedElement::{
  as_annotated_element,
}

///|
let m_package__annotations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getAnnotations", b"()[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Package#getAnnotations()>
pub fn Package::annotations(
  self : Package,
) -> @JniRuntime.JObjectArray[@JavaLangAnnotation.Annotation]? {
  let value = m_package__annotations.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package__declared_annotations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getDeclaredAnnotations", b"()[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Package#getDeclaredAnnotations()>
pub fn Package::declared_annotations(
  self : Package,
) -> @JniRuntime.JObjectArray[@JavaLangAnnotation.Annotation]? {
  let value = m_package__declared_annotations.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package__get_annotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getAnnotation", b"(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)TA;
/// Docs: <https://developer.android.com/reference/java/lang/Package#getAnnotation(java.lang.Class)>
pub fn[A : @JniRuntime.JavaObject] Package::get_annotation(
  self : Package,
  annotation_class : Class[A],
) -> A? {
  let value = m_package__get_annotation.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
let m_package__get_annotations_by_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getAnnotationsByType", b"(Ljava/lang/Class;)[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)[TA;
/// Docs: <https://developer.android.com/reference/java/lang/Package#getAnnotationsByType(java.lang.Class)>
pub fn[A] Package::get_annotations_by_type(
  self : Package,
  annotation_class : Class[A],
) -> @JniRuntime.JObjectArray[A]? {
  let value = m_package__get_annotations_by_type.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package__get_declared_annotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getDeclaredAnnotation", b"(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)TA;
/// Docs: <https://developer.android.com/reference/java/lang/Package#getDeclaredAnnotation(java.lang.Class)>
pub fn[A : @JniRuntime.JavaObject] Package::get_declared_annotation(
  self : Package,
  annotation_class : Class[A],
) -> A? {
  let value = m_package__get_declared_annotation.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
let m_package__get_declared_annotations_by_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getDeclaredAnnotationsByType", b"(Ljava/lang/Class;)[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)[TA;
/// Docs: <https://developer.android.com/reference/java/lang/Package#getDeclaredAnnotationsByType(java.lang.Class)>
pub fn[A] Package::get_declared_annotations_by_type(
  self : Package,
  annotation_class : Class[A],
) -> @JniRuntime.JObjectArray[A]? {
  let value = m_package__get_declared_annotations_by_type.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getPackage", b"(Ljava/lang/String;)Ljava/lang/Package;",
  true,
)

///|
/// Find a package by name in the callers `ClassLoader` instance.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getPackage(java.lang.String)>
pub fn Package::get_package(name : String) -> Package? {
  let args = m_package__get_package.borrow_args(1)
  args.set_string(0, name)
  let value = m_package__get_package.invoke_static_obj(args)
  args.drop_locals()
  m_package__get_package.release_args()
  match value {
    None => None
    Some(obj) => Some(Package::from_jobject(obj))
  }
}

///|
let m_package__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"hashCode", b"()I", false,
)

///|
/// Return the hash code computed from the package name.
/// Docs: <https://developer.android.com/reference/java/lang/Package#hashCode()>
pub fn Package::hash_code(self : Package) -> Int32 {
  let value = m_package__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_package__implementation_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getImplementationTitle", b"()Ljava/lang/String;", false,
)

///|
/// Return the title of this package.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getImplementationTitle()>
pub fn Package::implementation_title(self : Package) -> String? {
  let value = m_package__implementation_title.invoke_string_0(self.0)
  value
}

///|
let m_package__implementation_vendor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getImplementationVendor", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the organization, vendor or company that provided this implementation.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getImplementationVendor()>
pub fn Package::implementation_vendor(self : Package) -> String? {
  let value = m_package__implementation_vendor.invoke_string_0(self.0)
  value
}

///|
let m_package__implementation_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getImplementationVersion", b"()Ljava/lang/String;", false,
)

///|
/// Return the version of this implementation.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getImplementationVersion()>
pub fn Package::implementation_version(self : Package) -> String? {
  let value = m_package__implementation_version.invoke_string_0(self.0)
  value
}

///|
let m_package__is_annotation_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"isAnnotationPresent", b"(Ljava/lang/Class;)Z", false,
)

///|
/// signature: (Ljava/lang/Class<+Ljava/lang/annotation/Annotation;>;)Z
/// Docs: <https://developer.android.com/reference/java/lang/Package#isAnnotationPresent(java.lang.Class)>
pub fn[T : IsClass] Package::is_annotation_present(
  self : Package,
  annotation_class : T,
) -> Bool {
  let value = m_package__is_annotation_present.invoke_bool_obj(
    self.0,
    annotation_class.as_class().as_jobject(),
  )
  value
}

///|
let m_package__is_compatible_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"isCompatibleWith", b"(Ljava/lang/String;)Z", false,
)

///|
/// Compare this package's specification version with a desired version.
/// Docs: <https://developer.android.com/reference/java/lang/Package#isCompatibleWith(java.lang.String)>
pub fn Package::is_compatible_with(self : Package, desired : String) -> Bool {
  let args = m_package__is_compatible_with.borrow_args(1)
  args.set_string(0, desired)
  let value = m_package__is_compatible_with.invoke_bool(self.0, args)
  args.drop_locals()
  m_package__is_compatible_with.release_args()
  value
}

///|
let m_package__is_sealed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"isSealed", b"()Z", false,
)

///|
/// Returns true if this package is sealed.
/// Docs: <https://developer.android.com/reference/java/lang/Package#isSealed()>
pub fn Package::is_sealed(self : Package) -> Bool {
  let value = m_package__is_sealed.invoke_bool_0(self.0)
  value
}

///|
let m_package__is_sealed_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"isSealed", b"(Ljava/net/URL;)Z", false,
)

///|
/// Returns true if this package is sealed with respect to the specified code source url.
/// Docs: <https://developer.android.com/reference/java/lang/Package#isSealed(java.net.URL)>
pub fn Package::is_sealed_url(
  self : Package,
  url : @JniRuntime.JObject,
) -> Bool {
  let value = m_package__is_sealed_url.invoke_bool_obj(self.0, url.as_jobject())
  value
}

///|
let m_package__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Return the name of this package.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getName()>
pub fn Package::name(self : Package) -> String? {
  let value = m_package__name.invoke_string_0(self.0)
  value
}

///|
let m_package__packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getPackages", b"()[Ljava/lang/Package;", true,
)

///|
/// Get all the packages currently known for the caller's `ClassLoader` instance.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getPackages()>
pub fn Package::packages() -> @JniRuntime.JObjectArray[Package]? {
  let value = m_package__packages.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package__specification_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getSpecificationTitle", b"()Ljava/lang/String;", false,
)

///|
/// Return the title of the specification that this package implements.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getSpecificationTitle()>
pub fn Package::specification_title(self : Package) -> String? {
  let value = m_package__specification_title.invoke_string_0(self.0)
  value
}

///|
let m_package__specification_vendor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getSpecificationVendor", b"()Ljava/lang/String;", false,
)

///|
/// Return the name of the organization, vendor, or company that owns and maintains the specification of the classes that implement this package.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getSpecificationVendor()>
pub fn Package::specification_vendor(self : Package) -> String? {
  let value = m_package__specification_vendor.invoke_string_0(self.0)
  value
}

///|
let m_package__specification_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"getSpecificationVersion", b"()Ljava/lang/String;", false,
)

///|
/// Returns the version number of the specification that this package implements.
/// Docs: <https://developer.android.com/reference/java/lang/Package#getSpecificationVersion()>
pub fn Package::specification_version(self : Package) -> String? {
  let value = m_package__specification_version.invoke_string_0(self.0)
  value
}

///|
let m_package__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Package", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the string representation of this Package.
/// Docs: <https://developer.android.com/reference/java/lang/Package#toString()>
pub fn Package::to_string_(self : Package) -> String? {
  let value = m_package__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Package::cast(obj : T) -> Package? {
  @JniRuntime.cast(obj.as_jobject())
}
