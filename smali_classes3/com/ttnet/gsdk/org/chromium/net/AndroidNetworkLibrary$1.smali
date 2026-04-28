.class Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "AndroidNetworkLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary;->alwayUpCellular()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cm:Landroid/net/ConnectivityManager;


# direct methods
.method constructor <init>(Landroid/net/ConnectivityManager;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$1;->val$cm:Landroid/net/ConnectivityManager;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$1;->val$cm:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;->get()Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;->onCellularAlwaysUp(Z)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;->get()Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;->onCellularAlwaysUp(Z)V

    :goto_0
    return-void
.end method
