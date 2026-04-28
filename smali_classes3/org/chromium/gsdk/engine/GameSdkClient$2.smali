.class final Lorg/chromium/gsdk/engine/GameSdkClient$2;
.super Ljava/lang/Object;
.source "GameSdkClient.java"

# interfaces
.implements Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/chromium/gsdk/engine/GameSdkClient;->tryCreateGameSdkContext(Z)V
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
.method public sendAppMonitorEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->sendAppMonitorEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
