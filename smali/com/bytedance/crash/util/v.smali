.class public final Lcom/bytedance/crash/util/v;
.super Ljava/lang/Object;
.source "LogcatUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/util/v$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/crash/util/v$a;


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

.method public static dumpLogcat(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/v;->a:Lcom/bytedance/crash/util/v$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/v$a;->a(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setLogcatImpl(Lcom/bytedance/crash/util/v$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/util/v;->a:Lcom/bytedance/crash/util/v$a;

    return-void
.end method
