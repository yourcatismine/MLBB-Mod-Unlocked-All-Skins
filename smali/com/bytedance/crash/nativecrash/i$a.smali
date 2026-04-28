.class public Lcom/bytedance/crash/nativecrash/i$a;
.super Ljava/lang/Object;
.source "TerminateMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/nativecrash/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/nativecrash/i$a$a;
    }
.end annotation


# instance fields
.field a:J

.field b:Ljava/lang/String;

.field c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/crash/nativecrash/i$a$a;",
            ">;"
        }
    .end annotation
.end field

.field d:J

.field e:J

.field f:J

.field g:Ljava/lang/String;

.field h:Ljava/lang/String;

.field i:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/io/File;J)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/i$a;->b:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->c:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/i$a;->h:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/crash/nativecrash/i$a;->a:J

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/i$a;->i:Ljava/io/File;

    invoke-static {p2}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object p2

    const/4 p3, 0x0

    const/4 p4, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p4, v1, :cond_5

    invoke-virtual {p2, p4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x4

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    new-instance v2, Lcom/bytedance/crash/nativecrash/i$a$a;

    invoke-direct {v2, v0}, Lcom/bytedance/crash/nativecrash/i$a$a;-><init>(Lcom/bytedance/crash/nativecrash/i$1;)V

    iget-object v3, p0, Lcom/bytedance/crash/nativecrash/i$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    aget-object v3, v1, p3

    const-wide/16 v4, -0x1

    invoke-static {v3, v4, v5}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->a:J

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-static {v3, v4, v5}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->b:J

    const/4 v3, 0x2

    aget-object v3, v1, v3

    invoke-static {v3, v4, v5}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->c:J

    const/4 v3, 0x3

    aget-object v1, v1, v3

    iput-object v1, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->d:Ljava/lang/String;

    if-eqz p4, :cond_2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    iput-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->b:Ljava/lang/String;

    :cond_3
    iget-wide v3, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->a:J

    iput-wide v3, p0, Lcom/bytedance/crash/nativecrash/i$a;->d:J

    iget-wide v3, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->b:J

    iput-wide v3, p0, Lcom/bytedance/crash/nativecrash/i$a;->e:J

    iget-wide v3, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->c:J

    iput-wide v3, p0, Lcom/bytedance/crash/nativecrash/i$a;->f:J

    iget-object v1, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->d:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->g:Ljava/lang/String;

    :cond_4
    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_5
    if-eqz p1, :cond_9

    new-instance p2, Ljava/io/File;

    const-string p3, "hasJavaCrash"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "java"

    iput-object p2, p0, Lcom/bytedance/crash/nativecrash/i$a;->h:Ljava/lang/String;

    :cond_6
    new-instance p2, Ljava/io/File;

    const-string p3, "hasNativeCrash"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_8

    iget-object p2, p0, Lcom/bytedance/crash/nativecrash/i$a;->h:Ljava/lang/String;

    const-string p3, "native"

    if-nez p2, :cond_7

    goto :goto_2

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/bytedance/crash/nativecrash/i$a;->h:Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_2
    iput-object p3, p0, Lcom/bytedance/crash/nativecrash/i$a;->h:Ljava/lang/String;

    :cond_8
    new-instance p2, Ljava/io/File;

    const-string p3, "hashAnrCrash"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "anr"

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/i$a;->h:Ljava/lang/String;

    :cond_9
    return-void
.end method
