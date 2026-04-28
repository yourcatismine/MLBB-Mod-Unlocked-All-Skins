.class public Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;
.super Ljava/lang/Object;
.source "PLTransitionMaker.java"


# instance fields
.field private mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-direct {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/s;-><init>(Landroid/view/ViewGroup;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    return-void
.end method


# virtual methods
.method public addImage(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V

    return-void
.end method

.method public addText(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V

    return-void
.end method

.method public addTransition(Lcom/qiniu/pili/droid/shortvideo/PLImageView;Lcom/qiniu/pili/droid/shortvideo/PLTransition;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Landroid/view/View;Lcom/qiniu/pili/droid/shortvideo/PLTransition;)V

    return-void
.end method

.method public addTransition(Lcom/qiniu/pili/droid/shortvideo/PLTextView;Lcom/qiniu/pili/droid/shortvideo/PLTransition;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Landroid/view/View;Lcom/qiniu/pili/droid/shortvideo/PLTransition;)V

    return-void
.end method

.method public cancelSave()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->b()V

    return-void
.end method

.method public destroy()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->c()V

    return-void
.end method

.method public play()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->d()V

    return-void
.end method

.method public removeAllResource()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->e()V

    return-void
.end method

.method public save(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->transition_make:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(I)V

    return-void
.end method

.method public setDuration(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/s;->b(I)V

    return-void
.end method

.method public stop()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransitionMaker;->mTransitionMakerCore:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->f()V

    return-void
.end method
