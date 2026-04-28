.class public final Lcom/bytedance/crash/Constants$EventType;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EventType"
.end annotation


# static fields
.field public static COLLECT_ALOG:Ljava/lang/String; = "collect_alog"

.field public static CRASH_CALLBACK:Ljava/lang/String; = "crash_callback"

.field public static CRASH_END:Ljava/lang/String; = "crash_end"

.field public static CRASH_MID:Ljava/lang/String; = "crash_mid"

.field public static CRASH_ORIGIN:Ljava/lang/String; = "crash_origin"

.field public static CRASH_START:Ljava/lang/String; = "crash_start"

.field public static LOG_END:Ljava/lang/String; = "log_end"

.field public static LOG_EXCEPTION:Ljava/lang/String; = "log_err"

.field public static LOG_START:Ljava/lang/String; = "log_start"

.field public static LOG_STEP:Ljava/lang/String; = "log_step_"

.field public static MARK_ALOG:Ljava/lang/String; = "mark_alog"

.field public static UPLOAD_ALOG:Ljava/lang/String; = "upload_alog"

.field public static UPLOAD_END:Ljava/lang/String; = "upload_end"

.field public static UPLOAD_START:Ljava/lang/String; = "upload_start"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
