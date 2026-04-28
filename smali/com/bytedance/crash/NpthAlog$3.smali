.class final Lcom/bytedance/crash/NpthAlog$3;
.super Ljava/lang/Object;
.source "NpthAlog.java"

# interfaces
.implements Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthAlog;->a()V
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
.method public isInited()Z
    .locals 1

    invoke-static {}, Lcom/ss/android/agilelogger/a;->isInitSuccess()Z

    move-result v0

    return v0
.end method
