.class public Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;
.super Ljava/lang/Object;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private appData:Ljava/lang/String;

.field private backgroundColor:Ljava/lang/String;

.field private regions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->appData:Ljava/lang/String;

    const-string v0, "#000000"

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->backgroundColor:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addRegion(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->regions:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->regions:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->regions:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public appData(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->appData:Ljava/lang/String;

    return-object p0
.end method

.method public backgroundColor(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->backgroundColor:Ljava/lang/String;

    return-object p0
.end method

.method public builder()Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;
    .locals 3

    new-instance v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;-><init>()V

    iget-object v1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->regions:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$002(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->appData:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$102(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->backgroundColor:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$202(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;Ljava/lang/String;)Ljava/lang/String;

    return-object v0
.end method
