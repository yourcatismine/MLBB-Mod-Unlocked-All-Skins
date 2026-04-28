.class Lcom/bytedance/crash/java/d$1;
.super Ljava/lang/Object;
.source "JavaCrash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/java/d;->a(JLjava/lang/Thread;Ljava/lang/Throwable;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Ljava/io/File;

.field final synthetic c:Ljava/io/File;

.field final synthetic d:Ljava/util/concurrent/CountDownLatch;

.field final synthetic e:Lcom/bytedance/crash/java/d;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/java/d;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/java/d$1;->e:Lcom/bytedance/crash/java/d;

    iput-object p2, p0, Lcom/bytedance/crash/java/d$1;->a:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/bytedance/crash/java/d$1;->b:Ljava/io/File;

    iput-object p4, p0, Lcom/bytedance/crash/java/d$1;->c:Ljava/io/File;

    iput-object p5, p0, Lcom/bytedance/crash/java/d$1;->d:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/crash/java/d$1;->e:Lcom/bytedance/crash/java/d;

    invoke-static {v0}, Lcom/bytedance/crash/java/d;->a(Lcom/bytedance/crash/java/d;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_0
    invoke-virtual {v0}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/java/d$1;->e:Lcom/bytedance/crash/java/d;

    invoke-static {v1}, Lcom/bytedance/crash/java/d;->a(Lcom/bytedance/crash/java/d;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getLaunchUploadUrl()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v1

    :goto_1
    iget-object v2, p0, Lcom/bytedance/crash/java/d$1;->a:Lorg/json/JSONObject;

    const-string v3, "header"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/crash/java/d$1;->a:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/io/File;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/bytedance/crash/java/d$1;->b:Ljava/io/File;

    aput-object v5, v3, v4

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/io/File;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/crash/java/d$1;->c:Ljava/io/File;

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_2
    iget-object v0, p0, Lcom/bytedance/crash/java/d$1;->d:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
