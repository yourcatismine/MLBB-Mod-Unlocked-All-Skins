.class final Lcom/bytedance/crash/NpthApm$3;
.super Ljava/lang/Object;
.source "NpthApm.java"

# interfaces
.implements Lcom/bytedance/apm/npth/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthApm;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public startMonitor()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthApi;->startMonitor()V

    return-void
.end method
