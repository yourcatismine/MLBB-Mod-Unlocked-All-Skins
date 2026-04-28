.class final Lcom/ss/android/common/active/a$1;
.super Lcom/ss/android/ugc/quota/a;
.source "ActiveUser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/active/a;->b(Landroid/content/Context;[Ljava/lang/String;ZZ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/active/a$1;->a:Z

    invoke-direct {p0}, Lcom/ss/android/ugc/quota/a;-><init>()V

    return-void
.end method


# virtual methods
.method public markAsNewUser()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/active/a$1;->a:Z

    return v0
.end method

.method public triggerType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
