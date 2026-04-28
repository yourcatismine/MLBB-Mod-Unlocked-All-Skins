.class Lcom/bytedance/apm6/consumer/slardar/persistent/c$1;
.super Ljava/lang/Object;
.source "PersistentBuffer.java"

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/consumer/slardar/persistent/c;->list()[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/consumer/slardar/persistent/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/consumer/slardar/persistent/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c$1;->a:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".log"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const-string v1, ".txt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-static {p1}, Lcom/bytedance/apm6/util/d;->deleteFile(Ljava/io/File;)V

    return v1
.end method
