.class Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;
.super Landroid/os/Handler;
.source "SevenZipManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/sevenzip/SevenZipManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HandlerCallback"
.end annotation


# static fields
.field public static final EXTRACT_MSG_FAILED:I = 0x3

.field public static final EXTRACT_MSG_PROGRESS:I = 0x2

.field public static final EXTRACT_MSG_SET_TOTAL_FILE_COUNT:I = 0x1

.field public static final EXTRACT_MSG_START:I = 0x0

.field public static final EXTRACT_MSG_SUCCEED:I = 0x4


# instance fields
.field private mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

.field final synthetic this$0:Lcom/moba/sevenzip/SevenZipManager;


# direct methods
.method public constructor <init>(Lcom/moba/sevenzip/SevenZipManager;Landroid/os/Looper;Lcom/moba/sevenzip/ISevenZipTaskCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->this$0:Lcom/moba/sevenzip/SevenZipManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    :try_start_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/moba/sevenzip/SevenZipTask;

    iget v1, p1, Landroid/os/Message;->what:I

    if-nez v1, :cond_0

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-interface {p1, v0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskStart(Lcom/moba/sevenzip/SevenZipTask;)V

    goto :goto_0

    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-interface {p1, v0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskSetTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)V

    goto :goto_0

    :cond_1
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-interface {p1, v0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskSetProgress(Lcom/moba/sevenzip/SevenZipTask;)V

    goto :goto_0

    :cond_2
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-interface {p1, v0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    goto :goto_0

    :cond_3
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    if-ne p1, v1, :cond_4

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-interface {p1, v0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskSucceeded(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HandlerCallback, handleMessage, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SevenZipManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method
