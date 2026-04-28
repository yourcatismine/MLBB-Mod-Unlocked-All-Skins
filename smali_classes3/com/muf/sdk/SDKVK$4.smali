.class Lcom/muf/sdk/SDKVK$4;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Lcom/vk/api/sdk/VKApiCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/SDKVK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/vk/api/sdk/VKApiCallback<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/SDKVK;


# direct methods
.method constructor <init>(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$4;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fail(Ljava/lang/Exception;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$4;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$11(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/Integer;)V
    .locals 0

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$4;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$12(Lcom/muf/sdk/SDKVK;)V

    return-void
.end method

.method public bridge synthetic success(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/muf/sdk/SDKVK$4;->success(Ljava/lang/Integer;)V

    return-void
.end method
