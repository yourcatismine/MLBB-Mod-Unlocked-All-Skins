.class public Lcom/android/support/Menu$EditTextString;
.super Ljava/lang/Object;
.source "Menu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x21
    name = "EditTextString"
.end annotation


# instance fields
.field private text:Ljava/lang/String;

.field private final this$0:Lcom/android/support/Menu;


# direct methods
.method public constructor <init>(Lcom/android/support/Menu;)V
    .locals 5

    .prologue
    .line 1352
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/android/support/Menu$EditTextString;->this$0:Lcom/android/support/Menu;

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$EditTextString;)Lcom/android/support/Menu;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$EditTextString;->this$0:Lcom/android/support/Menu;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 1351
    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu$EditTextString;->text:Ljava/lang/String;

    move-object v0, v2

    return-object v0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1347
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/android/support/Menu$EditTextString;->text:Ljava/lang/String;

    return-void
.end method
