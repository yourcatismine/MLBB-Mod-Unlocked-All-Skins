.class Lcom/bytedance/crash/nativecrash/g$b;
.super Lcom/bytedance/crash/nativecrash/g$e;
.source "NativeFileParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/nativecrash/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/nativecrash/g$e;-><init>(Ljava/io/File;)V

    const-string p1, "VmSize:"

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/g$b;->d:Ljava/lang/String;

    const-string p1, "\\s+"

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/g$b;->e:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/bytedance/crash/nativecrash/g$b;->f:I

    return-void
.end method
