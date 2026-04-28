.class public Lcom/ss/android/deviceregister/k$a;
.super Ljava/lang/Object;
.source "IAdIdConfig.java"

# interfaces
.implements Lcom/ss/android/deviceregister/k;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/deviceregister/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enablePrefetchAdId()Z
    .locals 1

    invoke-static {}, Lcom/ss/android/deviceregister/utils/e;->isMeizu()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getAdIdWaitTime()J
    .locals 2

    const-wide/16 v0, 0x64

    return-wide v0
.end method
