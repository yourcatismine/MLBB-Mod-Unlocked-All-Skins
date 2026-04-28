.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private backgroundColor:Ljava/lang/String;

.field private backgroundImage:Ljava/lang/String;

.field private interpolationMode:I

.field private layoutMode:I

.field private regions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->interpolationMode:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->layoutMode:I

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundImage:Ljava/lang/String;

    const-string v0, "#000000"

    iput-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundColor:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addRegoin(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->regions:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->regions:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->regions:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public backgroundColor(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundColor:Ljava/lang/String;

    return-object p0
.end method

.method public backgroundImage(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundImage:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;
    .locals 3

    new-instance v0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;-><init>()V

    iget-object v1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->regions:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$002(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    :cond_0
    iget v1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->interpolationMode:I

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$102(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;I)I

    iget v1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->layoutMode:I

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$202(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;I)I

    iget-object v1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundImage:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$302(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundColor:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$402(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;Ljava/lang/String;)Ljava/lang/String;

    return-object v0
.end method

.method public interpolationMode(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->interpolationMode:I

    return-object p0
.end method

.method public layoutMode(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->layoutMode:I

    return-object p0
.end method
