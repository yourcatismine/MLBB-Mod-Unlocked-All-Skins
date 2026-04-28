.class public abstract Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;
.super Ljava/lang/Object;
.source "GameSdkAppInfoProvider.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getAppInfo()Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;
.end method
