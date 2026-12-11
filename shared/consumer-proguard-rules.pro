#
# SPDX-FileCopyrightText: 2026 NewPipe e.V. <https://newpipe-ev.de>
# SPDX-License-Identifier: GPL-3.0-or-later
#

# Proguard rules for Android platform: https://developer.android.com/build/shrink-code

# Keep Kotlinx Serialization generated serializers & companions in :shared (net.newpipe.app.**)
-keep,includedescriptorclasses class net.newpipe.app.**$$serializer { *; }
-keepclassmembers class net.newpipe.app.** {
    *** Companion;
}
-keepclasseswithmembers class net.newpipe.app.** {
    kotlinx.serialization.KSerializer serializer(...);
}

# Keep platform host bridge implementations & Context constructors if reflection fallback is used
-keep class * implements net.newpipe.app.platform.BackupRestoreHost {
    public <init>(android.content.Context);
}
-keep class * implements net.newpipe.app.platform.ContentHost {
    public <init>(android.content.Context);
}
-keep class * implements net.newpipe.app.platform.DownloadStorageHost {
    public <init>(android.content.Context);
}
-keep class * implements net.newpipe.app.platform.NotificationHost {
    public <init>(android.content.Context);
}
-keep class * implements net.newpipe.app.platform.DebugActions {
    public <init>(android.content.Context);
}
-keep class * implements net.newpipe.app.platform.HistoryActions {
    public <init>(android.content.Context);
}
-keep class * implements net.newpipe.app.platform.UpdateActions {
    public <init>(android.content.Context);
}
