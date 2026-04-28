.class public Lcom/bytedance/apm/k;
.super Ljava/lang/Object;
.source "LooperMonitorApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/k$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/apm/k$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Lcom/bytedance/apm/k$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/k;->a:Lcom/bytedance/apm/k$a;

    return-void
.end method

.method public static getLooperMonitorImpl()Lcom/bytedance/apm/k$a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/k;->a:Lcom/bytedance/apm/k$a;

    return-object v0
.end method
