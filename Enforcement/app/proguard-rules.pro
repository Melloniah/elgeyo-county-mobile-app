# Ultra-aggressive ProGuard rules for maximum Kotlin app protection
# Warning: This may cause compatibility issues with some libraries
# Test thoroughly after implementation

# Maximum optimization passes
-optimizationpasses 50
-optimizations !code/simplification/arithmetic,!code/simplification/cast,!field/*,!class/merging/*,!code/allocation/variable
-dontusemixedcaseclassnames
-dontskipnonpubliclibraryclasses
-dontskipnonpubliclibraryclassmembers
-verbose

# Ultra-aggressive class name and package obfuscation
-repackageclasses ''
-allowaccessmodification
-mergeinterfacesaggressively
-overloadaggressively
-flattenpackagehierarchy ''

# Enhanced class name obfuscation - ensure ALL classes are renamed
-keepattributes InnerClasses,Signature,Exceptions,EnclosingMethod
-renamesourcefileattribute SourceFile
-obfuscationdictionary dictionary.txt
-classobfuscationdictionary dictionary.txt
-packageobfuscationdictionary dictionary.txt

# Force aggressive class renaming for ALL classes
-useuniqueclassmembernames
-adaptclassstrings
-adaptresourcefilenames
-adaptresourcefilecontents

# Keep only the absolute minimum entry points
-keep public class com.aw.forcement.MainActivity { *; }
-keep public class com.aw.forcement.Login { *; }
-keep public class com.aw.forcement.YourApplication { *; }

# Keep Android components but ensure their internals are renamed
-keep public class * extends android.app.Activity {
    public <init>();
}
-keep public class * extends android.app.Application {
    public <init>();
    public void attachBaseContext(android.content.Context);
}
-keep public class * extends android.app.Service {
    public <init>();
}
-keep public class * extends android.content.BroadcastReceiver {
    public <init>();
}
-keep public class * extends android.content.ContentProvider {
    public <init>();
}
-keep public class * extends android.view.View {
    public <init>(android.content.Context);
    public <init>(android.content.Context, android.util.AttributeSet);
}
-keep public class * extends androidx.fragment.app.Fragment {
    public <init>();
}

# Specifically protect sensitive classes but ensure they are renamed
-keep,allowobfuscation,allowoptimization class com.aw.forcement.api.** { *; }
-keep,allowobfuscation,allowoptimization class com.aw.forcement.security.** { *; }
-keep,allowobfuscation,allowoptimization class com.aw.forcement.data.models.** { *; }

# Aggressively obfuscate all class members not explicitly kept
-keepclassmembers,allowobfuscation,allowoptimization class * {
    <fields>;
    <methods>;
}

# Keep AndroidX and Material libraries but ensure maximum class renaming
-keep,includedescriptorclasses,allowobfuscation,allowoptimization class androidx.** { *; }
-keep,includedescriptorclasses,allowobfuscation,allowoptimization interface androidx.** { *; }
-keep,includedescriptorclasses,allowobfuscation,allowoptimization class com.google.android.material.** { *; }
-dontwarn androidx.**
-dontwarn com.google.android.material.**

# Minimal app update functionality preservation with class renaming
-keep,includedescriptorclasses,allowobfuscation,allowoptimization class com.google.android.play.core.** { *; }

# Keep annotation-related classes but ensure they are renamed
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes InnerClasses
-keepattributes EnclosingMethod
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute Q

# Native method protection with class renaming
-keepclasseswithmembernames,includedescriptorclasses,allowobfuscation,allowoptimization class * {
    native <methods>;
}

# Keep constructors but ensure classes are renamed
-keepclassmembers,allowobfuscation,allowoptimization public class * {
    public <init>(android.content.Context);
    public <init>(android.content.Context, android.util.AttributeSet);
    public <init>(android.content.Context, android.util.AttributeSet, int);
}

# R class aggressive obfuscation and renaming
-keep,allowobfuscation,allowoptimization class **.R
-keep,allowobfuscation,allowoptimization class **.R$* {
    <fields>;
}

# Serialization protection with class renaming
-keepnames,allowobfuscation,allowoptimization class * implements java.io.Serializable
-keepclassmembers,allowobfuscation,allowoptimization class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    !static !transient <fields>;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# Enum protection with maximum class renaming
-keepclassmembers,allowobfuscation,allowoptimization enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Parcelable protection with maximum class renaming
-keepclassmembers,allowobfuscation,allowoptimization class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator CREATOR;
}

# Kotlin specific protection with aggressive class renaming
-keep,allowobfuscation,allowoptimization class kotlin.** { *; }
-keep,allowobfuscation,allowoptimization class kotlin.Metadata { *; }
-keepclassmembers,allowobfuscation,allowoptimization class **$WhenMappings {
    <fields>;
}
-keepclassmembers,allowobfuscation,allowoptimization class kotlin.Metadata {
    public <methods>;
}
-assumenosideeffects class kotlin.jvm.internal.Intrinsics {
    static void checkParameterIsNotNull(java.lang.Object, java.lang.String);
    static void checkNotNullParameter(java.lang.Object, java.lang.String);
    static void checkNotNullExpressionValue(java.lang.Object, java.lang.String);
    static void checkReturnedValueIsNotNull(java.lang.Object, java.lang.String);
    static void checkReturnedValueIsNotNull(java.lang.Object, java.lang.String, java.lang.String);
}

# Remove all Kotlin assertions in release
-assumenosideeffects class kotlin.jvm.internal.Intrinsics {
    static void checkExpressionValueIsNotNull(java.lang.Object, java.lang.String);
    static void checkFieldIsNotNull(java.lang.Object, java.lang.String);
    static void checkFieldIsNotNull(java.lang.Object, java.lang.String, java.lang.String);
    static void checkNotNull(java.lang.Object);
    static void checkNotNull(java.lang.Object, java.lang.String);
    static void checkNotNullParameter(java.lang.Object, java.lang.String);
    static void checkParameterIsNotNull(java.lang.Object, java.lang.String);
    static void checkReturnedValueIsNotNull(java.lang.Object, java.lang.String);
    static void checkReturnedValueIsNotNull(java.lang.Object, java.lang.String, java.lang.String);
    static void throwUninitializedPropertyAccessException(java.lang.String);
}

# Gson usage with aggressive class renaming
-keepattributes Signature
-keepattributes *Annotation*
-keep,allowobfuscation,allowoptimization class com.google.gson.** { *; }
-keep,allowobfuscation,allowoptimization class * implements com.google.gson.TypeAdapterFactory
-keep,allowobfuscation,allowoptimization class * implements com.google.gson.JsonSerializer
-keep,allowobfuscation,allowoptimization class * implements com.google.gson.JsonDeserializer
-keepclassmembers,allowobfuscation,allowoptimization class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

# Other libraries with minimal protection but ensuring class renaming
-dontwarn com.github.kittinunf.fuel.**
-keep,allowobfuscation,allowoptimization class com.github.kittinunf.fuel.** { *; }
-keep,allowobfuscation,allowoptimization class com.github.mazenrashed.** { *; }
-keep,allowobfuscation,allowoptimization class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
-keep,allowobfuscation,allowoptimization class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Security libraries minimal protection with class renaming
-keep,allowobfuscation,allowoptimization class com.scottyab.rootbeer.** { *; }
-keep,allowobfuscation,allowoptimization class androidx.security.crypto.** { *; }

# Explicitly ensure ALL internal class names are obfuscated
-keeppackagenames doNotKeepThePackageNames
-dontpreverify

# Force aggressive renaming of all classes/packages
-repackageclasses ''
-flattenpackagehierarchy ''

# Remove all logging completely
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
    public static *** wtf(...);
    public static *** println(...);
}

# Remove all system output
-assumenosideeffects class java.io.PrintStream {
    public *** println(...);
    public *** print(...);
}

# Remove all Timber logging
-assumenosideeffects class timber.log.Timber {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
    public static *** plant(...);
}

# Remove all Kotlin standard library debugging
-assumenosideeffects class kotlin.io.ConsoleKt {
    public static void println(...);
    public static void print(...);
}

# Coroutines debugging removal
-assumenosideeffects class kotlinx.coroutines.DebugKt {
    public static *** getASSERTIONS_ENABLED(...);
    public static *** getDebugCoroutineInfo(...);
    public static *** getDEBUG_PROPERTY_NAME(...);
}

# Additional aggressive class name obfuscation
-obfuscationdictionary dictionary.txt
-classobfuscationdictionary dictionary.txt
-packageobfuscationdictionary dictionary.txt