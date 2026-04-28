.class public final Lcom/bytedance/crash/Constants$EventKey;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EventKey"
.end annotation


# static fields
.field public static final CRASH_SUMMARY:Ljava/lang/String; = "crash_summary"

.field public static final CRASH_TYPE:Ljava/lang/String; = "crash_type"

.field public static final ERROR_INFO:Ljava/lang/String; = "error_info"

.field public static final EVENT:Ljava/lang/String; = "event"

.field public static final EVENT_TIME:Ljava/lang/String; = "event_time"

.field public static final EVENT_TYPE:Ljava/lang/String; = "event_type"

.field public static final STATE:Ljava/lang/String; = "state"

.field public static final UUID:Ljava/lang/String; = "uuid"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
