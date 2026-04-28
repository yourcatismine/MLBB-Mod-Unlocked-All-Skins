.class public final Lcom/bytedance/apm/block/j;
.super Ljava/lang/Object;
.source "NpthApmBlockApi.java"


# static fields
.field private static a:Ljava/lang/Runnable;

.field private static b:Ljava/lang/Runnable;

.field private static c:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/block/j;->a:Ljava/lang/Runnable;

    return-void
.end method

.method static b(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/block/j;->b:Ljava/lang/Runnable;

    return-void
.end method

.method static c(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/block/j;->c:Ljava/lang/Runnable;

    return-void
.end method

.method public static notifyANR()V
    .locals 0

    return-void
.end method

.method public static notifySigQuit()V
    .locals 0

    return-void
.end method

.method public static notifySigQuitEnd()V
    .locals 0

    return-void
.end method
