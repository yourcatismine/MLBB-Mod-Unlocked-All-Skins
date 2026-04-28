.class public Lcom/bytedance/android/bytehook/ByteHook$a;
.super Ljava/lang/Object;
.source "ByteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/bytehook/ByteHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/bytedance/android/bytehook/a;

.field private b:I

.field private c:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDebug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/android/bytehook/ByteHook$a;->c:Z

    return v0
.end method

.method public getLibLoader()Lcom/bytedance/android/bytehook/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/android/bytehook/ByteHook$a;->a:Lcom/bytedance/android/bytehook/a;

    return-object v0
.end method

.method public getMode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/android/bytehook/ByteHook$a;->b:I

    return v0
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/android/bytehook/ByteHook$a;->c:Z

    return-void
.end method

.method public setLibLoader(Lcom/bytedance/android/bytehook/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/bytehook/ByteHook$a;->a:Lcom/bytedance/android/bytehook/a;

    return-void
.end method

.method public setMode(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/android/bytehook/ByteHook$a;->b:I

    return-void
.end method
