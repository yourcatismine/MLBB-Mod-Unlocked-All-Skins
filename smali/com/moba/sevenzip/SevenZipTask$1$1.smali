.class Lcom/moba/sevenzip/SevenZipTask$1$1;
.super Ljava/util/TimerTask;
.source "SevenZipTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/sevenzip/SevenZipTask$1;->onError(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/sevenzip/SevenZipTask$1;


# direct methods
.method constructor <init>(Lcom/moba/sevenzip/SevenZipTask$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1$1;->this$1:Lcom/moba/sevenzip/SevenZipTask$1;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1$1;->this$1:Lcom/moba/sevenzip/SevenZipTask$1;

    iget-object v0, v0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$mextract(Lcom/moba/sevenzip/SevenZipTask;)V

    return-void
.end method
