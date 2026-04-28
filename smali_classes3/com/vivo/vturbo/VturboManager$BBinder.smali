.class Lcom/vivo/vturbo/VturboManager$BBinder;
.super Landroid/os/Binder;
.source "VturboManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/vturbo/VturboManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vivo/vturbo/VturboManager;


# direct methods
.method private constructor <init>(Lcom/vivo/vturbo/VturboManager;)V
    .locals 0

    iput-object p1, p0, Lcom/vivo/vturbo/VturboManager$BBinder;->this$0:Lcom/vivo/vturbo/VturboManager;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/vivo/vturbo/VturboManager;Lcom/vivo/vturbo/VturboManager$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/vivo/vturbo/VturboManager$BBinder;-><init>(Lcom/vivo/vturbo/VturboManager;)V

    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    new-instance p4, Landroid/os/Bundle;

    invoke-direct {p4}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p4, p2}, Landroid/os/Bundle;->readFromParcel(Landroid/os/Parcel;)V

    iget-object p2, p0, Lcom/vivo/vturbo/VturboManager$BBinder;->this$0:Lcom/vivo/vturbo/VturboManager;

    iget-object p2, p2, Lcom/vivo/vturbo/VturboManager;->mCallBack:Lcom/vivo/vturbo/CallBack;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/vivo/vturbo/VturboManager$BBinder;->this$0:Lcom/vivo/vturbo/VturboManager;

    iget-object p2, p2, Lcom/vivo/vturbo/VturboManager;->mCallBack:Lcom/vivo/vturbo/CallBack;

    invoke-interface {p2, p1, p4}, Lcom/vivo/vturbo/CallBack;->onCallBack(ILandroid/os/Bundle;)V

    :cond_1
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
