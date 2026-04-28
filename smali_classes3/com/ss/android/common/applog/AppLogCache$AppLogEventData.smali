.class Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;
.super Ljava/lang/Object;
.source "AppLogCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/AppLogCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AppLogEventData"
.end annotation


# instance fields
.field mCategory:Ljava/lang/String;

.field mExt_json:Lorg/json/JSONObject;

.field mExt_value:J

.field mInstant_only:Z

.field mLabel:Ljava/lang/String;

.field mTag:Ljava/lang/String;

.field mValue:J

.field final synthetic this$0:Lcom/ss/android/common/applog/AppLogCache;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/AppLogCache;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->this$0:Lcom/ss/android/common/applog/AppLogCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mCategory:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mTag:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mLabel:Ljava/lang/String;

    iput-wide p5, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mValue:J

    iput-wide p7, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mExt_value:J

    iput-boolean p9, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mInstant_only:Z

    iput-object p10, p0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mExt_json:Lorg/json/JSONObject;

    return-void
.end method
