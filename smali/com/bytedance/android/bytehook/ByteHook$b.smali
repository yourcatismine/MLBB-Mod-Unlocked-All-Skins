.class public Lcom/bytedance/android/bytehook/ByteHook$b;
.super Ljava/lang/Object;
.source "ByteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/bytehook/ByteHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Lcom/bytedance/android/bytehook/a;

.field private b:I

.field private c:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->access$000()Lcom/bytedance/android/bytehook/a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->a:Lcom/bytedance/android/bytehook/a;

    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->access$100()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->b:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->c:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/bytedance/android/bytehook/ByteHook$a;
    .locals 2

    new-instance v0, Lcom/bytedance/android/bytehook/ByteHook$a;

    invoke-direct {v0}, Lcom/bytedance/android/bytehook/ByteHook$a;-><init>()V

    iget-object v1, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->a:Lcom/bytedance/android/bytehook/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$a;->setLibLoader(Lcom/bytedance/android/bytehook/a;)V

    iget v1, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->b:I

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$a;->setMode(I)V

    iget-boolean v1, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->c:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$a;->setDebug(Z)V

    return-object v0
.end method

.method public setDebug(Z)Lcom/bytedance/android/bytehook/ByteHook$b;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->c:Z

    return-object p0
.end method

.method public setLibLoader(Lcom/bytedance/android/bytehook/a;)Lcom/bytedance/android/bytehook/ByteHook$b;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->a:Lcom/bytedance/android/bytehook/a;

    return-object p0
.end method

.method public setMode(Lcom/bytedance/android/bytehook/ByteHook$c;)Lcom/bytedance/android/bytehook/ByteHook$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/bytehook/ByteHook$c;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/bytehook/ByteHook$b;->b:I

    return-object p0
.end method
