.class public Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;
.super Ljava/lang/Object;
.source "PLDraftBox.java"


# instance fields
.field private mDraftBox:Lcom/qiniu/droid/shortvideo/u/c;


# direct methods
.method private constructor <init>(Lcom/qiniu/droid/shortvideo/u/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;->mDraftBox:Lcom/qiniu/droid/shortvideo/u/c;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;
    .locals 1

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;

    invoke-static {p0}, Lcom/qiniu/droid/shortvideo/u/c;->a(Landroid/content/Context;)Lcom/qiniu/droid/shortvideo/u/c;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;-><init>(Lcom/qiniu/droid/shortvideo/u/c;)V

    return-object v0
.end method


# virtual methods
.method public getAllDrafts()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLDraft;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;->mDraftBox:Lcom/qiniu/droid/shortvideo/u/c;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/c;->a()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qiniu/droid/shortvideo/u/b;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLDraft;

    invoke-direct {v3, v2}, Lcom/qiniu/pili/droid/shortvideo/PLDraft;-><init>(Lcom/qiniu/droid/shortvideo/u/b;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getDraftByTag(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLDraft;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;->mDraftBox:Lcom/qiniu/droid/shortvideo/u/c;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/u/c;->a(Ljava/lang/String;)Lcom/qiniu/droid/shortvideo/u/b;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLDraft;

    invoke-direct {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLDraft;-><init>(Lcom/qiniu/droid/shortvideo/u/b;)V

    move-object p1, v0

    :goto_0
    return-object p1
.end method

.method public removeAllDrafts(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;->mDraftBox:Lcom/qiniu/droid/shortvideo/u/c;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/u/c;->a(Z)V

    return-void
.end method

.method public removeDraftByTag(Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLDraftBox;->mDraftBox:Lcom/qiniu/droid/shortvideo/u/c;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/u/c;->a(Ljava/lang/String;Z)V

    return-void
.end method
