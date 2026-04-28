.class public Lcom/ss/android/agilelogger/a$b;
.super Ljava/lang/Object;
.source "ALog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/agilelogger/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Lcom/bytedance/android/alog/Alog;


# direct methods
.method constructor <init>(Lcom/bytedance/android/alog/Alog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    return-void
.end method


# virtual methods
.method public asyncFlush()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->asyncFlush()V

    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    invoke-static {v0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x6

    invoke-static {v0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getFiles(JJ)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/bytedance/android/alog/Alog;->getLogs(JJ)[Ljava/io/File;

    move-result-object p1

    array-length p2, p1

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_0

    aget-object p4, p1, p3

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public getFilesOfAllProcesses(JJ)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    const/4 v2, 0x0

    move-wide v3, p1

    move-wide v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/bytedance/android/alog/Alog;->getLogs(Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p1

    array-length p2, p1

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_0

    aget-object p4, p1, p3

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public getNativeRef()J
    .locals 2

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->getNativeRef()J

    move-result-wide v0

    return-wide v0
.end method

.method public i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x4

    invoke-static {v0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public syncFlush()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->syncFlush()V

    return-void
.end method

.method public timedSyncFlush(I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0, p1}, Lcom/bytedance/android/alog/Alog;->timedSyncFlush(I)V

    return-void
.end method

.method public v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    invoke-static {v0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->v(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x5

    invoke-static {v0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$b;->a:Lcom/bytedance/android/alog/Alog;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
