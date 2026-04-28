.class final Lcom/ss/android/common/active/a$2;
.super Ljava/lang/Object;
.source "ActiveUser.java"

# interfaces
.implements Lcom/ss/android/common/active/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/active/a;->requestActive(Landroid/content/Context;[Ljava/lang/String;ZZ)V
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
.method public onResult(Z)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/ss/android/common/active/a;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/ss/android/common/active/a;->a(Z)Z

    :cond_0
    return-void
.end method
