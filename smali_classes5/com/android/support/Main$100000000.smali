.class public Lcom/android/support/Main$100000000;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "100000000"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/support/Main$100000000;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    iget-object v0, p0, Lcom/android/support/Main$100000000;->context:Landroid/content/Context;

    const/4 v1, 0x1

    const-string v2, "Skin"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    check-cast v5, Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/android/support/Preferences;->Changes(Landroid/content/Context;ILjava/lang/String;IZLjava/lang/String;)V

    return-void
.end method
