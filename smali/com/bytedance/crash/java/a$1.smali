.class Lcom/bytedance/crash/java/a$1;
.super Lcom/bytedance/crash/util/h$a;
.source "CrashCatchDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/java/a;->a(Ljava/io/File;ZLjava/lang/Throwable;Ljava/lang/String;Ljava/lang/Thread;Z)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:Z

.field final synthetic b:Lcom/bytedance/crash/java/a;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/java/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/java/a$1;->b:Lcom/bytedance/crash/java/a;

    invoke-direct {p0}, Lcom/bytedance/crash/util/h$a;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldDigest(Ljava/lang/String;)Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/java/a$1;->a:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "android.os.Looper.loop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-boolean v1, p0, Lcom/bytedance/crash/java/a$1;->a:Z

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/crash/java/a$1;->a:Z

    xor-int/2addr p1, v1

    return p1
.end method
