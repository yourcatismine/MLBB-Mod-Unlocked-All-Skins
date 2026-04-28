.class public Lcom/benchmark/tools/BXNativeLibsLoader$LibraryReferenceNode;
.super Ljava/lang/Object;
.source "BXNativeLibsLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/benchmark/tools/BXNativeLibsLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LibraryReferenceNode"
.end annotation


# instance fields
.field public volatile isLoaded:Z

.field public strLibName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/benchmark/tools/BXNativeLibsLoader$LibraryReferenceNode;->isLoaded:Z

    iput-object p1, p0, Lcom/benchmark/tools/BXNativeLibsLoader$LibraryReferenceNode;->strLibName:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/benchmark/tools/BXNativeLibsLoader$LibraryReferenceNode;->isLoaded:Z

    return-void
.end method
