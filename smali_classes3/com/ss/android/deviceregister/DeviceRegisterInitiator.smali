.class public Lcom/ss/android/deviceregister/DeviceRegisterInitiator;
.super Ljava/lang/Object;
.source "DeviceRegisterInitiator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;ZLcom/ss/android/deviceregister/base/d;ZZZZ)V
    .locals 0

    invoke-static {p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setForbidReportPhoneDetailInfo(Z)V

    invoke-static {p2}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setILogDepend(Lcom/ss/android/deviceregister/base/d;)V

    invoke-static {p3}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAnonymous(Z)V

    invoke-static {p4}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setInitWithActivity(Z)V

    invoke-static {p6}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setIgnoreMigration(Z)V

    invoke-static {p0, p5}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->init(Landroid/content/Context;Z)V

    return-void
.end method
