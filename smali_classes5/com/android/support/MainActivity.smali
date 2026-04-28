.class public Lcom/android/support/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 31
    move-object v0, p0

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    const-string v4, "com.idragoncheats.studiopro"

    invoke-static {v3, v4}, Lcom/idragoncheats/studiopro/adrt/ADRTLogCatReader;->onContext(Landroid/content/Context;Ljava/lang/String;)V

    .line 21
    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    move-object v3, v0

    invoke-static {v3}, Lcom/android/support/Main;->StartWithoutPermission(Landroid/content/Context;)V

    .line 25
    move-object v3, v0

    const/high16 v4, 0x7f040000

    invoke-virtual {v3, v4}, Lcom/android/support/MainActivity;->setContentView(I)V

    return-void
.end method
