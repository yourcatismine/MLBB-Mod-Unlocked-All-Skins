.class Lgsdk/impl/crash/isolate/a$4;
.super Ljava/lang/Object;
.source "AppLogInitHelper.java"

# interfaces
.implements Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgsdk/impl/crash/isolate/a;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEncryptSwitch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getEventV3Switch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getRecoverySwitch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
