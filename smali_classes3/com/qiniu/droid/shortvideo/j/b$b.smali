.class Lcom/qiniu/droid/shortvideo/j/b$b;
.super Ljava/lang/Object;
.source "ImageBufferReader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/b;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/b$b;->a:Lcom/qiniu/droid/shortvideo/j/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b$b;->a:Lcom/qiniu/droid/shortvideo/j/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/b;->a(Lcom/qiniu/droid/shortvideo/j/b;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b$b;->a:Lcom/qiniu/droid/shortvideo/j/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/b;->a(Lcom/qiniu/droid/shortvideo/j/b;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a()V

    :cond_0
    return-void
.end method
