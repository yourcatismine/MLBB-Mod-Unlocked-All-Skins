.class public Lcom/moba/unityplugin/TracerouteContainer;
.super Ljava/lang/Object;
.source "TracerouteContainer.java"


# instance fields
.field private elapsedtime1:Ljava/lang/String;

.field private elapsedtime2:Ljava/lang/String;

.field private elapsedtime3:Ljava/lang/String;

.field private ip:Ljava/lang/String;

.field private ttl:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/TracerouteContainer;->ttl:I

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->ip:Ljava/lang/String;

    const-string v1, "*"

    iput-object v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime1:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime2:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime3:Ljava/lang/String;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iput-object p2, p0, Lcom/moba/unityplugin/TracerouteContainer;->ip:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    iput-object v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->ip:Ljava/lang/String;

    :goto_1
    iput p1, p0, Lcom/moba/unityplugin/TracerouteContainer;->ttl:I

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_2

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime1:Ljava/lang/String;

    :cond_2
    const/4 p2, 0x1

    if-le p1, p2, :cond_3

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime2:Ljava/lang/String;

    :cond_3
    const/4 p2, 0x2

    if-le p1, p2, :cond_4

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime3:Ljava/lang/String;

    :cond_4
    return-void
.end method


# virtual methods
.method public getIp()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/TracerouteContainer;->ip:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->ttl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/TracerouteContainer;->ip:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime1:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime2:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/TracerouteContainer;->elapsedtime3:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
