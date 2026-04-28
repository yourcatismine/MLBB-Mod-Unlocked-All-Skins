.class public Lcom/ss/android/common/util/c$a;
.super Ljava/lang/Object;
.source "TeaLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/util/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static isSwitchOn:Z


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

.method public static d(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/util/c$a;->isSwitchOn:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static i(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/util/c$a;->isSwitchOn:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/util/c$a;->isSwitchOn:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
