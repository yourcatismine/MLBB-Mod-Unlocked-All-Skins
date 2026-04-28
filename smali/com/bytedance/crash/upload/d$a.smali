.class public Lcom/bytedance/crash/upload/d$a;
.super Ljava/lang/Object;
.source "CrashFileCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:Z

.field d:Ljava/lang/String;

.field e:Z

.field f:Z

.field public mCrashFile:Ljava/io/File;

.field public mCrashType:Lcom/bytedance/crash/CrashType;


# direct methods
.method constructor <init>(Ljava/io/File;JLcom/bytedance/crash/CrashType;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/upload/d$a;->b:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$a;->c:Z

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$a;->e:Z

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$a;->f:Z

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    iput-wide p2, p0, Lcom/bytedance/crash/upload/d$a;->a:J

    iput-object p4, p0, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->d(Ljava/io/File;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/d$a;->f:Z

    return-void
.end method

.method constructor <init>(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/upload/d$a;->a:J

    iput-wide v0, p0, Lcom/bytedance/crash/upload/d$a;->b:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$a;->c:Z

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$a;->e:Z

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$a;->f:Z

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    iput-object p2, p0, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$a;->d:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->d(Ljava/io/File;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/d$a;->f:Z

    return-void
.end method
