.class final Lcom/bytedance/crash/NpthAlog$2;
.super Ljava/lang/Object;
.source "NpthAlog.java"

# interfaces
.implements Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthAlog;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFiles(JLjava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v1, 0x0

    const-wide/16 v2, 0x3e8

    div-long v4, p1, v2

    const-wide/16 p1, 0xe10

    sub-long v2, v4, p1

    move-object v0, p3

    invoke-static/range {v0 .. v5}, Lcom/ss/android/agilelogger/a;->getALogFiles(Ljava/lang/String;Ljava/lang/String;JJ)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
