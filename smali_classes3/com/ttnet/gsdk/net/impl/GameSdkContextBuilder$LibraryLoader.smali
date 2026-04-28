.class public abstract Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;
.super Ljava/lang/Object;
.source "GameSdkContextBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "LibraryLoader"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract loadLibrary(Ljava/lang/String;)V
.end method
