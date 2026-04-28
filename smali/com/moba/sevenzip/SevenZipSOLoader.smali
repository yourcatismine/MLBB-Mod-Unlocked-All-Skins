.class public Lcom/moba/sevenzip/SevenZipSOLoader;
.super Ljava/lang/Object;
.source "SevenZipSOLoader.java"


# static fields
.field public static final LibName:Ljava/lang/String; = "7zip"

.field private static final TAG:Ljava/lang/String; = "SevenZipSOLoader"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSOFullPath()Ljava/lang/String;
    .locals 1

    const-string v0, "7zip"

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->FindLibrary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
