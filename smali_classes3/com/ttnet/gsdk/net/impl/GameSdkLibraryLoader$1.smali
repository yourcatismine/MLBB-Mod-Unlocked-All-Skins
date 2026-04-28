.class Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader$1;
.super Ljava/lang/Object;
.source "GameSdkLibraryLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->ensureInitialized(Landroid/content/Context;Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->ensureInitializedOnInitThread()V

    return-void
.end method
