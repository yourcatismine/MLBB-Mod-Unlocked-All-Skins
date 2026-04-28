.class Lcom/qiniu/pili/droid/shortvideo/core/j$a;
.super Ljava/lang/Object;
.source "ShortAudioRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/core/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/j;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJ)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/j;)Lcom/qiniu/pili/droid/shortvideo/encode/a;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Ljava/nio/ByteBuffer;IJ)Z

    return-void
.end method
