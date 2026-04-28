.class public Lcom/bytedance/crash/util/m$b;
.super Ljava/lang/Object;
.source "FileUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/util/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public mExtractDir:Z

.field public mFileOrDir:Ljava/io/File;

.field public mFileOrDirs:[Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/util/m$b;->mFileOrDirs:[Ljava/io/File;

    iput-object p1, p0, Lcom/bytedance/crash/util/m$b;->mFileOrDir:Ljava/io/File;

    iput-boolean p2, p0, Lcom/bytedance/crash/util/m$b;->mExtractDir:Z

    return-void
.end method

.method public constructor <init>([Ljava/io/File;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/util/m$b;->mFileOrDir:Ljava/io/File;

    iput-object p1, p0, Lcom/bytedance/crash/util/m$b;->mFileOrDirs:[Ljava/io/File;

    iput-boolean p2, p0, Lcom/bytedance/crash/util/m$b;->mExtractDir:Z

    return-void
.end method
