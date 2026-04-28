.class public Lcom/android/support/Menu$EditTextNum;
.super Ljava/lang/Object;
.source "Menu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x21
    name = "EditTextNum"
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu;

.field private val:I


# direct methods
.method public constructor <init>(Lcom/android/support/Menu;)V
    .locals 5

    .prologue
    .line 1364
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/android/support/Menu$EditTextNum;->this$0:Lcom/android/support/Menu;

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$EditTextNum;)Lcom/android/support/Menu;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$EditTextNum;->this$0:Lcom/android/support/Menu;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public getNum()I
    .locals 3

    .prologue
    .line 1363
    move-object v0, p0

    move-object v2, v0

    iget v2, v2, Lcom/android/support/Menu$EditTextNum;->val:I

    move v0, v2

    return v0
.end method

.method public setNum(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .prologue
    .line 1359
    move-object v0, p0

    move v1, p1

    move-object v3, v0

    move v4, v1

    iput v4, v3, Lcom/android/support/Menu$EditTextNum;->val:I

    return-void
.end method
