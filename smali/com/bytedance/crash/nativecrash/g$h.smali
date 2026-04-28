.class Lcom/bytedance/crash/nativecrash/g$h;
.super Lcom/bytedance/crash/nativecrash/g$e;
.source "NativeFileParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/nativecrash/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "h"
.end annotation


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/nativecrash/g$e;-><init>(Ljava/io/File;)V

    const-string p1, "Total Threads Count:"

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/g$h;->d:Ljava/lang/String;

    const-string p1, ":"

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/g$h;->e:Ljava/lang/String;

    const/4 p1, -0x2

    iput p1, p0, Lcom/bytedance/crash/nativecrash/g$h;->f:I

    return-void
.end method
