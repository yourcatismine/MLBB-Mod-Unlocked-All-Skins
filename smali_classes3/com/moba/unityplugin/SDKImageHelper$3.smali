.class Lcom/moba/unityplugin/SDKImageHelper$3;
.super Ljava/lang/Object;
.source "SDKImageHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKImageHelper;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$data:Landroid/content/Intent;

.field final synthetic val$requestCode:I

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(IILandroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/moba/unityplugin/SDKImageHelper$3;->val$requestCode:I

    iput p2, p0, Lcom/moba/unityplugin/SDKImageHelper$3;->val$resultCode:I

    iput-object p3, p0, Lcom/moba/unityplugin/SDKImageHelper$3;->val$data:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/SDKImageHelper$3$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SDKImageHelper$3$1;-><init>(Lcom/moba/unityplugin/SDKImageHelper$3;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
