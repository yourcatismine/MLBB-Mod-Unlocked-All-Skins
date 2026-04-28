.class Lcom/moba/unityplugin/SDKImageHelper$3$1;
.super Ljava/lang/Object;
.source "SDKImageHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKImageHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/SDKImageHelper$3;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SDKImageHelper$3;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SDKImageHelper$3$1;->this$0:Lcom/moba/unityplugin/SDKImageHelper$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/SDKImageHelper$3$1;->this$0:Lcom/moba/unityplugin/SDKImageHelper$3;

    iget v0, v0, Lcom/moba/unityplugin/SDKImageHelper$3;->val$requestCode:I

    iget-object v1, p0, Lcom/moba/unityplugin/SDKImageHelper$3$1;->this$0:Lcom/moba/unityplugin/SDKImageHelper$3;

    iget v1, v1, Lcom/moba/unityplugin/SDKImageHelper$3;->val$resultCode:I

    iget-object v2, p0, Lcom/moba/unityplugin/SDKImageHelper$3$1;->this$0:Lcom/moba/unityplugin/SDKImageHelper$3;

    iget-object v2, v2, Lcom/moba/unityplugin/SDKImageHelper$3;->val$data:Landroid/content/Intent;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/SDKImageHelper;->postOnActivityResult(IILandroid/content/Intent;)V

    return-void
.end method
